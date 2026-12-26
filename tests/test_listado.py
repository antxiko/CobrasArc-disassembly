"""Lo que se puede comprobar con la cinta y los listados, sin emulador, numpy ni PIL. Antes, `make listado verify`."""
import hashlib
import json
import os
import re
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import aventura as A  # noqa: E402
import basic  # noqa: E402
import explora  # noqa: E402
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402
import presupuesto  # noqa: E402
import salas  # noqa: E402
import textos  # noqa: E402
from modulos import BASIC, MODULOS, Z80  # noqa: E402


def src(n):
    with open(os.path.join(RAIZ, "src", n), encoding="utf-8") as f:
        return f.read()


def medida(n):
    with open(os.path.join(RAIZ, "medidas", n), encoding="utf-8") as f:
        return json.load(f)


def juega(reparto, salida, iconos, **k):
    p = explora.partida(reparto, salida, **k)
    for a in iconos:
        p.icono(*a)
    return p


def puntos(p):
    """El tanto por ciento que escribe la linea 9000."""
    return int(re.search(r"(-?\d+)%", "".join(s[1] for s in p.sucesos if s[0] == "letra")).group(1))


class Listado(unittest.TestCase):
    def test_la_cinta_sale_identica(self):
        self.assertEqual(hashlib.sha256(monta_cinta.monta()).hexdigest(), monta_cinta.SHA)

    def test_cada_trozo_ensamblado_es_el_de_la_cinta(self):
        for m in MODULOS:
            with open(os.path.join(RAIZ, "work", m + ".bin"), "rb") as f, open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as g:
                self.assertEqual(f.read(), g.read(), m)

    def test_nada_sin_explicar(self):
        t = presupuesto.cuenta(os.path.join(RAIZ, "work"), os.path.join(RAIZ, "src"))
        self.assertEqual(sum(v[3] for v in t.values()), 0)
        self.assertEqual([sum(v[k] for v in t.values()) for k in range(3)], [3380, 27555, 7956])

    def test_los_listados_del_basic_estan_al_dia(self):
        for m in BASIC:
            with tempfile.TemporaryDirectory() as d:
                f = os.path.join(d, "x.asm")
                sys.stdout, viejo = open(os.devnull, "w", encoding="utf-8"), sys.stdout
                try:
                    basic.genera(m, f)
                finally:
                    sys.stdout.close()
                    sys.stdout = viejo
                with open(f, encoding="utf-8") as g:
                    self.assertEqual(g.read(), src(m + ".asm"))

    def test_mas_de_la_mitad_comentada(self):
        n = c = 0
        for m in Z80:
            for ln in src(m + ".asm").split("\n"):
                k = re.match(r"^\t(?!defb|defw|org)[^;]*;[0-9a-f]{4}(.*)$", ln)
                if k:
                    n, c = n + 1, c + (";" in k.group(1))
        self.assertGreater(c / n, 0.5)
        self.assertGreater(len(basic.comentarios("juego")[1]) / len(basic.como_texto("juego")), 0.55)

    def test_sin_llamadas_sin_nombre(self):
        for m in Z80:
            self.assertNotRegex(src(m + ".asm"), r"\tcall L_")


