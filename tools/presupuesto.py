#!/usr/bin/env python3
"""Presupuesto de la cinta: cada byte de los seis ficheros es una de estas tres cosas, o no esta explicado.

  - codigo Z80 que el trazador alcanza siguiendo el flujo desde los puntos de entrada;
  - un dato dentro de un rango con nombre (directiva D de las notas);
  - programa en BASIC: una linea que tools/basic.py sabe leer entera, o un resto con su explicacion (directiva F de las .lineas).

Un byte puede reensamblar bien y estar sin explicar: por eso va aparte de `make verify`.
Uso: presupuesto.py <directorio_work> <directorio_src>
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import basic  # noqa: E402
from modulos import MODULOS  # noqa: E402

NADA, CODIGO, DATOS, BASIC = 0, 1, 2, 3


def reparte(m, work, src):
    _, a, b, org, clase, _ = MODULOS[m]
    n = b - a
    e = bytearray(n)
    if clase == "basic":
        ls, fin = basic.lineas(basic.programa(m))
        for x, sig, _, c in ls:
            basic.texto(c)
        _, _, cola = basic.comentarios(m)
        for i in range(n):
            e[i] = BASIC if org + i < fin else DATOS if cola and org + i >= min(cola) else NADA
        return e
    with open(os.path.join(work, m + ".trace.json")) as f:
        for t, x, y in json.load(f)["blocks"]:
            if t == "c":
                e[x - org:y - org] = bytes([CODIGO]) * (y - x)
    with open(os.path.join(src, m + ".notes"), encoding="utf-8") as f:
        for ln in f:
            if ln.startswith("D "):
                p = ln.split()
                for i in range(int(p[1], 0) - org, int(p[2], 0) - org):
                    if e[i] == NADA:
                        e[i] = DATOS
    return e


def cuenta(work, src):
    return {m: [reparte(m, work, src).count(k) for k in (CODIGO, DATOS, BASIC, NADA)] for m in MODULOS}


if __name__ == "__main__":
    t = cuenta(*sys.argv[1:3])
    print("  %-16s %7s %7s %7s %13s" % ("", "codigo", "datos", "BASIC", "sin explicar"))
    for m, v in t.items():
        print("  %-16s %7d %7d %7d %13d" % (m, *v))
    s = [sum(v[k] for v in t.values()) for k in range(4)]
    print("  %-16s %7d %7d %7d %13d   de %d bytes" % ("total", *s, sum(s)))
    print("  explicado: %.2f %%" % (100 * (sum(s) - s[3]) / sum(s)))
    sys.exit(1 if s[3] else 0)
