#!/usr/bin/env python3
"""Los dos programas en BASIC de la cinta: el cargador y la aventura. Las lineas en texto, y el listado para pasmo.

    basic.py lista MODULO                 las lineas, como las ensenia LIST
    basic.py genera MODULO SALIDA.asm     el listado: una etiqueta por linea y un defb por sentencia, con los comentarios
                                          de src/MODULO.lineas

El programa va tokenizado: cada palabra clave es un byte (0x81-0xFC, o 0xFF y otro) y cada linea empieza por la direccion de
la siguiente y su numero.
"""
import os
import sys
import textwrap

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from modulos import MODULOS  # noqa: E402

INICIO = 0x8000
T = {0x81: "END", 0x82: "FOR", 0x83: "NEXT", 0x84: "DATA", 0x85: "INPUT", 0x86: "DIM", 0x87: "READ", 0x88: "LET", 0x89: "GOTO",
     0x8A: "RUN", 0x8B: "IF", 0x8C: "RESTORE", 0x8D: "GOSUB", 0x8E: "RETURN", 0x8F: "REM", 0x90: "STOP", 0x91: "PRINT",
     0x92: "CLEAR", 0x93: "LIST", 0x94: "NEW", 0x95: "ON", 0x96: "WAIT", 0x97: "DEF", 0x98: "POKE", 0x99: "CONT", 0x9A: "CSAVE",
     0x9B: "CLOAD", 0x9C: "OUT", 0x9D: "LPRINT", 0x9E: "LLIST", 0x9F: "CLS", 0xA0: "WIDTH", 0xA1: "ELSE", 0xA2: "TRON",
     0xA3: "TROFF", 0xA4: "SWAP", 0xA5: "ERASE", 0xA6: "ERROR", 0xA7: "RESUME", 0xA8: "DELETE", 0xA9: "AUTO", 0xAA: "RENUM",
     0xAB: "DEFSTR", 0xAC: "DEFINT", 0xAD: "DEFSNG", 0xAE: "DEFDBL", 0xAF: "LINE", 0xB0: "OPEN", 0xB1: "FIELD", 0xB2: "GET",
     0xB3: "PUT", 0xB4: "CLOSE", 0xB5: "LOAD", 0xB6: "MERGE", 0xB7: "FILES", 0xB8: "LSET", 0xB9: "RSET", 0xBA: "SAVE",
     0xBB: "LFILES", 0xBC: "CIRCLE", 0xBD: "COLOR", 0xBE: "DRAW", 0xBF: "PAINT", 0xC0: "BEEP", 0xC1: "PLAY", 0xC2: "PSET",
     0xC3: "PRESET", 0xC4: "SOUND", 0xC5: "SCREEN", 0xC6: "VPOKE", 0xC7: "SPRITE", 0xC8: "VDP", 0xC9: "BASE", 0xCA: "CALL",
     0xCB: "TIME", 0xCC: "KEY", 0xCD: "MAX", 0xCE: "MOTOR", 0xCF: "BLOAD", 0xD0: "BSAVE", 0xD1: "DSKO$", 0xD2: "SET",
     0xD3: "NAME", 0xD4: "KILL", 0xD5: "IPL", 0xD6: "COPY", 0xD7: "CMD", 0xD8: "LOCATE", 0xD9: "TO", 0xDA: "THEN", 0xDB: "TAB(",
     0xDC: "STEP", 0xDD: "USR", 0xDE: "FN", 0xDF: "SPC(", 0xE0: "NOT", 0xE1: "ERL", 0xE2: "ERR", 0xE3: "STRING$", 0xE4: "USING",
     0xE5: "INSTR", 0xE6: "'", 0xE7: "VARPTR", 0xE8: "CSRLIN", 0xE9: "ATTR$", 0xEA: "DSKI$", 0xEB: "OFF", 0xEC: "INKEY$",
     0xED: "POINT", 0xEE: ">", 0xEF: "=", 0xF0: "<", 0xF1: "+", 0xF2: "-", 0xF3: "*", 0xF4: "/", 0xF5: "^", 0xF6: "AND",
     0xF7: "OR", 0xF8: "XOR", 0xF9: "EQV", 0xFA: "IMP", 0xFB: "MOD", 0xFC: "\\"}
