#!/usr/bin/env python3
"""La aventura, ejecutada sin emulador: un interprete del BASIC que lleva la cinta. No hay ninguna regla del juego escrita aqui: se ejecutan sus
lineas, sentencia a sentencia (tools/basic.py las pasa a texto). Lo unico que se sustituye son las rutinas en codigo maquina a las que llama con USR
(la pantalla, en tools/formatos.py) y el azar, que se le da desde fuera.

    p = Partida(azar)               azar() da lo que daria RND, de 0 a 1. Se queda en el titulo, con el reparto y el sitio ya elegidos
    p.empieza("T")                  teclado (T) o joystick (J)
    p.icono(8)                      elige un icono; para los que preguntan: icono(10, objeto), icono(6, 1 cargar o 2 guardar, 1 disco o 2 cinta)
    p.sucesos                       lo que ha pasado desde la ultima espera: ("texto", n), ("escena", n) ...
    p.v["P%"], p.mem[0xCB0E]        las variables del BASIC y la memoria
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import basic  # noqa: E402
import formatos as F  # noqa: E402

LINEAS = basic.como_texto("juego")
ORDEN = sorted(LINEAS)
SIGUE = dict(zip(ORDEN, ORDEN[1:]))
OESTE, NORTE, SUR, ESTE, MIRAR, CASSETTE, STOP, COGER, CONSULTAR, USAR, SITUACION, ENTRAR, SALIR, VOZ = range(1, 15)
COPA, RELOJ, SILEX, LLAVE, ESPADA, BALSA = range(1, 7)

# ---------------------------------------------------------------- las expresiones, a Python
FUNCIONES = {"INT": "int_", "SGN": "sgn", "LEN": "len", "ASC": "asc", "STR$": "str_", "CHR$": "chr", "MID$": "mid", "RND": "s.rnd", "PEEK": "s.peek"}
TROZOS = re.compile(r'"[^"]*"|&H[0-9A-F]+|\d+\.?\d*|USR\d?|INKEY\$|INPUT\$|[A-Z][A-Z0-9]*[%$!]?|<>|>=|<=|\S')


class Lector:
    def __init__(self, t):
        if t.count('"') % 2:                                           # el BASIC deja sin cerrar las comillas del final de la linea
            t += '"'
        self.t, self.i = TROZOS.findall(t.replace("INPUT $", "INPUT$")), 0

    def ve(self):
        return self.t[self.i] if self.i < len(self.t) else None

    def toma(self, x=None):
        r = self.ve()
        assert x is None or r == x, (r, x, self.t)
        self.i += 1
        return r

    def expr(self):
        a = self.y_()
        while self.ve() in ("OR",):
            self.toma()
            a = "(int(%s)|int(%s))" % (a, self.y_())
        return a

    def y_(self):
        a = self.no()
        while self.ve() == "AND":
            self.toma()
            a = "(int(%s)&int(%s))" % (a, self.no())
        return a

    def no(self):                                                      # NOT abarca toda la comparacion o la suma que lleva detras
        if self.ve() == "NOT":
            self.toma()
            return "(~int(%s))" % self.no()
        return self.compara()

    def compara(self):
        a = self.suma()
        while self.ve() in ("=", "<>", "<", ">", "<=", ">="):
            o = {"=": "==", "<>": "!="}.get(self.ve(), self.ve())
            self.toma()
            a = "(-int(%s%s%s))" % (a, o, self.suma())
        return a

    def suma(self):
        a = self.producto()
        while self.ve() in ("+", "-"):
            o = self.toma()
            a = "(%s%s%s)" % (a, o, self.no() if self.ve() == "NOT" else self.producto())
        return a

    def producto(self):
        a = self.signo()
        while self.ve() in ("*", "/"):
            o = self.toma()
            a = "(%s%s%s)" % (a, o, self.signo())
        return a

    def signo(self):
        if self.ve() == "-":
            self.toma()
            return "(-%s)" % self.signo()
        return self.atomo()

    def atomo(self):
        x = self.toma()
        if x == "(":
            a = self.expr()
            self.toma(")")
            return "(%s)" % a
        if x[0] == '"':
            return repr(x[1:-1])
        if x.startswith("&H"):
            v = int(x[2:], 16)                                         # como en el MSX, de &H8000 en adelante son negativos
            return str(v - 65536 if v > 32767 else v)
        if x[0].isdigit():
            return x
        if x == "TIME":
            return "s.TIME"
        if x == "INKEY$":
            return "s.inkey()"
        if x == "INPUT$":
            self.toma("(")
            self.expr()
            self.toma(")")
            return "s.input()"
        if x.startswith("USR"):
            self.toma("(")
            a = self.expr()
            self.toma(")")
            return "s.usr(%s,%s)" % (x[3:] or 0, a)
        if x in FUNCIONES:
            self.toma("(")
            a = [self.expr()]
            while self.ve() == ",":
                self.toma()
                a.append(self.expr())
            self.toma(")")
            return "%s(%s)" % (FUNCIONES[x], ",".join(a))
        return "s.v.get(%r,%s)" % (x, "''" if x[-1] == "$" else "0")


def int_(x):
    return int(x // 1)


def sgn(x):
    return (x > 0) - (x < 0)


def asc(x):
    return ord(x[0])


def str_(x):
    x = int(x) if x == int(x) else x
    return (" " if x >= 0 else "") + str(x)


def mid(t, a, n=255):
    return t[int(a) - 1:int(a) - 1 + int(n)]


ENTORNO = {"int_": int_, "sgn": sgn, "asc": asc, "str_": str_, "mid": mid}


def expr(t):
    e = Lector(t)
    a = e.expr()
    assert e.ve() is None, (t, e.t[e.i:])
    return eval("lambda s: " + a, dict(ENTORNO))


def lista(t):
    """Los argumentos de una sentencia, separados por comas."""
    e, o = Lector(t), []
    while e.ve() is not None:
        o.append(eval("lambda s: " + e.expr(), dict(ENTORNO)))
        if e.ve() == ",":
            e.toma()
    return o


# ---------------------------------------------------------------- las sentencias
def parte(t):
    """Las sentencias de una linea, seguidas; un IF es una sentencia y lo que cuelga de el, las siguientes."""
    if t.startswith("'") or t.startswith("REM"):
        return []
    o, s, cita = [], "", False
    for c in t:
        if c == '"':
            cita = not cita
        if c == ":" and not cita:
            o.append(s)
            s = ""
        else:
            s += c
    o.append(s)
    r = []
    for s in o:
        s = s.strip()
        while True:
            if s.startswith("ELSE"):
                r.append("ELSE")
                s = s[4:].strip()
            elif s.startswith("IF"):
                a, s = s[2:].split("THEN", 1)
                r.append("IF " + a.strip())
                s = s.strip()
            else:
                break
        if s:
            r.append(s)
    return r


def compila(s):
    p = s.split(None, 1)[0]
    for k in ("GOTO", "GOSUB", "RUN", "RESUME"):
        if s.startswith(k):
            return k, int(s[len(k):] or 0)
    if s in ("ELSE", "RETURN", "STOP") or s.startswith("NEXT"):
        return (s[:4] if s.startswith("NEXT") else s), None
    if p == "IF":
        return "IF", expr(s[3:])
    if p == "POKE":
        return "POKE", lista(s[4:])
    if p == "FOR":
        m = re.match(r"FOR\s+([A-Z][A-Z0-9]?[%!]?)=(.*?)\s+TO\s+(.*)$", s)
        return "FOR", (m.group(1), expr(m.group(2)), expr(m.group(3)))
    if p == "BSAVE" or p == "BLOAD":
        return p, s
    if p in ("PLAY", "COLOR", "SCREEN", "CLEAR", "ON", "DEF", "STOP"):
        return "NADA", s
    a, b = s.split("=", 1)
    return "PON", (a.strip(), expr(b))


CODIGO = {n: [compila(s) for s in parte(LINEAS[n])] for n in ORDEN}
DICHOS = set()                                                         # los textos que ha escrito alguna partida
SALTO_2, SALTO_3 = 0x8010, 0x801B                                      # los destinos que cambian las lineas 9990 y 9985


class Partida:
    def __init__(self, azar=lambda: 0.5, disco=False):
        self.azar, self.pantalla = azar, F.Pantalla()
        self.mem = bytearray(65536)
        self.mem[0xFFA7] = 0 if disco else 0xC9
        self.cinta = None                                              # lo ultimo guardado
        self.TIME = 1
        self.pasadas = set()
        self.arranca(5)

    # ------------------------------------------------------------ lo que llama el BASIC
    def rnd(self, _):
        return self.azar()

    def peek(self, a):
        return self.mem[int(a) & 0xFFFF]

    def inkey(self):
        if self.linea == 98 or self.linea == 9905:
            return self.input()
        return ""

    def input(self):
        if self.tecla is None:
            raise Espera("tecla")
        t, self.tecla = self.tecla, None
        return t

    def suceso(self, *s):
        self.sucesos.append(s)

    def usr(self, n, x):
        m, q = self.mem, self.pantalla
        x = int(x) & 0xFFFF
        if n == 0:
            {0xD61C: self._prepara, 0xD76B: self._salidas, 0xD0B4: self._elige, 0xD79E: self._quita, 0xD538: self._pozo, 0xD80B: self._roba, 0xD486: self._negro}[x]()
        elif n == 1:
            q.dibuja(x & 127, m[0xCB00], m[0xCB01], x > 127)
        elif n == 2:
            self._texto(x)
        elif n == 3:
            q.letra(x)
            self.suceso("letra", chr(x))
        elif n == 4:
            self._localidad(x)
        elif n == 5:
            self.lleva.append(x)
            q.pinta_lleva(self.lleva)
        return x

    def _texto(self, n):
        DICHOS.add(n)
        self.pantalla.texto(F.TEXTOS[n])
        self.suceso("texto", n)
        if self.mem[0xCB07]:
            self.suceso("voz", n)

    def _prepara(self):
        self.lleva = []
        self.pantalla.prepara()
        m, o = self.mem, self.mem[0xCB09]
        m[0xCB14:0xCB1A] = F.REPARTOS[o:o + 3] + b"\x03" + F.REPARTOS[o + 3:o + 4] + b"\x26"
        self.sitios = bytearray(b & 0xF0 for b in F.LOCALIDADES)
        for k in range(6):
            self.sitios[m[0xCB14 + k]] |= k + 1

    def _quita(self):
        for k in range(6):
            if self.mem[0xCB1A + k]:
                self.sitios[self.mem[0xCB14 + k]] &= 0xF0

    def _localidad(self, n):
        m = self.mem
        if n < 0x44:
            m[0xCB0F:0xCB14] = m[0xCB0A:0xCB0F]
            b = self.sitios[n]
            m[0xCB0A:0xCB0F] = bytes([b >> 7, b >> 6 & 1, b >> 5 & 1, b >> 4 & 1, b & 7])
        self.pantalla.escena(n)
        self.suceso("escena", n)

    def _salidas(self):
        s = [57 + k for k in range(4) if self.mem[0xCB0A + k]]
        for n in [56] + (s or [61]) + [73]:
            self._texto(n)

    def _pozo(self):
        self.pantalla.borra(9, 1, 22, 10)
        self.pantalla.colores(0xF1)
        self.suceso("pozo")

    def _negro(self):
        self.pantalla.borra(9, 1, 22, 10)
        self.pantalla.colores(0x11)

    def _roba(self):
        if 4 in self.lleva:
            self.lleva.remove(4)
            self.pantalla.pinta_lleva(self.lleva)

    def _elige(self):
        if self.eleccion is None:
            raise Espera("icono")
        (k, a, b), self.eleccion = self.eleccion, None
        m, q = self.mem, self.pantalla
        m[0xCB04], m[0xCB05] = k, 0
        if k == MIRAR:
            m[0xCB05] = a
        elif k == CASSETTE:
            q.opciones(2)
            q.borra(1, 16, 3, 7)
            m[0xCB05] = m[0xCB06] = b
            if b:
                q.opciones(0)
                q.borra(1, 16, 3, 7)
                m[0xCB05] = a
        elif k == STOP:
            q.opciones(1)
            self._negro()
            q.dibuja(26, 17, 3, True)
            q.borra(1, 16, 3, 7)
            m[0xCB05] = a
        elif k == USAR:
            q.borra(1, 16, 3, 7)
            m[0xCB05] = a if a in self.lleva else 0

    # ------------------------------------------------------------ correr
    def arranca(self, n):
        self.v, self.pila, self.bucles = {}, [], []
        self.tecla, self.eleccion, self.sucesos, self.lleva = None, None, [], []
        self.pos = (n, 0)
        self.corre(hasta=20)
        self.espera = "titulo"

    def corre(self, hasta=None):
        """Hasta que el programa pida algo del jugador, o hasta esa linea."""
        while True:
            n, i = self.pos
            if n == hasta:
                return
            c = CODIGO[n]
            if i >= len(c):
                self.pos = (SIGUE[n], 0)
                continue
            self.linea = n
            k, x = c[i]
            self.pasadas.add((n, i))
            try:
                self.sentencia(n, i, k, x, c)
            except Espera as e:
                self.espera = e.args[0]
                return
            except Reinicia as e:
                self.arranca(e.args[0])
                return

    def sentencia(self, n, i, k, x, c):
        sig = (n, i + 1)
        if k == "PON":
            v = x[1](self)
            if x[0][-1] == "%":
                v = int(v)
            self.v[x[0]] = v
        elif k == "IF":
            if not x(self):                                                      # a su ELSE, o a la linea siguiente
                j, dentro = i + 1, 0
                while j < len(c):
                    if c[j][0] == "IF":
                        dentro += 1
                    elif c[j][0] == "ELSE":
                        if not dentro:
                            break
                        dentro -= 1
                    j += 1
                sig = (n, j + 1)
        elif k == "ELSE":
            sig = (n, len(c))
        elif k == "GOTO" or k == "GOSUB":
            if n == 3:
                x = self.mem[SALTO_3] | self.mem[SALTO_3 + 1] << 8
            elif n == 2:
                x = self.mem[SALTO_2] | self.mem[SALTO_2 + 1] << 8
            if k == "GOSUB":
                self.pila.append(sig)
            sig = (x, 0)
        elif k == "RETURN":
            sig = self.pila.pop()
        elif k == "POKE":
            self.mem[int(x[0](self)) & 0xFFFF] = int(x[1](self)) & 255
        elif k == "FOR":
            a, b = x[1](self), x[2](self)
            self.v[x[0]] = a
            if i + 1 < len(c) and c[i + 1][0] == "NEXT":               # solo pasa el rato
                self.suceso("espera", int(b - a + 1))
                self.v[x[0]] = b + 1
                sig = (n, i + 2)
            else:
                self.bucles.append((x[0], b, sig))
        elif k == "NEXT":
            nom, b, donde = self.bucles[-1]
            self.v[nom] += 1
            if self.v[nom] <= b:
                sig = donde
            else:
                self.bucles.pop()
        elif k == "BSAVE":
            a, b = (int(y, 16) for y in re.findall(r"&H([0-9A-F]+)", x))
            self.cinta = bytes(self.mem[a:b + 1])
        elif k == "BLOAD":
            if self.cinta is None:
                sig = (9995, 0)
            else:
                self.mem[0xCB2C:0xCB2C + len(self.cinta)] = self.cinta
        elif k == "RESUME":
            sig = (x, 0)
        elif k == "RUN":
            raise Reinicia(x or 5)
        elif k == "STOP":
            raise ValueError("STOP en la linea %d" % n)
        self.pos = sig

    # ------------------------------------------------------------ el jugador
    def empieza(self, mando="T"):
        assert self.espera == "titulo"
        self.pos = (97, 0)
        self.corre()
        return self.pulsa(mando)

    def pulsa(self, t=" "):
        assert self.espera == "tecla"
        self.tecla, self.sucesos = t, []
        self.corre()
        return self.sucesos

    def icono(self, k, a=0, b=0):
        """a: para MIRAR, 1 mira de cerca y 0 dice que hay; para USAR, el objeto; para STOP, 1 acaba y 2 vuelve; para CASSETTE, 1 carga y 2 guarda."""
        assert self.espera == "icono", self.espera
        self.eleccion, self.sucesos = (k, a, b), []
        self.corre()
        return self.sucesos

    def imagen(self):
        """La pantalla mientras espera: con la flecha, si se esta eligiendo un icono."""
        q = self.pantalla
        if self.espera == "icono":
            q = q.copia()
            q.pon_flecha()
        return q.imagen()

    P = property(lambda s: s.v.get("P%", 0))

    def textos(self):
        return [s[1] for s in self.sucesos if s[0] == "texto"]


class Espera(Exception):
    pass


class Reinicia(Exception):
    pass


if __name__ == "__main__":
    import random
    sys.stdout.reconfigure(encoding="utf-8")
    p = Partida(random.random)
    print("reparto", p.v["O%"], "empieza en", p.P)
    print(p.empieza())
    for t in sys.argv[1:]:
        print(t, p.icono(*(int(x) for x in t.split(","))), p.P)
