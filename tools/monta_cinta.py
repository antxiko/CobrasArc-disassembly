#!/usr/bin/env python3
"""Monta la cinta entera con lo que dan los nueve listados ensamblados (work/<modulo>.bin) y comprueba que sale la original.

src/cinta.json lleva lo que no es de los ficheros: los metadatos del volcado y los parametros de cada bloque KCS (velocidad,
piloto, pausas). Cada fichero son dos bloques: el de cabecera (diez veces 0xD0, "binario", y el nombre de seis letras) y el
de datos (carga, fin y arranque, y detras los bytes)."""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from modulos import FICHEROS, MODULOS  # noqa: E402

SHA = "06d23aa9f73fc6a73785c446d45b8d037fadb7fe761b194d75fa93a64e7fcd86"


def monta():
    datos = []
    for nombre, n, ini, fin, arranque in FICHEROS:
        cuerpo = b""
        for m, v in MODULOS.items():
            if v[0] == n:
                assert v[1] == len(cuerpo), m
                with open(os.path.join(RAIZ, "work", m + ".bin"), "rb") as f:
                    cuerpo += f.read()
        assert len(cuerpo) == fin - ini + 1, nombre
        datos += [b"\xd0" * 10 + nombre.encode(), struct.pack("<3H", ini, fin, arranque) + cuerpo]
    with open(os.path.join(RAIZ, "src", "cinta.json"), encoding="utf-8") as f:
        man = json.load(f)
    datos = iter(datos)
    o = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    for b in man["blocks"]:
        cab, d = bytes.fromhex(b["head"]), next(datos) if b.get("data") else b""
        o.append(b["id"])
        o += (struct.pack("<I", len(cab) + len(d)) if b["id"] == 0x4B else b"") + cab + d
    assert next(datos, None) is None
    return bytes(o)


if __name__ == "__main__":
    c = monta()
    h = hashlib.sha256(c).hexdigest()
    print("  cinta: %d bytes  %s  %s" % (len(c), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    sys.exit(h != SHA)
