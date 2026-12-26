#!/usr/bin/env python3
"""Lo que pinta el juego, dibujado desde los bytes de la cinta. Transcribe las rutinas de src/codigo.asm y la de src/pantalla.asm y trabaja, como
ellas, sobre las dos tablas de SCREEN 2: 6144 bytes de puntos y 6144 de colores.

    carga()                       la pantalla de carga
    DIBUJOS[n]                    (ancho en casillas, alto en puntos, puntos, atributos) de los 52 dibujos, por su numero
    TEXTOS[n]                     los 107 textos, tal como los guarda la cinta
    Pantalla()                    el juego entero: marcos, iconos, escena, textos, lo que se lleva y la flecha
    p.imagen()                    192 x 256 indices de color
"""
import os

try:
    import numpy as np                                                 # solo para dibujar: los textos y las tablas se leen sin el
except ImportError:
    np = None

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def trozo(m):
    with open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as f:
        return f.read()


D = b"\0" * 0x9B + trozo("datos")                                      # con sus direcciones: 0x009B-0x4FFF
C = b"\0" * 0xCC00 + trozo("codigo")
PANTALLA = trozo("pantalla")
TINTA = [b >> 4 for b in PANTALLA[0xAC:0xB4]]
PAPEL = [b & 15 for b in PANTALLA[0xB4:0xBC]]
COLORES = C[0xCFDF:0xCFEF]


def palabra(b, a):
    return b[a] | b[a + 1] << 8


def _textos():
    o, a = [], 0x9B
    while a < 0x0E3E:
        f = min(D.index(0xFF, a + 1), 0x0E3E)
        o.append(D[a + 1:f])
        a = f
    return o