F2 = {0x81: "LEFT$", 0x82: "RIGHT$", 0x83: "MID$", 0x84: "SGN", 0x85: "INT", 0x86: "ABS", 0x87: "SQR", 0x88: "RND", 0x89: "SIN",
      0x8A: "LOG", 0x8B: "EXP", 0x8C: "COS", 0x8D: "TAN", 0x8E: "ATN", 0x8F: "FRE", 0x90: "INP", 0x91: "POS", 0x92: "LEN",
      0x93: "STR$", 0x94: "VAL", 0x95: "ASC", 0x96: "CHR$", 0x97: "PEEK", 0x98: "VPEEK", 0x99: "SPACE$", 0x9A: "OCT$",
      0x9B: "HEX$", 0x9C: "LPOS", 0x9D: "BIN$", 0x9E: "CINT", 0x9F: "CSNG", 0xA0: "CDBL", 0xA1: "FIX", 0xA2: "STICK",
      0xA3: "STRIG", 0xA4: "PDL", 0xA5: "PAD", 0xA6: "DSKF", 0xA7: "FPOS", 0xA8: "CVI", 0xA9: "CVS", 0xAA: "CVD", 0xAB: "EOF",
      0xAC: "LOC", 0xAD: "LOF", 0xAE: "MKI$", 0xAF: "MKS$", 0xB0: "MKD$"}
MSX = {0xA5: "\u00d1", 0xA4: "\u00f1"}


def programa(modulo):
    with open(os.path.join(RAIZ, "work", modulo + ".raw"), "rb") as f:
        return f.read()


def sentencias(d):
    """Los trozos del cuerpo tokenizado de una linea, partidos por los dos puntos que no van entre comillas ni en un comentario."""
    o, ini, i, cita, rem = [], 0, 0, False, False
    while i < len(d):
        c = d[i]
        if c == 0x22:
            cita = not cita
        elif not cita and not rem:
            if c == 0x3A:
                i += 1
                o.append((ini, d[ini:i]))
                ini = i
                if d[i:i + 1] == b"\x8f":
                    rem = True
                continue
            if c == 0x8F:
                rem = True
            i += {0x0B: 2, 0x0C: 2, 0x0D: 2, 0x0E: 2, 0x1C: 2, 0x0F: 1, 0x1D: 4, 0x1F: 8, 0xFF: 1}.get(c, 0)
        i += 1
    if ini < len(d):
        o.append((ini, d[ini:]))
    return o


def texto(d):
    s, i, cita = "", 0, False
    while i < len(d):
        c = d[i]
        i += 1
        if c == 0x22:
            cita = not cita
        if cita or 0x20 <= c < 0x7F:
            s += MSX.get(c) or chr(c)
        elif c in (0x0E, 0x1C):
            s += str(d[i] | d[i + 1] << 8)
            i += 2
        elif c == 0x0F:
            s += str(d[i])
            i += 1
        elif c == 0x0C:
            s += "&H%X" % (d[i] | d[i + 1] << 8)
            i += 2
        elif 0x11 <= c <= 0x1A:
            s += str(c - 0x11)
        elif c == 0x1D:                                                # simple precision: exponente y seis cifras en BCD
            s += "%g" % (float("0." + d[i + 1:i + 4].hex()) * 10 ** (d[i] - 0x40))
            i += 4
        elif c == 0xFF:
            s += F2[d[i]]
            i += 1
        elif c in T:
            p = T[c]
            if p.isalpha() and p not in ("FN", "ERL", "TIME", "OFF", "USR"):
                if s and s[-1] not in ": (":
                    p = " " + p
                if d[i:i + 1] not in (b":", b"", b"("):
                    p += " "
            s += p
        else:
            raise ValueError("byte %02X" % c)
    return s.replace("REM '", "'")


