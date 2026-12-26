#!/usr/bin/env python3
"""La cinta ejecutada: un MSX1 a 50 Hz (tools/maquina.c, compilado y manejado con ctypes) con la BIOS y el BASIC de un ordenador europeo
de verdad, que no se distribuyen (variable MSX_BIOS, o la de la carpeta de abajo). La grabadora no se imita: cuando la BIOS pide
un bloque o un byte (TAPION, TAPIN), se le dan los de la cinta.

    m = Maquina().enciende().titulo() arranca, escribe BLOAD"CAS:",R, carga la cinta y llega a la musica del titulo
    m.empieza()                       pulsa una tecla y T, y espera a que la flecha pida un icono
    m.icono(10, 5)                    lleva la flecha al icono, dispara, elige lo que pregunte y corre hasta que vuelva a pedir algo
"""
import ctypes as ct
import hashlib
import os
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
from formatos import CASILLAS, ICONOS as SITIOS  # noqa: E402
from modulos import FICHEROS  # noqa: E402

FUENTE = os.path.join(AQUI, "maquina.c")
with open(FUENTE, "rb") as _f:
    DLL = os.path.join(RAIZ, "work", "maquina_%s.dll" % hashlib.md5(_f.read()).hexdigest()[:8])
GCC = r"C:\msys64\mingw64\bin\gcc.exe"
BIOS = "openMSX/share/systemroms/vg8020_basic-bios1.rom"               # Philips VG-8020: europeo, a 50 Hz
CICLOS_CUADRO = 228 * 313
HZ = 3579545 / CICLOS_CUADRO
NEWSTT = 0x4601                                                        # el BASIC va a ejecutar la sentencia siguiente
CURLIN, JIFFY, DAC = 0xF41C, 0xFC9E, 0xF7F6
RND = 0x2BDF                                                           # la funcion RND del BASIC
ARRANQUE = 0xA094
LEE_MANDO, SEGUNDO, FLECHA, LLEVA = 0xD0F7, 0xD29C, 0xD0AD, 0xCB51     # src/codigo.asm: lee_mando, espera_el_segundo, flecha y la lista de lo que se lleva

# el teclado de un MSX internacional: fila y bit de cada tecla
_FILAS = ["01234567", "89-=\\[];", "'`,./\0AB", "CDEFGHIJ", "KLMNOPQR", "STUVWXYZ"]
TECLA = {c: (f, b, False) for f, r in enumerate(_FILAS) for b, c in enumerate(r) if c != "\0"}
TECLA.update({'"': (2, 0, True), ":": (1, 7, True), "&": (0, 7, True), "(": (1, 1, True), ")": (0, 0, True), "+": (1, 3, True), "*": (1, 0, True),
              "$": (0, 4, True), "<": (2, 2, True), ">": (2, 3, True), " ": (8, 0, False), "\r": (7, 7, False), "\b": (7, 5, False), "stop": (7, 4, False), "ctrl": (6, 1, False),
              "left": (8, 4, False), "up": (8, 5, False), "down": (8, 6, False), "right": (8, 7, False)})


def lee_bios():
    for r in (os.environ.get("MSX_BIOS"), os.path.join(os.path.expanduser("~/Documents"), BIOS), os.path.join(RAIZ, "..", "..", "..", BIOS)):
        if r and os.path.exists(r):
            with open(r, "rb") as f:
                return f.read()
    raise SystemExit("hace falta la ROM de un MSX1 europeo (variable MSX_BIOS)")


def bloques():
    o = []
    for _, n, *_ in FICHEROS:
        for k in (n - 1, n):
            with open(os.path.join(RAIZ, "work", "cinta", "block%02d.raw" % k), "rb") as f:
                o.append(f.read())
    return o


class Z(ct.Structure):
    _fields_ = [(n, ct.c_uint16) for n in ("pc", "sp", "ix", "iy")] + [(n, ct.c_uint8) for n in "a f b c d e h l a2 f2 b2 c2 d2 e2 h2 l2 iff im halt r".split()]
    hl = property(lambda s: s.h << 8 | s.l)


def compila():
    if not os.path.exists(DLL):
        subprocess.check_call([GCC, "-O3", "-shared", "-o", DLL, FUENTE], env=dict(os.environ, PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))
    return DLL


