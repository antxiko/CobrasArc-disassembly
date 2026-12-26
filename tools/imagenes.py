#!/usr/bin/env python3
"""Todas las imagenes fijas, dibujadas desde los bytes de la cinta (tools/formatos.py). El emulador no interviene: solo coteja (tools/coteja.py, tests).

    imagenes.py <carpeta>
"""
import os
import sys

import numpy as np
from PIL import Image, ImageDraw

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import aventura as A  # noqa: E402
import explora  # noqa: E402
import formatos as F  # noqa: E402
import salas as S  # noqa: E402
from coteja import solucion  # noqa: E402
from vdp import PALETA  # noqa: E402

COLORES = [x for c in PALETA for x in c]
OBJETOS = ["copa", "reloj", "silex", "llave", "espada", "balsa"]


def imagen(p, escala=1):
    im = Image.fromarray(np.asarray(p, np.uint8), "P")
    im.putpalette(COLORES)
    return im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala > 1 else im


def letrero(t, color=15, fondo=None, escala=2):
    """Un texto con las letras del juego, para los esquemas: matriz de indices (0, transparente)."""
    m = np.hstack([F.bits(F.D[0x4C00 + 8 * ord({"\u00f1": "@"}.get(c, c)):][:8]).reshape(8, 8)[:, :6] for c in t])
    return np.repeat(np.repeat(np.where(m, color, fondo or 0), escala, 0), escala, 1).astype(np.uint8)


def pon(a, x, y, t, color=15, fondo=None, escala=2):
    m = letrero(t, color, fondo, escala)
    z = a[y:y + m.shape[0], x:x + m.shape[1]]
    m = m[:z.shape[0], :z.shape[1]]
    z[m > 0] = m[m > 0]
    return m.shape[1]


def escena(n):
    """Las 22 x 10 casillas de la escena."""
    q = F.Pantalla()
    q.escena(n)
    return q.imagen()[8:88, 72:248]


def viva(n):
    """La escena de una localidad con quien vive en ella."""
    return escena({6: 75, 10: 76, 27: 77, 66: 76}.get(n, n))


def titulo():
    """Linea 10: la pantalla del juego, el dibujo 1 al doble y los creditos."""
    q = F.Pantalla()
    q.prepara()
    q.dibuja(1, 9, 1, True)
    q.texto(F.TEXTOS[51])
    return q


PASO_X, PASO_Y, ANCHO, ALTO, MARGEN, ARRIBA = 236, 156, 176, 80, 34, 46


def sitio(n):
    """La esquina de la localidad n en el mapa. Los interiores (56 a 67), a la derecha: dos planos de dos columnas."""
    if n < 56:
        x, y = n % 7, n // 7
    else:
        x, y = 7.35 + n % 2, (n - 56) // 2
        if n >= 62:
            x += 2.2
            y -= 3
    return int(MARGEN + x * PASO_X), int(ARRIBA + y * PASO_Y)


T = {"es": dict(sal="sales aqui", ida="solo ida", vuelta="ida y vuelta", muerte="muerte segura", balsa="mortal sin la balsa", obj="puede haber un objeto",
                tm="TEMPLO MAGICO (56 a 61)", ca="CASTILLO DE GLOUSTER (62 a 67)", ent="ENTRAR", salir="SALIR a la ", llave="con la llave", raft="BALSA"),
     "en": dict(sal="start here", ida="one way", vuelta="both ways", muerte="certain death", balsa="deadly without the raft", obj="may hold an object",
                tm="MAGIC TEMPLE (56 to 61)", ca="GLOUSTER CASTLE (62 to 67)", ent="ENTER", salir="LEAVE to ", llave="with the key", raft="RAFT")}