class Aventura(unittest.TestCase):
    def test_los_66_comienzos_tienen_solucion(self):
        s = medida("soluciones.json")
        self.assertEqual(len(s), 66)
        for k, ic in s.items():
            p = juega(*(int(x) for x in k.split(",")), ic)
            self.assertEqual((p.P, p.espera), (3, "tecla"), k)
            self.assertIn(2, p.textos())
        n = [len(x) for x in s.values()]
        self.assertEqual((min(n), max(n)), (36, 61))

    def test_la_mas_corta_no_se_puede_acortar(self):
        s = medida("soluciones.json")["5,0"]
        self.assertEqual(len(explora.corta(explora.partida(5, 0), lambda p: p.P == 3)[0]), len(s))

    def test_lo_mas_que_se_saca_es_el_95_por_ciento(self):
        s = medida("solucion.json")
        c = s["completa"]
        p = juega(c["reparto"], c["salida"], c["iconos"])
        self.assertEqual(puntos(p), 95)
        self.assertIn(A.BALSA, p.lleva)                                # con la balsa, que tenia que dar 5
        # lo mas que puede dar cada cosa en la linea 9000: con todo hecho, 95; el dragon del templo cuenta 14 y el del castillo, nada
        q = explora.partida(5, 0)
        q.v.update({"HE%": 0, "CB%": 0, "DR%": 0, "D2%": 0, "GR%": 0, "SI%": 1, "CO%": 1, "RE%": 1, "ES%": 1, "LL%": 1, "BA%": 1, "TE%": 1, "P%": 3})
        for x, v, da in ((None, 0, 95), ("D2%", 1, 95), ("BA%", 0, 95), ("DR%", 1, 81), ("GR%", 1, 89)):
            z = explora.estado(q)
            if x:
                q.v[x] = v
            q.pos, q.sucesos = (9000, 0), []
            q.corre()
            self.assertEqual(puntos(q), da, x)
            explora.pon(q, z)

    def test_a_las_68_localidades_se_llega(self):
        self.assertEqual(len(explora.alcanzables()), 68)

    def test_las_salidas_llevan_siempre_a_la_de_al_lado(self):
        for n, s in explora.mapa().items():
            for k, q in s.items():
                self.assertIn(q, range(68))
                if k in (A.ESTE, A.OESTE):
                    a, b = ((n // 7, q // 7) if n < 56 else (n // 2, q // 2))
                    self.assertEqual(a, b, (n, q))

    def test_los_textos_traducidos(self):
        self.assertEqual(len(F.TEXTOS), 107)
        self.assertEqual(sorted(textos.traducciones()), list(range(107)))

    def test_las_pistas_del_filosofo_son_falsas(self):
        m = explora.mapa()[9]
        self.assertIn(m[A.OESTE], salas.POZOS)                         # "Una sorpresa te espera al oeste"
        self.assertNotIn(m[A.NORTE], salas.POZOS + salas.HUNDEN + salas.MAR)          # "No vayas al norte o moriras"
        # "solo el silex lo matara": con el silex y sin la copa, el Principe Cobra mata
        p = explora.partida(0, 0)
        p.lleva, p.v["SI%"], p.v["P%"], p.pos = [A.SILEX], 1, 5, (100, 0)
        p.corre()
        p.icono(A.ESTE)
        self.assertEqual((p.espera, 54 in p.textos()), ("tecla", True))

    def test_la_frase_del_castillo_es_un_camino(self):
        """Nunca Se Esclarece Nada Oscuro: sur, este, norte y oeste dan la vuelta al castillo desde la entrada, pasando por la 63."""
        self.assertEqual("".join(x[0] for x in "Nunca Se Esclarece Nada Oscuro".split()), "NSENO")
        self.assertIn(b"Nunca Se Esclarece Nada Oscuro", F.TEXTOS[31])
        m, n, c = explora.mapa(), 62, []
        for k in (A.SUR, A.ESTE, A.NORTE, A.OESTE):
            n = m[n][k]
            c.append(n)
        self.assertEqual(c, [64, 65, 63, 62])

    def test_a_gurka_no_lo_comprueba_nadie_al_cargar(self):
        """Linea 4177: mira 0xCB4C, que es Sivilix. Un 7 en el byte de Gurka pasa."""
        p = explora.partida(5, 0)
        p.icono(A.CASSETTE, 2, 2)
        c = bytearray(p.cinta)
        self.assertEqual(len(c), 38)
        c[0x24] = 7
        p.cinta = bytes(c)
        self.assertNotIn(35, [s[1] for s in p.icono(A.CASSETTE, 1, 2) if s[0] == "texto"])
        self.assertEqual(p.v["GU%"], 7)
        c[0x1F] = 7                                                    # Servax si
        p.cinta = bytes(c)
        self.assertIn(35, [s[1] for s in p.icono(A.CASSETTE, 1, 2) if s[0] == "texto"])

    def test_donde_estan_los_personajes_no_se_guarda(self):
        p = explora.partida(5, 0)
        p.icono(A.CASSETTE, 2, 2)
        antes = bytes(p.mem[0xCBCC:0xCBD0])
        p.mem[0xCBCC:0xCBD0] = bytes([7, 65, 25, 64])
        p.icono(A.CASSETTE, 1, 2)
        self.assertNotEqual(bytes(p.mem[0xCBCC:0xCBD0]), antes)

    def test_textos_que_nadie_pide(self):
        """Todos los USR2 del programa, con lo que puede valer cada cuenta."""
        n = set()
        for t in A.LINEAS.values():
            n |= {int(x) for x in re.findall(r"USR2\((\d+)\)", t)}
            n |= {int(x) for x in re.findall(r"(?:M|W)%=(\d+)", t)}
        n |= {39 + k for k in range(1, 7)} | {87 + k for k in range(1, 7)} | {79 + k for k in (1, 2, 3)} | {103, 104} | {29, 30, 31, 32, 33} | {59, 60}
        n |= {11 - 0, 11 - 1, 26 - 0, 26 - 1, 7 - 0, 7 - 1, 4 - 0, 4 - 1}                       # vivos y muertos
        n |= {56, 57, 58, 59, 60, 61, 73}                              # las salidas (0xD76B)
        self.assertEqual(set(range(107)) - n, textos.SOBRAN)

    def test_nadie_salta_a_los_restos(self):
        t = " ".join(A.LINEAS.values())
        for n in (9030, 9040, 5250):
            self.assertNotRegex(t, r"(GOTO|GOSUB)\s*%d\b" % n)

    def test_la_balsa_en_la_40_hunde(self):
        p = explora.partida(5, 0)
        p.v.update({"P%": 40, "BA%": 1})
        p.lleva, p.pos = [A.BALSA], (100, 0)
        p.corre()
        p.icono(A.USAR, A.BALSA)
        self.assertEqual((p.P, p.espera), (33, "tecla"))


if __name__ == "__main__":
    unittest.main()
