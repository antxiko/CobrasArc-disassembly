#!/usr/bin/env python3
"""Los 107 textos de la cinta (0x009B, src/datos.asm), limpios, y su traduccion al ingles (tools/traducciones.tsv). Como programa, la tabla en Markdown."""
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402

SOBRAN = {28, 66, 67, 70, 77, 99, 106}                                 # ninguna linea los pide
NO_LLEGAN = {36, 43, 46}                                               # solo los piden lineas a las que no se llega


def textos():
    """Con la enie en su sitio, los saltos de linea como / y los pasos atras como <."""
    return ["".join({13: "/", 8: "<", 0x40: "ñ", 0x7F: "©"}.get(c, chr(c)) for c in t).strip() for t in F.TEXTOS]


def traducciones():
    with open(os.path.join(RAIZ, "tools", "traducciones.tsv"), encoding="utf-8") as f:
        return dict((int(a), b) for a, b in (ln.rstrip("\n").split("\t") for ln in f if ln.strip()))


def direccion(n):
    return 0x9B + sum(1 + len(t) for t in F.TEXTOS[:n])


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    tr = traducciones()
    print("| N. | Direccion | Original | Ingles | MP3 |\n|---|---|---|---|---|")
    for n, t in enumerate(textos()):
        nota = " *(no sale nunca)*" if n in SOBRAN | NO_LLEGAN else ""
        print("| %d | 0x%04X | %s%s | %s | %s |" % (n, direccion(n), t.replace("|", "\\|") or "(un espacio)", nota, tr[n], "" if n in {73, 74, 75} | SOBRAN | NO_LLEGAN else "voz_%03d" % n))