def mapa(idioma):
    """Las 68 localidades en su sitio del plano, con sus salidas (0x170A) y lo que hay o puede haber."""
    t = T[idioma]
    m = explora.mapa()
    w, h = sitio(63)[0] + ANCHO + MARGEN, sitio(55)[1] + ALTO + 80
    im = Image.new("P", (w, h), 1)
    im.putpalette(COLORES)
    d = ImageDraw.Draw(im)
    # las salidas: por el hueco que queda entre dos localidades vecinas
    for n, sal in m.items():
        for k, q in sal.items():
            if k > 4:
                continue
            x, y = sitio(n)
            vuelta = any(v == n for kk, v in m[q].items() if kk <= 4)
            c = 7 if vuelta else 9
            cx, cy = x + ANCHO // 2, y + ALTO // 2
            if k in (A.ESTE, A.OESTE):
                s = 1 if k == A.ESTE else -1
                x0 = cx + s * (ANCHO // 2 + 3)
                x1 = sitio(q)[0] + ANCHO // 2 - s * (ANCHO // 2 + 5)
                d.line([(x0, cy), (x1, cy)], fill=c, width=5)
                d.polygon([(x1, cy), (x1 - s * 16, cy - 10), (x1 - s * 16, cy + 10)], fill=c)
            else:
                s = 1 if k == A.SUR else -1
                cx += 82                                               # a la derecha, para no tapar los letreros
                y0 = cy + s * (ALTO // 2 + 3)
                y1 = sitio(q)[1] + ALTO // 2 - s * (ALTO // 2 + 5)
                d.line([(cx, y0), (cx, y1)], fill=c, width=5)
                d.polygon([(cx, y1), (cx - 8, y1 - s * 16), (cx + 8, y1 - s * 16)], fill=c)
    for n in range(68):
        x, y = sitio(n)
        borde = 8 if n in S.POZOS + S.HUNDEN else 5 if n in S.MAR else 3 if n in S.SALIDAS else 10 if n in (3, 10, 17, 20) else 14
        d.rectangle([x - 4, y - 4, x + ANCHO + 3, y + ALTO + 3], fill=borde)
        im.paste(imagen(viva(n)), (x, y))
    a = np.asarray(im).copy()
    for n in range(68):
        x, y = sitio(n)
        a[y - 2:y + 16, x - 2:x + 12 * len(str(n)) + 2] = 1
        pon(a, x, y, str(n), 11)
        yy = y + ALTO + 7
        pon(a, x, yy, S.nombre(n, idioma)[:14], 15)
        e = []
        if n in S.PERSONAJES:
            e.append((S.PERSONAJES[n], 13))
        if n in S.SALIDAS:
            e.append((t["sal"], 3))
        if n in S.CON_OBJETO:
            e.append(("*", 10))
        if n == 38:
            e.append((t["raft"], 10))
        if n in (17, 20):
            e.append((t["ent"] + ": " + str(m[n][A.ENTRAR]), 10))
        if n == 10:
            e.append((t["ent"] + ": 3", 10))
        if n in (56, 62):
            e.append((t["salir"] + str(m[n][A.SALIR]), 10))
        xx = x
        for s, c in e:
            xx += pon(a, xx, yy + 18, s, c) + 8
    x, y = sitio(56)
    pon(a, x, y - 32, t["tm"], 10)
    x2, _ = sitio(62)
    pon(a, x2, y - 32, t["ca"], 10)
    y = sitio(42)[1] + 30
    for s, c in ((t["vuelta"], 7), (t["ida"], 9), (t["muerte"], 8), (t["balsa"], 5), (t["sal"], 3), ("* " + t["obj"], 10), ("Servax, Sivilix, Graudler, Dragora, Gurka", 13)):
        a[y + 2:y + 14, x:x + 24] = c
        pon(a, x + 34, y, s, c)
        y += 26
    return imagen(a)


def tabla(cuales, columnas, escala=2, rotulo=None):
    """Dibujos sueltos, uno al lado de otro, con su numero."""
    ims = [(n, F.dibujo(n)) for n in cuales]
    w, h = max(i.shape[1] for _, i in ims) + 4, max(i.shape[0] for _, i in ims) + 12
    filas = (len(ims) + columnas - 1) // columnas
    a = np.ones((filas * h, columnas * w), np.uint8)
    for k, (n, i) in enumerate(ims):
        x, y = k % columnas * w, k // columnas * h
        pon(a, x, y, rotulo(n) if rotulo else str(n), 10, escala=1)
        a[y + 9:y + 9 + i.shape[0], x:x + i.shape[1]] = i
    return imagen(a, escala)


def todas():
    """{nombre: matriz de indices} de las que son pantallas del juego."""
    r = {"pantalla_de_carga": F.carga(), "titulo": titulo().imagen()}
    for n in range(68):
        r["localidad_%02d" % n] = S.vista(n).imagen()
    r["localidad_06_principe_muerto"] = S.vista(6, {"CB%": 0}).imagen()
    r["localidad_10_dragon_muerto"] = S.vista(10, {"DR%": 0}).imagen()
    r["localidad_10_puerta_abierta"] = S.vista(10, {"DR%": 0, "TE%": 1}).imagen()
    r["localidad_27_hechicero_muerto"] = S.vista(27, {"HE%": 0}).imagen()
    r["localidad_66_dragon_muerto"] = S.vista(66, {"D2%": 0}).imagen()
    p = explora.partida(*solucion("completa")[:2], pantalla=True)
    for i in solucion("completa")[2][:-1]:
        p.icono(*i)
    r["con_todo"] = p.imagen()
    for k, n in enumerate(("load_save", "abort_volver", "disco_cinta")):
        q = titulo()
        q.opciones(k)
        r["menu_" + n] = q.imagen()[120:192, 0:40]
    return r


def main():
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes"
    os.makedirs(d, exist_ok=True)

    def guarda(n, im):
        im.save(os.path.join(d, n + ".png"), optimize=True)
    for n, p in todas().items():
        guarda(n, imagen(p, 4 if n.startswith("menu_") else 2))
    for k, n in enumerate(OBJETOS):
        guarda("objeto_" + n, imagen(escena(68 + k), 2))
    for k, n in enumerate(("puerta_abierta", "principe_cobra", "dragon", "hechicero", "wambel", "graudler", "gurka", "dragora", "servax", "sivilix")):
        guarda("escena_" + n, imagen(escena(74 + k), 2))
    guarda("los_52_dibujos", tabla(range(1, 53), 8))
    guarda("los_iconos", imagen(titulo().imagen()[120:192, 40:256], 4))
    hueco = np.ones((8, 2), np.uint8)
    pz = [np.where(F.bits(F.D[0x4CB0 + 8 * k:][:8]).reshape(8, 8), 13, 1) for k in range(8)]
    guarda("piezas_del_marco", imagen(np.hstack([np.hstack([p, hueco]) for p in pz]), 6))
    a = np.full((8, 8), 4, np.uint8)
    for i in range(8):
        g, v = F.D[0x4CF0 + 2 * i], F.D[0x4CF1 + 2 * i]
        for x in range(8):
            a[i, x] = 15 if v & 0x80 >> x else 4 if g & 0x80 >> x else 1
    guarda("la_flecha", imagen(a, 12))
    letras = np.vstack([np.hstack([np.where(F.bits(F.D[0x4D00 + 8 * (16 * f + c):][:8]).reshape(8, 8), 10, 1) for c in range(16)]) for f in range(6)])
    guarda("las_letras", imagen(letras, 4))
    for i in ("es", "en"):
        im = mapa(i)
        guarda("mapa" + ("" if i == "es" else "_en"), im)
        guarda("mapa%s_peq" % ("" if i == "es" else "_en"), im.convert("RGB").resize((im.width // 2, im.height // 2), Image.BOX))
    print("%d imagenes en %s" % (len(os.listdir(d)), d))


if __name__ == "__main__":
    main()
