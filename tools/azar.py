#!/usr/bin/env python3
"""El azar del juego. Todas las tiradas son RND(-TIME), y RND con un numero negativo siembra: lo que sale solo depende de TIME, el contador de
interrupciones. Aqui se llama a la RND de la ROM (0x2BDF) con todos los valores que puede tener TIME, de 1 a 65535, y se cuenta lo que da cada tirada.

    azar.py       escribe medidas/azar.txt
"""
import collections
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
from maquina import DAC, RND, Maquina  # noqa: E402

VALTYP, VUELTA = 0xF663, 0xE000


def tabla(tiempos):
    """[RND(-t)] con la rutina de la ROM."""
    m = Maquina()
    m.hasta(m.CHGET)
    sp, o = m.z.sp, []
    m.vr[1] &= 0xDF                                                    # sin interrupciones
    for t in tiempos:
        m.mem[VALTYP] = 8
        c = str(t)
        m.mem[DAC] = 0xC0 + len(c)
        for k in range(7):
            m.mem[DAC + 1 + k] = int((c + "0" * 14)[2 * k:2 * k + 2], 16)
        m.z.sp = sp - 2
        m.pw(sp - 2, VUELTA)
        m.z.pc = RND
        assert m.hasta(VUELTA, tope=50) == VUELTA
        d = bytes(m.mem[DAC:DAC + 8])
        o.append(float("0." + d[1:].hex()) * 10 ** (d[0] - 0x40) if d[0] else 0.0)
    return o


def main():
    r = tabla(range(1, 65536))
    with open(os.path.join(RAIZ, "medidas", "azar.txt"), "w", encoding="utf-8", newline="\n") as f:
        for n, que in ((22, "el reparto (linea 10)"), (3, "donde se empieza (10) y la llave (5015)"), (5, "si hablan los enanos (400 y 500)"), (10, "Graudler (700)"),
                       (15, "consultar (4400)"), (4, "si se mueven los personajes (5500)"), (2, "a donde (5501, 5502)")):
            c = collections.Counter(int(x * n) for x in r)
            t = "INT(RND*%d), %s: %s" % (n, que, " ".join("%d:%.2f%%" % (k, 100 * c[k] / len(r)) for k in range(n)))
            print(t)
            f.write(t + "\n")


if __name__ == "__main__":
    main()
