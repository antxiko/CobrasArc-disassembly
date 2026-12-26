#!/usr/bin/env python3
"""Lo que sale de recorrer la aventura entera con tools/aventura.py, sin suponer nada: el mapa y la partida mas corta de cada uno de los 66 comienzos
(22 repartos de objetos por 3 sitios donde se empieza).

    explora.py            escribe medidas/soluciones.json y lo resume por pantalla

El azar se fija: los personajes no cambian de sitio (Dragora en la 15 y Gurka en la 57, lejos del camino con la llave)
y la llave gira a la primera. Los iconos que se prueban son los que cambian algo:
los cuatro rumbos, coger, usar cada objeto, entrar y salir. No se ataca a los personajes.
"""
import collections
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import aventura as A  # noqa: E402
import formatos as F  # noqa: E402

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


class SinPantalla:
    """Para recorrer deprisa: no pinta nada."""
    def __getattr__(self, n):
        return lambda *a, **k: None


class Azar:
    """RND segun la linea que lo pide. `sitios` coloca a los personajes: Servax y Sivilix (0 o 1), Dragora (0 o 1) y Gurka (0 a 2)."""

    def __init__(self, reparto=0, salida=0, sitios=(0, 0, 0, 1), habla=False):
        self.reparto, self.salida, self.sitios, self.habla, self.p = reparto, salida, sitios, habla, None
        self.k = 0

    def __call__(self):
        n = self.p.linea if self.p else 10
        if n == 10:
            self.k += 1
            return ((self.reparto + 0.5) / 22, (self.salida + 0.5) / 3)[(self.k - 1) % 2]
        if n in (5501, 5502, 5503):
            if n == 5501:
                self.j = not getattr(self, "j", False)
                return self.sitios[0 if self.j else 1] / 2 + 0.25
            return self.sitios[2] / 2 + 0.25 if n == 5502 else (self.sitios[3] + 0.5) / 3
        if n == 5015:
            return 0.5                                                 # la llave gira
        if n in (400, 500):
            return 0.7 if self.habla else 0.1
        return 0.95                                                    # 5500: no se mueven; 700 y 4400: nada que decir


def partida(reparto=0, salida=0, pantalla=False, **k):
    z = Azar(reparto, salida, **k)
    p = A.Partida.__new__(A.Partida)
    z.p = p
    p.linea = 10
    if pantalla:
        A.Partida.__init__(p, z)
    else:
        viejo, F.Pantalla = F.Pantalla, SinPantalla
        try:
            A.Partida.__init__(p, z)
        finally:
            F.Pantalla = viejo
    p.empieza()
    return p


def estado(p):
    return dict(p.v), bytes(p.mem[0xCB00:0xCBD0]), tuple(p.lleva), bytes(p.sitios), bytes(p.mem[0x8000:0x8020]), p.pos, list(p.pila), p.linea


def pon(p, e):
    p.v, p.mem[0xCB00:0xCBD0], p.lleva, p.sitios, p.mem[0x8000:0x8020], p.pos, p.pila, p.linea = dict(e[0]), e[1], list(e[2]), bytearray(e[3]), e[4], e[5], list(e[6]), e[7]
    p.espera, p.tecla, p.eleccion, p.sucesos = "icono", None, None, []


VIVEN = ("HE%", "DR%", "D2%", "CB%", "TE%", "DA%", "PE%", "GR%", "OP%")


def clave(p):
    return (p.P, tuple(sorted(p.lleva)), tuple(p.v.get(x, 0) for x in VIVEN), p.v.get("PO%") if p.P == 27 else 0)


def acciones(p, ataca=False):
    o = [(k,) for k in (1, 2, 3, 4) if p.mem[0xCB0A + (2, 0, 1, 3)[k - 1]]]
    if p.mem[0xCB0E]:
        o.append((A.COGER,))
    if p.P in (10, 17, 20):
        o.append((A.ENTRAR,))
    if p.P in (56, 62):
        o.append((A.SALIR,))
    for x in p.lleva:
        if x == A.BALSA and 35 <= p.P <= 41 or x == A.LLAVE and p.P == 10 or x == A.SILEX and p.P == 27 or x == A.ESPADA and p.P in (10, 66) and not p.v["OP%"]:
            o.append((A.USAR, x))
        elif ataca and x == A.ESPADA and p.P == 9:
            o.append((A.USAR, x))
    return o


def corta(p, meta, ataca=False, tope=400000):
    """A lo ancho, la lista mas corta de iconos que cumple meta(p), o None."""
    e0 = estado(p)
    viene, cola = {clave(p): None}, collections.deque([e0])
    while cola and len(viene) < tope:
        e = cola.popleft()
        pon(p, e)
        k = clave(p)
        for a in acciones(p, ataca):
            pon(p, e)
            p.icono(*a)
            fin = p.espera != "icono"
            if fin and not meta(p):
                continue
            f = ("fin",) if fin else clave(p)
            if f not in viene:
                viene[f] = (k, a)
                if meta(p):
                    o = []
                    while viene[f]:
                        f, a = viene[f]
                        o.append(a)
                    return o[::-1], len(viene)
                cola.append(estado(p))
    return None, len(viene)


def mapa():
    """{localidad: {icono: a donde lleva}} segun la tabla de la cinta, y a que se llega de verdad desde los tres comienzos con todo abierto."""
    m = {}
    for n, b in enumerate(F.LOCALIDADES):
        r = 7 if n < 56 else 2
        m[n] = {k: n + d for k, d, x in ((A.NORTE, -r, 128), (A.SUR, r, 64), (A.OESTE, -1, 32), (A.ESTE, 1, 16)) if b & x}
    m[17][A.ENTRAR], m[20][A.ENTRAR], m[62][A.SALIR], m[56][A.SALIR], m[10][A.ENTRAR] = 62, 56, 17, 20, 3
    for n in range(35, 42):
        m[n][A.USAR] = n - 7
    return m


def alcanzables():
    m, v, c = mapa(), set(), [49, 52, 55]
    while c:
        n = c.pop()
        if n not in v:
            v.add(n)
            c += m[n].values()
    return v


if __name__ == "__main__":
    print("no se llega a", sorted(set(range(68)) - alcanzables()))
    s = {}
    for o in range(22):
        for i in range(3):
            p = partida(o, i)
            sitio = p.P
            r, n = corta(p, lambda p: p.P == 3)
            s["%d,%d" % (o, i)] = r
            print("reparto %2d %s desde %d: %s ordenes (%d situaciones)" % (o, tuple(p.mem[0xCB14:0xCB1A]), sitio, r and len(r), n), flush=True)
    with open(os.path.join(RAIZ, "medidas", "soluciones.json"), "w", encoding="utf-8", newline="\n") as f:
        json.dump(s, f)
