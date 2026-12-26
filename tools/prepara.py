#!/usr/bin/env python3
"""De los bloques de la cinta (work/cinta, de tools/tsx_parse.py) a los trozos de tools/modulos.py: work/<modulo>.raw.
Comprueba de paso que las cabeceras de la cinta dicen lo que dice modulos.py."""
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from modulos import FICHEROS, MODULOS  # noqa: E402


def bloque(n):
    with open(os.path.join(RAIZ, "work", "cinta", "block%02d.raw" % n), "rb") as f:
        return f.read()


def main():
    cuerpo = {}
    for nombre, n, ini, fin, arranque in FICHEROS:
        assert bloque(n - 1) == b"\xd0" * 10 + nombre.encode(), nombre
        d = bloque(n)
        assert [d[i] | d[i + 1] << 8 for i in (0, 2, 4)] == [ini, fin, arranque], nombre
        assert len(d) == 6 + fin - ini + 1, nombre
        cuerpo[n] = d[6:]
    for m, (n, a, b, org, clase, que) in MODULOS.items():
        with open(os.path.join(RAIZ, "work", m + ".raw"), "wb") as f:
            f.write(cuerpo[n][a:b])


if __name__ == "__main__":
    main()
