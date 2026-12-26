#!/usr/bin/env python3
"""Todo lo que suena, sacado de ejecutar la cinta.

    musica_titulo     lineas 38 a 70: lo que el PLAY del BASIC escribe en el PSG, hasta bien entrada la repeticion
    caida_al_pozo     los 90 pitidos de 0xD538, por el altavoz de las teclas
    letra_*           el sonido que la voz le da a cada letra (0xCE5D), tres veces con una pausa
    voz_NNN           cada texto que el juego llega a escribir, dicho por la rutina 0xCDD3

La voz y los pitidos no usan el PSG: suben y bajan el altavoz del chasquido de las teclas (bit 7 de la puerta 0xAA). Se apunta el momento de cada
cambio y se dibuja la onda.
Uso: sonidos.py <carpeta>
"""
import os
import sys

import numpy as np

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
import psg_sintesis as ps  # noqa: E402
from maquina import CICLOS_CUADRO, HZ, LEE_MANDO, Maquina  # noqa: E402
from textos import NO_LLEGAN, SOBRAN  # noqa: E402

CICLOS = 3579545
TOCA, DICE, VUELTA = 0xCE5D, 0xCDD3, 0xE000


def musica(m):
    """Hasta la segunda vuelta de la linea 40, y ocho segundos mas."""
    m.sonidos()
    psg, t0, marcas = {r: m.psg[r] for r in range(14)}, m.reloj, []
    for _ in range(2):
        assert m.hasta_linea(40, tope=20000) == 40
        marcas.append((m.reloj - t0) / CICLOS)
        while m.linea_que_empieza() == 40:
            m.hasta(0x4601)
    m.cuadros(400)
    o = [[] for _ in range((m.reloj - t0) // CICLOS_CUADRO + 1)]
    for t, r, v in m.sonidos():
        if r < 14:
            o[((t - t0) & 0xFFFFFFFF) // CICLOS_CUADRO].append((r, v))
    return o, psg, marcas


def altavoz(m, que):
    """[(segundo, arriba)] del altavoz mientras se ejecuta `que`, y cuanto dura."""
    m.sonidos()
    t0 = m.reloj
    que()
    return [(((t - t0) & 0xFFFFFFFF) / CICLOS, v) for t, r, v in m.sonidos() if r == 16], (m.reloj - t0) / CICLOS


def onda(cambios, dura):
    """La onda de un altavoz de un solo bit: cada muestra es la parte de su tiempo que ha estado arriba."""
    n = int(dura * ps.MUESTREO) + 1
    t = np.array([0.0] + [c[0] for c in cambios] + [dura + 1])
    v = np.array([0.0] + [float(c[1]) for c in cambios])
    acum = np.concatenate([[0], np.cumsum(v * np.diff(t))])
    s = np.diff(np.interp(np.arange(n + 1) / ps.MUESTREO, t, acum)) * ps.MUESTREO
    media = np.convolve(s, np.ones(2205) / 2205, mode="same") if n > 2205 else s.mean()
    s = s - media
    return (s / (np.abs(s).max() or 1) * 0.8 * 32767).astype(np.int16)


def llama(m, dir_, **regs):
    """Ejecuta una rutina con la maquina parada en lee_mando (la RAM en las paginas 0 y 1 y las interrupciones cortadas)."""
    e = m.guarda()
    m.z.sp -= 2
    m.pw(m.z.sp, VUELTA)
    for r, v in regs.items():
        setattr(m.z, r, v)
    m.z.pc = dir_

    def f():
        assert m.hasta(VUELTA, tope=60000) == VUELTA
    r = altavoz(m, f)
    m.recupera(e)
    return r


def llama_y_queda(m, dir_, **regs):
    """Lo mismo, y se queda con lo que haya cambiado."""
    m.z.sp -= 2
    m.pw(m.z.sp, VUELTA)
    pc = LEE_MANDO
    for r, v in regs.items():
        setattr(m.z, r, v)
    m.z.pc = dir_
    assert m.hasta(VUELTA, tope=60000) == VUELTA
    m.z.pc = pc


def en_un_icono():
    m = Maquina().enciende().titulo(5, 0)
    m.empieza("T", azar=lambda n: 0.5)
    m.lee_otra_vez()
    return m


def letras(m):
    """{letra: (cambios, segundos)}, con las que comparten sonido juntas."""
    d = {}
    for k in range(26):
        d.setdefault(F.palabra(F.D, 0xE3F + 2 * k), []).append(chr(65 + k))
    return {"".join(v): llama(m, TOCA, h=a >> 8, l=a & 255) for a, v in d.items()}


def dichos(m):
    """{numero de texto: (cambios, segundos)}: como los dice 0xCCDB, con 200 letras de tope."""
    r, a = {}, 0x9B
    for n, t in enumerate(F.TEXTOS):
        r[n] = llama(m, DICE, h=(a + 1) >> 8, l=(a + 1) & 255, b=0, c=200)
        a += 1 + len(t)
    return r


def pozo():
    """Desde la linea 2180, con la partida en la localidad 4."""
    from escenas import OESTE, Jugada
    g = Jugada(5, 0).sitio(5)
    m, r = g.m, []
    m._para[0xD538] = 0
    c = m.d

    def f():
        c, f_ = (6, 16)
        m.lleva_flecha(c + 1, f_ + 1)
        m.dispara()
        assert m.hasta(0xD538, tope=2000) == 0xD538
        m.sonidos()
        r.append(m.reloj)
        assert m.hasta(0xD576, tope=2000) == 0xD576
    assert OESTE == 1
    f()
    t0 = r[0]
    return [(((t - t0) & 0xFFFFFFFF) / CICLOS, v) for t, k, v in m.sonidos() if k == 16], (m.reloj - t0) / CICLOS


def main():
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/audio"
    os.makedirs(d, exist_ok=True)
    m = Maquina().enciende().titulo(5, 0)
    c, psg, marcas = musica(m)
    assert not ps.sonido_mudo(c)
    ps.a_mp3(ps.sintetiza(c, HZ, psg), os.path.join(d, "musica_titulo.mp3"), 300, HZ)
    print("musica_titulo: %.1f s; la linea 40 se ejecuta por primera vez a los %.1f s y otra vez a los %.1f" % (len(c) / HZ, *marcas))
    x = pozo()
    ps.a_mp3(onda(*x), os.path.join(d, "caida_al_pozo.mp3"))
    print("caida_al_pozo: %.2f s, %d cambios del altavoz" % (x[1], len(x[0])))
    m = en_un_icono()
    hueco = np.zeros(ps.MUESTREO // 4, np.int16)
    for n, x in letras(m).items():
        s = onda(*x)
        ps.a_mp3(np.concatenate([s, hueco] * 3), os.path.join(d, "letra_%s.mp3" % n))
        print("letra_%s: %.0f ms, %d cambios" % (n, 1000 * x[1], len(x[0])))
    total = k = 0
    for n, x in dichos(m).items():
        if n in SOBRAN | NO_LLEGAN:                                    # el juego no los dice nunca
            continue
        if not x[0]:
            print("voz_%03d: no suena" % n)
            continue
        ps.a_mp3(onda(*x), os.path.join(d, "voz_%03d.mp3" % n))
        total, k = total + x[1], k + 1
    print("%d textos dichos, %.0f s en total" % (k, total))


if __name__ == "__main__":
    main()
