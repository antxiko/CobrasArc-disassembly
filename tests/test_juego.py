"""La cinta ejecutada en el emulador de tools/ (gcc y la ROM de un MSX1 europeo: MSX_BIOS), contra los dibujos hechos desde la cinta y contra lo que se
afirma del juego. Sin ROM, falla. Cada paso de una Jugada compara la pantalla entera, las variables del BASIC y la memoria del juego con el modelo."""
import os
import sys
import unittest

import numpy as np

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import aventura as A  # noqa: E402
import azar  # noqa: E402
import coteja as C  # noqa: E402
import cubierto as K  # noqa: E402
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import sonidos as S  # noqa: E402
from maquina import Maquina  # noqa: E402


def pantalla(m):
    return np.frombuffer(m.indices(), np.uint8).reshape(192, 256)


class Juego(unittest.TestCase):
    def test_01_la_pantalla_de_carga(self):
        m = Maquina().enciende(hasta=0xD265)                           # va a arrancar DAT: SCR ya ha pintado
        self.assertEqual(int((pantalla(m) != F.carga()).sum()), 0)

    def test_02_las_dos_soluciones_de_principio_a_fin(self):
        for cual, n in (("corta", 36), ("completa", 53)):
            r, s, ic = C.solucion(cual)
            self.assertEqual(len(ic), n)
            g = E.Jugada(r, s)
            v = [g.icono(*a) for a in ic]
            self.assertEqual(v, ["icono"] * (n - 1) + ["tecla"])
            self.assertEqual((C.variables(g.m)["P%"], sum(g.j.puntos), g.j.fallos), (3, 0, []))
            self.assertEqual(C.variables(g.m)["T%"], {"corta": 74, "completa": 95}[cual])

    def test_03_todos_los_iconos_en_cada_situacion(self):
        r, s, ic = C.solucion("corta")
        j = C.pareja(r, s)
        a, b = C.recorre(j, ic, True)
        self.assertEqual((j.fallos, sum(j.puntos)), ([], 0))
        self.assertGreater(b, 700)

    def test_04_las_84_escenas_y_los_107_textos(self):
        self.assertEqual(K.dice_todo(S.en_un_icono()), [0, 0])

    def test_05_los_52_dibujos(self):
        m = S.en_un_icono()
        q = F.Pantalla()
        q.pat[:6144], q.col[:] = bytes(m.vram[0:6144]), bytes(m.vram[0x2000:0x3800])
        for n in range(1, 53):
            for doble in (0, 128) if F.DIBUJOS[n][0] < 12 else (0,):
                S.llama_y_queda(m, 0xCC06, c=n | doble, l=2, h=3)
                q.dibuja(n, 2, 3, bool(doble))
                self.assertEqual((bytes(m.vram[0:6144]), bytes(m.vram[0x2000:0x3800])), (bytes(q.pat[:6144]), bytes(q.col)), n)

    def test_06_con_joystick(self):
        self.assertEqual(K.con_joystick().q.P, 3)

    def test_07_guardar_y_cargar_en_cinta(self):
        g = K.cassette()
        self.assertEqual(bytes(g.m.grabado[0]), b"\xd0" * 10 + b"COBRA ")
        self.assertEqual(bytes(g.m.grabado[1][:4]), bytes([0x07, 0xCB, 0x2C, 0xCB]))

    def test_08_el_hechicero_solo_deja_una_orden(self):
        K.muertes()

    def test_09_peleas_y_puertas(self):
        for g in K.otros():
            self.assertEqual(g.j.fallos, [])

    def test_10_ctrl_stop(self):
        K.ctrl_stop()

    def test_11_la_voz_sale_por_el_altavoz_de_las_teclas(self):
        g = E.Jugada(5, 0)
        g.m.sonidos()
        g.icono(A.SITUACION)
        self.assertLessEqual(len([x for x in g.m.sonidos() if x[1] == 16]), 2)                 # callada
        g.icono(A.VOZ)
        g.m.sonidos()
        g.icono(A.SITUACION)
        s = g.m.sonidos()
        self.assertGreater(len([x for x in s if x[1] == 16]), 3000)
        self.assertEqual([x for x in s if x[1] < 14], [])                                      # y nada en el PSG

    def test_12_las_reglas_de_la_voz(self):
        """CH, QU, LL, CE y CI: el texto suena igual que la lista de sonidos que dicen las notas de 0xCDD3."""
        m = S.en_un_icono()
        letra = {}
        for k in range(26):
            letra.setdefault(F.palabra(F.D, 0xE3F + 2 * k), chr(65 + k))                       # C, H y K son tambien Z, X y Q
        for t, son in ((b"hechicero", "EKHICERO"), (b"Quema", "KEMA"), (b"llave", "YAVE"), (b"casa, 9 zocalos", "KASACOKALOS"), (b"el dragon", "ELDRAGON")):
            for i, c in enumerate(t + b"\xff"):
                m.mem[0xE100 + i] = c
            e = m.guarda()
            m.z.sp -= 2
            m.pw(m.z.sp, S.VUELTA)
            m.z.h, m.z.l, m.z.b, m.z.c, m.z.pc = 0xE1, 0, 0, 200, S.DICE
            o = ""
            while m.hasta(S.TOCA, S.VUELTA, tope=2000) == S.TOCA:
                o += letra[m.z.hl]
            m.recupera(e)
            self.assertEqual(o, son)

    def test_13_el_azar_es_parejo(self):
        r = azar.tabla(range(1, 65536, 7))
        for n in (22, 3, 5, 4, 2):
            c = np.bincount([int(x * n) for x in r], minlength=n)
            self.assertLess(c.max() / c.min(), 1.15, n)

    def test_14_nadie_lee_los_restos(self):
        """La partida completa, sin contar la carga: ni la musica de 0x174E, ni sus notas de 0xD03F, ni 0x163F."""
        r, s, ic = C.solucion("completa")
        g = E.Jugada(r, s)
        for a in ic:
            g.icono(*a)
        for a, b in ((0x174E, 0x1AED), (0xD03F, 0xD0A9), (0x163F, 0x16F1), (0xD0AB, 0xD0AD), (0xD0B3, 0xD0B4)):
            self.assertEqual(sum(g.m.leido[a:b]), 0, hex(a))
        self.assertGreater(sum(g.m.leido[0x170A:0x174E]), 0)


if __name__ == "__main__":
    unittest.main()