def _dibujos():
    o, a = {}, 0x1AED
    while a < 0x4B91:
        w, h = D[a], D[a + 1]
        n = w * h
        o[len(o) + 1] = (w, h, D[a + 2:a + 2 + n], D[a + 2 + n:a + 2 + n + n // 8], a)
        a += 2 + n + n // 8
    assert a == 0x4B91
    return o


def _escenas():
    o, a = [], 0x4B91
    while len(o) < 84:
        f = D.index(0xFF, a + 1)
        o.append(D[a + 1:f])
        a = f
    return o, a


TEXTOS, DIBUJOS = _textos(), _dibujos()
ESCENAS, FIN_ESCENAS = _escenas()
LOCALIDADES = D[0x170A:0x174E]                                         # salidas (4 bits de arriba) y objeto de cada una
REPARTOS = D[0x16F1:0x170A]
ICONOS = [(C[a], C[a + 1]) for a in range(0xCFEF, 0xD00B, 2)]
MENU = [(C[a], C[a + 1]) for a in range(0xD00C, 0xD010, 2)]
CASILLAS = [(C[a], C[a + 1]) for a in range(0xD011, 0xD01D, 2)]


def bits(b):
    return np.unpackbits(np.frombuffer(bytes(b), np.uint8))


def carga():
    """La pantalla de Spectrum del fichero SCR, con los colores que le pone 0x886F."""
    s = PANTALLA[0x100:]
    o = np.zeros((192, 256), np.uint8)
    for y in range(192):
        d = (y & 0xC0) << 5 | (y & 7) << 8 | (y & 0x38) << 2
        p = bits(s[d:d + 32])
        at = s[6144 + y // 8 * 32:][:32]
        o[y] = np.where(p, np.repeat([TINTA[a & 7] for a in at], 8), np.repeat([PAPEL[a >> 3 & 7] for a in at], 8))
    return o


def color(a):
    """Un atributo del Spectrum en el byte de color del MSX (0xCF82)."""
    br = 8 if a & 0x40 else 0
    return COLORES[a & 7 | br] << 4 | COLORES[a >> 3 & 7 | br]


def matriz(pat, col, w, h):
    """w x h casillas de una tabla de puntos y otra de colores (ocho bytes por casilla, de izquierda a derecha) a indices de color."""
    p = np.unpackbits(np.frombuffer(bytes(pat), np.uint8)).reshape(h, w, 8, 8)
    c = np.frombuffer(bytes(col), np.uint8).reshape(h, w, 8, 1)
    return np.where(p, c >> 4, c & 15).transpose(0, 2, 1, 3).reshape(8 * h, 8 * w).astype(np.uint8)


def dibujo(n):
    """Un dibujo suelto, a su tamano."""
    w, h, p, a, _ = DIBUJOS[n]
    m = np.unpackbits(np.frombuffer(p, np.uint8)).reshape(h, 8 * w)
    c = np.array([color(x) for x in a], np.uint8).reshape(h // 8, w)
    c = np.repeat(np.repeat(c, 8, 0), 8, 1)
    return np.where(m, c >> 4, c & 15).astype(np.uint8)


class Pantalla:
    def __init__(self):
        self.pat, self.col = bytearray(6145), bytearray(6144)
        self.x, self.y = C[0xD0B1], C[0xD0B2]
        self.lleva = []
        self.flecha = (C[0xD0AD], C[0xD0AE])
        self.guardado = None

    def imagen(self):
        return matriz(self.pat[:6144], self.col, 32, 24)

    def copia(self):
        q = Pantalla.__new__(Pantalla)
        q.__dict__.update(self.__dict__)
        q.pat, q.col, q.lleva = bytearray(self.pat), bytearray(self.col), list(self.lleva)
        return q

    # ------------------------------------------------------------ dibujos
    def color(self, c, f, v):
        a = 256 * f + 8 * c
        self.col[a:a + 8] = bytes([v]) * 8

    def dibuja(self, n, c, f, doble=False):
        """0xCC06"""
        w, h, p, at, _ = DIBUJOS[n]
        e = 2 if doble else 1
        m = np.unpackbits(np.frombuffer(p, np.uint8)).reshape(h, 8 * w)
        if doble:
            m = np.repeat(np.repeat(m, 2, 0), 2, 1)
        b = np.packbits(m, axis=1)
        for y in range(h * e):
            for x in range(w * e):
                self.pat[256 * (f + y // 8) + 8 * (c + x) + y % 8] = int(b[y, x])
        for y in range(h // 8 * e):
            for x in range(w * e):
                self.color(c + x, f + y, color(at[y // e * w + x // e]))

    def borra(self, c, f, w, h):
        """0xD498, con sus casillas"""
        for y in range(h):
            a = 256 * (f + y) + 8 * c
            self.pat[a:a + 8 * w] = bytes(8 * w)

    def colores(self, v):
        """0xD4AE: las 22 x 10 casillas de la escena"""
        for y in range(10):
            for x in range(22):
                self.color(9 + x, 1 + y, v)

    def escena(self, n):
        """USR4 (0xD39A)"""
        e = ESCENAS[n]
        self.borra(9, 1, 22, 10)
        while e and e[0] & 0x80:
            e = ESCENAS[e[0] & 0x7F]
        self.colores(color(e[0]))
        i = 1
        while i < len(e):
            if e[i] & 0x80:
                self.cambia_colores(e[i] & 0x7F)
                i += 1
            else:
                self.dibuja(e[i + 2], e[i], e[i + 1], True)
                i += 3

    def cambia_colores(self, k):
        """0xD3EC"""
        if k >= 3:
            self.colores(0x15 if k == 3 else 0x7F)
            return
        j = C[0xD02B + (4 if k == 2 else 0):][:4]
        for y in range(10):
            for x in range(22):
                self.color(9 + x, 1 + y, color(j[0 if x < 2 or x > 19 else 1]))
        for y in range(8):
            for x in range(10):
                self.color(15 + x, 3 + y, color(j[3]))

    # ------------------------------------------------------------ marcos e iconos
    def pieza(self, k, c, f, at=3):
        a = 256 * f + 8 * c
        self.pat[a:a + 8] = D[0x4CB0 + 8 * k:][:8]
        self.color(c, f, color(at))

    def marco(self, c, f, w, h):
        """0xD67E"""
        for y, (i, m, d) in [(0, (0, 1, 2)), (h + 1, (5, 6, 7))]:
            self.pieza(i, c, f + y)
            for x in range(w):
                self.pieza(m, c + 1 + x, f + y)
            self.pieza(d, c + 1 + w, f + y)
        for y in range(h):
            self.pieza(3, c, f + 1 + y)
            self.pieza(4, c + 1 + w, f + 1 + y)

    def prepara(self):
        """USR0(&HD61C)"""
        self.pat[:] = bytes(6145)
        self.col[:] = b"\xf1" * 6144
        self.col[0xC00:0xF00] = b"\xa1" * 0x300
        self.lleva = []
        self.flecha = (0x12, 0x13)
        self.dibuja(23, 6, 16)
        for k in range(3):
            self.dibuja(24 + k, 19 + 4 * k, 16)
        self.dibuja(27, 6, 20)
        for k in range(4):
            self.dibuja(28 + k, 16 + 4 * k, 20)
        for c, f, w, h in ((0, 0, 6, 10), (8, 0, 22, 10), (0, 15, 3, 7), (5, 15, 25, 7)):
            self.marco(c, f, w, h)

    def pinta_lleva(self, objetos):
        """0xD7EC"""
        self.lleva = sorted(objetos)
        self.borra(1, 1, 6, 10)
        for (c, f), o in zip(CASILLAS, self.lleva):
            self.dibuja(40 + o, c, f)

    def opciones(self, k):
        """0xD470"""
        self.dibuja(32 + 2 * k, 1, 16)
        self.dibuja(33 + 2 * k, 1, 20)

    # ------------------------------------------------------------ texto
    def letra(self, c):
        """0xCCFE"""
        if c == 8:
            self.x = max(self.x - 6, 0)
            return
        if c >= 0x20:
            if self.y < 0x69:
                self.pat[0xC00:0xE00] = self.pat[0xD00:0xF00]
                self.pat[0xE00:0xF01] = bytes(257)
                self.y = 0x70
            for k in range(8):
                v = D[0x4C00 + 8 * c + k]
                for i in range(6):
                    x, y = self.x + i, self.y + k
                    a, m = 256 * (y // 8) + (x & 0xF8) + (y & 7), 0x80 >> (x & 7)
                    self.pat[a] = self.pat[a] | m if v & 0x80 >> i else self.pat[a] & ~m
            self.x += 6
            if self.x < 0xFC:
                return
        self.x, self.y = 0, 0x68

    def texto(self, t):
        for c in t:
            self.letra(c)

    # ------------------------------------------------------------ la flecha
    def pon_flecha(self, c=None, f=None, sitios=ICONOS):
        """0xD188. Devuelve el numero del sitio de debajo, o 0."""
        if c is not None:
            self.flecha = (c, f)
        c, f = self.flecha
        n = 0
        for k, (sc, sf) in enumerate(sitios):
            if sc <= c <= sc + 2 and sf <= f <= sf + 2:
                n = k + 1
                self._marca(sc, sf, 1, 4)
                break
        a = 256 * f + 8 * c
        self.guardado = (sitios[n - 1] if n else None, a, bytes(self.pat[a:a + 8]))
        for i in range(8):
            self.pat[a + i] = self.pat[a + i] & D[0x4CF0 + 2 * i] | D[0x4CF1 + 2 * i]
        return n

    def _marca(self, c, f, de, a):
        for y in range(3):
            for x in range(3):
                v = self.col[256 * (f + y) + 8 * (c + x)]
                if v & 15 == de:
                    self.color(c + x, f + y, v & 0xF0 | a)

    def quita_flecha(self):
        """0xD22E"""
        s, a, b = self.guardado
        if s:
            self._marca(s[0], s[1], 4, 1)
        self.pat[a:a + 8] = b
        self.guardado = None
