"""Las 68 localidades: el nombre que sale de su descripcion, quien puede estar en cada una y que cuesta entrar."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import aventura as A  # noqa: E402
import explora  # noqa: E402
import formatos as F  # noqa: E402

# por el texto que la describe (lineas 2000 a 2067): castellano, ingles
POR_TEXTO = {0: ("caverna", "cavern"), 1: ("corredor", "corridor"), 2: ("ARCA", "THE ARK"), 5: ("pozo de lodo", "mud pit"), 3: ("PRINC. COBRA", "PRINCE COBRA"),
             6: ("TEMPLO COBRA", "COBRA TEMPLE"), 8: ("CASTILLO", "CASTLE"), 9: ("TEMPLO MAGICO", "MAGIC TEMPLE"), 10: ("HECHICERO", "SORCERER"), 12: ("mar", "sea"),
             13: ("mar, temporal", "stormy sea"), 14: ("te hundes", "you sink"), 15: ("cordillera", "mountains"), 16: ("cordillera", "mountains"),
             17: ("cordillera", "mountains"), 18: ("orilla", "seashore"), 19: ("desierto", "desert"), 20: ("HYRGA", "HYRGA"), 21: ("GREYSTONE", "GREYSTONE"),
             22: ("VENDHA", "VENDHA"), 23: ("en el templo", "in the temple"), 24: ("en el castillo", "in the castle"), 25: ("DRAGON", "DRAGON")}
PERSONAJES = {0: "Servax", 7: "Servax", 58: "Sivilix", 65: "Sivilix", 9: "Graudler", 15: "Dragora", 25: "Dragora", 16: "Gurka", 57: "Gurka", 64: "Gurka"}
SALIDAS = (49, 52, 55)
POZOS = (4, 8, 11, 67)
HUNDEN = (33, 51)
MAR = (28, 29, 30, 31, 32, 34, 43, 47, 50, 54)
CON_OBJETO = sorted(set(F.REPARTOS))


def vista(n, cambios=None, reparto=0):
    """La partida recien llegada a la localidad n, antes de que pase nada. Sin objetos en el suelo, salvo la
    balsa y la llave, que estan siempre en el mismo sitio."""
    p = explora.partida(reparto, 0, pantalla=True)
    p.v.update(cambios or {})
    for k in range(68):
        if p.sitios[k] & 7 not in (0, 4, 6):
            p.sitios[k] &= 0xF0
    q = p.pantalla
    q.pat[0xC00:0xF00] = bytes(0x300)
    q.x, q.y = 0, 0x68
    p.v["P%"], p.pos, p.pila, p.sucesos = n, (100, 0), [], []
    p.corre(hasta=101)
    return p


def descripcion(n):
    """El texto que dice donde se esta: si hay alguien vivo, el suyo, que es el ultimo."""
    t = [x for x in vista(n).textos() if x < 56]
    return 3 if n == 6 else t[-1]


def nombre(n, idioma="es"):
    return POR_TEXTO[descripcion(n)][idioma == "en"]


if __name__ == "__main__":
    for n in range(68):
        print(n, descripcion(n), nombre(n), "/", nombre(n, "en"))