class Maquina:
    def __init__(self):
        d = self.d = ct.CDLL(compila())                                # una maquina por proceso
        v = self._v = lambda n, t: t.in_dll(d, n)                      # noqa: E731
        self.mem, self.vram, self.vr = v("ram", ct.c_uint8 * 65536), v("vram", ct.c_uint8 * 16384), v("vr", ct.c_uint8 * 8)
        self.teclas, self.z, self.psg, self.a8 = v("teclas", ct.c_uint8 * 16), v("z", Z), v("psg", ct.c_uint8 * 16), v("a8", ct.c_uint8)
        self.visto, self.leido = v("visto", ct.c_uint8 * 65536), v("leido_de", ct.c_uint8 * 65536)
        self._son, self._sont, self._ns = v("sonido", ct.c_uint32 * (1 << 20)), v("sonido_t", ct.c_uint32 * (1 << 20)), v("n_sonido", ct.c_int)
        self.palanca, self.azares = v("palanca", ct.c_uint8), []
        self._cuadro, self._reloj = v("cuadro", ct.c_int64), v("reloj", ct.c_int64)
        self._para, self._parado = v("para", ct.c_uint8 * 65536), v("parado", ct.c_int)
        b = self.bios = lee_bios()
        ct.memmove(v("bios", ct.c_uint8 * 0x8000), b[:0x8000], 0x8000)
        # el BASIC llama a las rutinas de la BIOS por dentro, sin pasar por la tabla de saltos
        self.CHGET, self.TAPION, self.TAPIN, self.TAPIOF, self.TAPOON, self.TAPOUT, self.TAPOOF = (b[a + 1] | b[a + 2] << 8 for a in (0x9F, 0xE1, 0xE4, 0xE7, 0xEA, 0xED, 0xF0))
        self.GRABADORA = (self.TAPION, self.TAPIN, self.TAPIOF, self.TAPOON, self.TAPOUT, self.TAPOOF)
        self._cinta, self.grabado = iter(()), []
        self.cada_cuadro = None                                        # si se pone, se llama al acabar cada cuadro
        d.prepara()

    cuadro = property(lambda s: s._cuadro.value)
    reloj = property(lambda s: s._reloj.value)

    def w(self, a):
        return self.mem[a] | self.mem[a + 1] << 8

    def pw(self, a, v):
        self.mem[a], self.mem[a + 1] = v & 255, v >> 8 & 255

    # ------------------------------------------------------------ correr
    def cuadros(self, n):
        for _ in range(n):
            self.d.corre(1)
            if self.cada_cuadro:
                self.cada_cuadro(self)

    def hasta(self, *dirs, tope=20000):
        """Corre hasta que toque ejecutar una de esas direcciones (si ya esta en ella, hasta la proxima vez) y devuelve cual, o None."""
        for n in dirs:
            self._para[n] = 1
        r, fin = None, self.cuadro + tope
        while self.cuadro < fin and r is None:
            c = self.cuadro
            self.d.corre(1 if self.cada_cuadro else tope)
            if self._parado.value >= 0:
                r = self._parado.value
            elif self.cada_cuadro and self.cuadro != c:
                self.cada_cuadro(self)
        for n in dirs:
            self._para[n] = 0
        return r

    def hasta_linea(self, *lineas, tope=20000):
        """Hasta que el BASIC vaya a ejecutar la primera sentencia de una de esas lineas; devuelve cual. En NEWSTT, CURLIN es aun la linea
        anterior: la nueva se mira en el propio programa, donde HL apunta al cero del final de la linea que acaba."""
        fin = self.cuadro + tope
        while self.cuadro < fin:
            if self.hasta(NEWSTT, tope=fin - self.cuadro) is None:
                return None
            n = self.linea_que_empieza()
            if n in lineas:
                return n
        return None

    def linea_que_empieza(self):
        h = self.z.hl
        return self.w(h + 3) if self.mem[h] == 0 and self.w(h + 1) else None

    # ------------------------------------------------------------ el teclado
    def suelta(self):
        for i in range(16):
            self.teclas[i] = 0xFF

    def pulsa(self, *que):
        """Esas teclas apretadas, y ninguna mas."""
        self.suelta()
        for q in que:
            f, b, mayus = TECLA[q]
            self.teclas[f] &= ~(1 << b) & 0xFF
            if mayus:
                self.teclas[6] &= 0xFE

    def teclea(self, t, baja=5, sube=5):                         # la BIOS mira el teclado una de cada tres interrupciones
        for c in t:
            self.pulsa(c)
            self.cuadros(baja)
            self.suelta()
            self.cuadros(sube)

    # ------------------------------------------------------------ la cinta
    def _grabadora(self):
        """Lo que haria la grabadora: bloques de bytes para leer (TAPION, TAPIN) y para grabar (TAPOON, TAPOUT, TAPOOF). Sin mas cinta, error."""
        z, p, mal = self.z, self._parado.value, 0
        if p == self.TAPION:
            b = next(self._cinta, None)
            mal, self._bloque = b is None, iter(b or b"")
        elif p == self.TAPIN:
            z.a = next(self._bloque)
        elif p == self.TAPOON:
            self.grabado.append(bytearray())
        elif p == self.TAPOUT:
            self.grabado[-1].append(z.a)
        z.f = z.f & 0xFE | mal
        z.iff = 0
        z.pc = self.w(z.sp)
        z.sp += 2

    def pon_cinta(self, bloques):
        self._cinta = iter([bytes(b) for b in bloques])

    def hasta_con_cinta(self, *dirs, tope=5000):
        fin = self.cuadro + tope
        while self.cuadro < fin:
            if self.cuadro > fin - tope + 5:
                self.suelta()
            p = self.hasta(self.TAPION, self.TAPIN, self.TAPIOF, *dirs, tope=fin - self.cuadro)
            if p in (self.TAPION, self.TAPIN, self.TAPIOF) and not self.a8.value & 3:
                self._grabadora()
            elif p in dirs:
                return p
        return None

    def enciende(self, hasta=ARRANQUE):
        """Del encendido al final de la carga: cuando el cargador llama a 0xA094, con la aventura ya en memoria."""
        self.d.prepara()
        self._cinta = iter(bloques())
        assert self.hasta(self.CHGET) == self.CHGET                              # el BASIC espera ordenes
        self.cuadros(20)
        self.teclea('BLOAD"CAS:",R')
        self.pulsa("\r")                                               # en cuanto lo vea empieza a pedir la cinta
        assert self.hasta_con_cinta(hasta) == hasta
        return self

    # ------------------------------------------------------------ el juego
    def titulo(self, reparto=None, salida=None):
        """Hasta la musica del titulo. Con `reparto` y `salida`, lo que RND da en la linea 10 se cambia para que salgan esos."""
        if reparto is not None:
            assert self.hasta_linea(10) == 10
            for x in ((reparto + 0.5) / 22, (salida + 0.5) / 3):
                self.rnd(x)
        assert self.hasta_linea(20) == 20
        return self

    def rnd(self, pon=None):
        """Hasta la proxima llamada a RND y su vuelta; devuelve lo que da. Con `pon`, lo cambia por ese numero."""
        assert self.hasta(RND, tope=3000) == RND
        return self._rnd_ya(pon)

    def espera_icono(self, tope=60000, azar=None):
        """Hasta que la flecha espere una tecla, o el programa pida otra cosa: devuelve "icono", "tecla" o "titulo". Lo que da RND por el camino se queda
        en self.azares, como (linea, valor). `azar(linea)` puede decir que numero tiene que salir."""
        self.azares = []
        fin = self.cuadro + tope
        while self.cuadro < fin:
            r = self.hasta(LEE_MANDO, RND, NEWSTT, *self.GRABADORA, tope=fin - self.cuadro)
            if r in self.GRABADORA and not self.a8.value & 3:
                self._grabadora()
                continue
            if r == LEE_MANDO:
                return "icono"
            if r == RND:
                n = self.w(CURLIN)
                self.azares.append((n, self._rnd_ya(azar(n) if azar else None)))
            elif r == NEWSTT:
                n = self.linea_que_empieza()
                if n == 20:
                    return "titulo"
                if n in (98, 9905):
                    return "tecla"
                if self.mem[self.z.hl] == 0x3A and self.w(CURLIN) == 5620 and self.mem[self.z.hl + 1:self.z.hl + 3] == [0x41, 0x24]:
                    return "tecla"
        raise AssertionError("no llega a esperar nada")

    def _rnd_ya(self, pon):
        """Ya parada en RND: hasta su vuelta."""
        vuelta = self.w(self.z.sp)
        assert self.hasta(vuelta) == vuelta
        if pon is not None:
            self.mem[DAC] = 0x40
            c = "%014d" % round(pon * 10 ** 14)
            for k in range(7):
                self.mem[DAC + 1 + k] = int(c[2 * k:2 * k + 2], 16)
        d = bytes(self.mem[DAC:DAC + 8])
        return float("0." + d[1:].hex()) * 10 ** (d[0] - 0x40) if d[0] else 0.0

    def empieza(self, mando="T", azar=None):
        """Desde el titulo: una tecla, y T o J. Espera al primer icono."""
        self.pulsa(" ")
        assert self.hasta_linea(98) == 98
        self.suelta()
        self.cuadros(10)
        self.pulsa(mando)
        assert self.hasta_linea(99) == 99
        self.suelta()
        return self.espera_icono(azar=azar)

    flecha = property(lambda s: (s.mem[FLECHA], s.mem[FLECHA + 1]))

    def lleva_flecha(self, c, f):
        """Con las teclas del cursor (o el joystick), hasta esa casilla: una casilla cada vez que la rutina vuelve a leer el mando."""
        joy = self.mem[0xCB08]
        while self.flecha != (c, f):
            x, y = self.flecha
            que = (["right"] if x < c else ["left"] if x > c else []) + (["down"] if y < f else ["up"] if y > f else [])
            if joy:
                self.palanca.value = 0x3F & ~sum({"up": 1, "down": 2, "left": 4, "right": 8}[q] for q in que)
            else:
                self.pulsa(*que)
            self.lee_otra_vez()
        self.suelta()
        self.palanca.value = 0x3F

    def lee_otra_vez(self):
        assert self.hasta(LEE_MANDO, tope=100) == LEE_MANDO

    def dispara(self, cuadros=4):
        """Aprieta y suelta."""
        if self.mem[0xCB08]:
            self.palanca.value = 0x2F
        else:
            self.pulsa(" ")
        self.cuadros(cuadros)
        self.suelta()
        self.palanca.value = 0x3F

    def icono(self, k, a=0, b=0, azar=None):
        """Lo mismo que Partida.icono de tools/aventura.py, con las teclas. Devuelve lo que pide el programa despues."""
        c, f = SITIOS[k - 1]
        if not (c <= self.flecha[0] <= c + 2 and f <= self.flecha[1] <= f + 2):
            self.lleva_flecha(c + 1, f + 1)
        self.dispara()
        if k == 5:
            assert self.hasta(SEGUNDO, tope=100) == SEGUNDO
            if not a:                                                  # la segunda pulsacion
                self.cuadros(2)
                self.dispara(3)
        elif k in (6, 7):
            for x in ([b, a] if b else [0]) if k == 6 else [a]:
                self.lee_otra_vez()
                self.lleva_flecha(2, {1: 17, 2: 21, 0: 19}[x])
                self.dispara()
        elif k == 10 and self.mem[LLEVA]:
            self.lee_otra_vez()
            ob = [self.mem[LLEVA + i] for i in range(6)]
            c, f = CASILLAS[ob.index(a)] if a else (1, 6)              # (2, 7) es siempre un hueco
            self.lleva_flecha(c + 1, f + 1)
            self.dispara()
        return self.espera_icono(azar=azar)

    def tecla(self, t=" ", azar=None):
        """La tecla que esperan las lineas 98, 5620 y 9905."""
        self.pulsa(t)
        self.cuadros(6)
        self.suelta()
        return self.espera_icono(azar=azar)

    # ------------------------------------------------------------ guardar
    def guarda(self):
        b = (ct.c_uint8 * self.d.estado(None, 1))()
        self.d.estado(b, 1)
        return b

    def recupera(self, e):
        self.d.estado(e, 0)

    # ------------------------------------------------------------ lo que se ve y lo que se oye
    def indices(self):
        b = (ct.c_uint8 * (256 * 192))()
        self.d.pantalla(b, 0)
        return bytes(b)

    def sonidos(self):
        """[(ciclo, registro, valor)] escritos en el PSG; el registro 16 es el altavoz del teclado, desde la ultima vez."""
        n = self._ns.value
        o = [(self._sont[i], self._son[i] >> 8, self._son[i] & 255) for i in range(n)]
        self._ns.value = 0
        return o


def imagen(ind, escala=1):
    """Los 256 x 192 indices de color, en una imagen con la paleta del MSX."""
    from PIL import Image
    from vdp import PALETA
    im = Image.frombytes("P", (256, 192), ind)
    im.putpalette([x for c in PALETA for x in c])
    return im.resize((256 * escala, 192 * escala), Image.NEAREST) if escala > 1 else im

