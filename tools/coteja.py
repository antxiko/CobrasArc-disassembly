#!/usr/bin/env python3
"""El juego ejecutado (tools/maquina.py) contra lo que dicen el BASIC interpretado (tools/aventura.py) y los dibujos hechos desde la cinta
(tools/formatos.py): despues de cada icono se comparan los 49152 puntos de la pantalla, los 12288 bytes de las tablas de puntos y colores, las variables
del BASIC y la memoria del juego. El azar sale del emulador: lo que da RND alli se le da tambien al modelo.

    coteja.py            la partida completa, entera
    coteja.py todo       ademas, todos los iconos en cada situacion de tres partidas; escribe medidas/cotejo.txt
"""
import ctypes as ct
import json
import os
import sys

import numpy as np

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import aventura as A  # noqa: E402
import explora  # noqa: E402
import formatos as F  # noqa: E402
from maquina import Maquina  # noqa: E402

# de 0xCB00 a 0xCBCF, lo que decide el juego; lo demas es lo que tapa la flecha y sitio de paso
MEMORIA = list(range(0xCB07, 0xCB1A)) + list(range(0xCB1A, 0xCB2C)) + list(range(0xCBCC, 0xCBD0))


def variables(m):
    """Las variables del BASIC, leidas de su tabla (VARTAB, 0xF6C2, hasta ARYTAB, 0xF6C4): {nombre: valor}. Las de texto no."""
    a, fin, o = m.w(0xF6C2), m.w(0xF6C4), {}
    while a < fin:
        t = m.mem[a]
        n = chr(m.mem[a + 1]) + (chr(m.mem[a + 2]) if m.mem[a + 2] else "")
        d = bytes(m.mem[a + 3:a + 3 + t])
        a += 3 + t
        if t == 2:
            o[n + "%"] = int.from_bytes(d, "little", signed=True)
        elif t in (4, 8):
            e = d[0]
            o[n + ("!" if t == 4 else "")] = 0 if not e else (-1 if e & 0x80 else 1) * float("0." + d[1:].hex()) * 10 ** ((e & 0x7F) - 0x40)
    return o


class Pareja:
    """Una partida jugada a la vez en el emulador y en el modelo."""

    def __init__(self, reparto=5, salida=0, mando="T"):
        self.m = Maquina().enciende()
        ct.memset(self.m.leido, 0, 65536)                              # al cargar se copia todo: aqui solo cuenta lo que lee el juego
        self.puntos, self.fallos, self.pasadas = [], [], set()
        cola = self.cola = [(reparto + 0.5) / 22, (salida + 0.5) / 3]
        self.q = A.Partida(lambda: cola.pop(0))
        self.m.titulo(reparto, salida)
        self.compara("titulo")
        self.m.empieza(mando, azar=self.azar)
        self.cola += [x for _, x in self.m.azares]
        self.q.empieza(mando)
        self.compara("principio")

    dice = None                                                        # azar(linea) del modelo de explora, para fijar lo que sale

    def azar(self, n):
        return self.dice(n) if self.dice else None

    def compara(self, que):
        m, q = self.m, self.q
        q.pantalla.flecha = m.flecha
        if q.espera == "icono":
            p = q.pantalla.copia()
            p.pon_flecha()
        else:
            p = q.pantalla
        n = int((np.frombuffer(m.indices(), np.uint8).reshape(192, 256) != p.imagen()).sum())
        self.puntos.append(n)
        t = bytes(m.vram[0:6144]) != bytes(p.pat[:6144]) or bytes(m.vram[0x2000:0x3800]) != bytes(p.col)
        if n or t:
            self.fallos.append((que, "pantalla", n))
        v = variables(m)
        malas = {x: (v.get(x), y) for x, y in q.v.items() if x[-1] in "%" and v.get(x) != y}
        malas.update({hex(a): (m.mem[a], q.mem[a]) for a in MEMORIA if m.mem[a] != q.mem[a]} if q.espera == "icono" else {})
        if malas:
            self.fallos.append((que, malas))
        if cola_sobra(self.cola):
            self.fallos.append((que, "azar de mas", list(self.cola)))
            self.cola.clear()

    def _paso(self, que, r, f):
        self.cola += [x for _, x in self.m.azares]
        try:
            f()
        except IndexError:
            self.fallos.append((que, "al modelo le falta azar"))
        if self.q.espera != r:
            self.fallos.append((que, "esperan cosas distintas", r, self.q.espera))
        self.compara(que)
        return r

    def icono(self, *a):
        return self._paso(a, self.m.icono(*a, azar=self.azar), lambda: self.q.icono(*a))

    def tecla(self, t=" "):
        return self._paso("tecla", self.m.tecla(t, azar=self.azar), lambda: self.q.pulsa(t))

    def guarda(self):
        q = self.q
        return self.m.guarda(), explora.estado(q), q.pantalla.copia(), q.espera, q.cinta, [bytes(b) for b in self.m.grabado]

    def recupera(self, e):
        q = self.q
        self.m.recupera(e[0])
        explora.pon(q, e[1])
        q.pantalla, q.espera, q.cinta = e[2].copia(), e[3], e[4]
        self.m.grabado = [bytearray(b) for b in e[5]]
        self.cola.clear()