def lineas(d):
    """[(direccion, la de la siguiente, numero, cuerpo tokenizado)] del programa."""
    a, o = INICIO + 1, []
    while True:
        i = a - INICIO
        sig = d[i] | d[i + 1] << 8
        if not sig:
            return o, a + 2
        assert d[sig - INICIO - 1] == 0
        o.append((a, sig, d[i + 2] | d[i + 3] << 8, d[i + 4:sig - INICIO - 1]))
        a = sig


def como_texto(modulo):
    """{numero: linea} con el texto de LIST."""
    r = {}
    for a, sig, n, c in lineas(programa(modulo))[0]:
        t = texto(c)
        r[n] = t[1:] if t.startswith(":'") else t
    return r


def comentarios(modulo):
    """src/MODULO.lineas:  `S 102 titulo` abre un apartado delante de la linea 102; `102 texto` la comenta; `F 0xAAAA texto`, lo que
    hay detras del programa."""
    secc, com, fin = {}, {}, {}
    with open(os.path.join(RAIZ, "src", modulo + ".lineas"), encoding="utf-8") as f:
        for ln in f:
            ln = ln.rstrip("\n")
            if not ln.strip() or ln.startswith("#"):
                continue
            k, r = ln.split(None, 1)
            if k == "S":
                n, r = r.split(None, 1)
                secc.setdefault(int(n), []).append(r)
            elif k == "F":
                n, r = r.split(None, 1)
                fin[int(n, 16)] = r
            else:
                assert int(k) not in com, k
                com[int(k)] = r
    return secc, com, fin


def fila(d, a, t=""):
    return ["\tdefb " + ",".join("0%02xh" % x for x in d[i:i + 24]) + "\t;%04x%s" % (a + i, "  " + t if t and not i else "") for i in range(0, len(d), 24)]


def genera(modulo, salida):
    d = programa(modulo)
    ls, fin = lineas(d)
    secc, com, cola = comentarios(modulo)
    nums = {n for _, _, n, _ in ls}
    assert set(secc) | set(com) <= nums, sorted((set(secc) | set(com)) - nums)
    o = ["; " + "=" * 74, "; COBRA'S ARC (Dinamic, 1986, MSX) - " + MODULOS[modulo][5], "; Generado por tools/basic.py: el programa tokenizado, linea a linea, con los comentarios de src/%s.lineas." % modulo,
         "; " + "=" * 74, "", "\torg 0%04xh" % INICIO, "", "\tdefb 0\t;8000  el cero que va delante de todo programa en BASIC"]
    for k, (a, sig, n, c) in enumerate(ls):
        for s in secc.get(n, []):
            o += ["", "; " + "-" * 74] + ["; " + x for x in textwrap.wrap(s, 120)] + ["; " + "-" * 74]
        o.append("")
        if n in com:
            o += ["; " + x for x in textwrap.wrap(com[n], 120)]
        o.append("LINEA_%d:" % n)
        o.append("\tdefw %s,%d\t;%04x  linea %d" % ("LINEA_%d" % ls[k + 1][2] if k + 1 < len(ls) else "FIN", n, a, n))
        for i, t in sentencias(c):
            o += fila(t, a + 4 + i, texto(t))
        o.append("\tdefb 0\t;%04x" % (sig - 1))
    o += ["", "FIN:\t\t; un enlace a cero: se acabo el programa", "\tdefw 0\t;%04x" % (fin - 2)]
    cortes = sorted(cola) + [INICIO + len(d)]
    assert cortes[0] == fin, hex(fin)
    for a, b in zip(cortes, cortes[1:]):
        o += [""] + ["; " + x for x in textwrap.wrap(cola[a], 120)] + fila(d[a - INICIO:b - INICIO], a)
    with open(salida, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(o) + "\n")
    print("%s: %d lineas de BASIC, %d comentadas" % (salida, len(ls), len(com)))


if __name__ == "__main__":
    if sys.argv[1] == "genera":
        genera(sys.argv[2], sys.argv[3])
    else:
        sys.stdout.reconfigure(encoding="utf-8")
        for n, t in como_texto(sys.argv[2]).items():
            print(n, t)