def cola_sobra(c):
    return bool(c)


def fijo(sitios=(0, 0, 0, 1), habla=False, llave=True):
    """Lo que tiene que dar RND en cada linea para que la partida sea la de tools/explora.py."""
    z = explora.Azar(sitios=sitios, habla=habla)

    class P:
        linea = 0
    z.p = P

    def f(n):
        P.linea = n
        return 0.95 if n == 5015 and not llave else z()
    return f


def solucion(cual):
    with open(os.path.join(RAIZ, "medidas", "solucion.json"), encoding="utf-8") as f:
        s = json.load(f)[cual]
    return s["reparto"], s["salida"], [tuple(x) for x in s["iconos"]]


def pareja(reparto, salida, mando="T", **k):
    j = Pareja.__new__(Pareja)
    j.dice = fijo(**k)
    j.__init__(reparto, salida, mando)
    return j


def todos_los_iconos(q):
    """Todo lo que se puede pedir en un momento: los catorce iconos con todas sus respuestas."""
    o = [(k,) for k in (1, 2, 3, 4, 8, 9, 11, 12, 13)] + [(5, 0), (5, 1), (7, 0), (7, 1), (7, 2), (6, 0, 0), (6, 0, 1), (6, 2, 2)]
    return o + ([(10, x) for x in [0] + sorted(q.lleva)] if q.lleva else [(10, 0)])


def situacion(q):
    v = q.v
    return (v["P%"], tuple(sorted(q.lleva)), q.mem[0xCB0E]) + tuple(v.get(x, 0) for x in ("HE%", "DR%", "D2%", "CB%", "TE%", "GR%", "OP%"))


def recorre(j, iconos, todo):
    vistas = n = 0
    ya = set()
    for a in [None] + list(iconos):
        if a:
            r = j.icono(*a)
            if r != "icono":
                break
        if not todo or situacion(j.q) in ya:
            continue
        ya.add(situacion(j.q))
        vistas += 1
        f = j.guarda()
        for b in todos_los_iconos(j.q):
            if j.icono(*b) == "tecla":
                j.tecla()
            n += 1
            j.recupera(f)
        j.recupera(f)
    return vistas, n


def main():
    todo = sys.argv[1:] == ["todo"]
    sit = n = p = mal = 0
    lineas, fallos = set(), []
    for c in ("corta", "completa", "otra")[:3 if todo else 2]:
        rep, sal, ic = solucion(c)
        j = pareja(rep, sal)
        a, b = recorre(j, ic, todo)
        sit, n, p, mal = sit + a, n + b, p + len(j.puntos), mal + sum(j.puntos)
        fallos += j.fallos
        lineas |= j.q.pasadas
        print(c, len(ic), "iconos;", len(j.puntos), "pantallas,", sum(j.puntos), "puntos distintos,", len(j.fallos), "fallos", flush=True)
    t = "%d iconos probados en %d situaciones de tres partidas\n%d pantallas de 49152 puntos cotejadas, %d puntos distintos, %d fallos\n" % (n, sit, p, mal, len(fallos))
    print(t)
    for x in fallos[:30]:
        print("  FALLO", x)
    if todo:
        with open(os.path.join(RAIZ, "medidas", "cotejo.txt"), "w", encoding="utf-8", newline="\n") as f:
            f.write(t)


if __name__ == "__main__":
    main()
