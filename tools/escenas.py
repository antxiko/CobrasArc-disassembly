#!/usr/bin/env python3
"""Los GIF: la cinta ejecutada (tools/maquina.py) y jugada con las teclas del cursor y la barra, al ritmo del MSX (50,16 cuadros por segundo).

    escenas.py <carpeta> [nombre ...]

El azar del BASIC (RND) se fija para que salga lo que ensenia cada escena: el reparto de los objetos, el sitio donde se empieza, donde estan los personajes
y si hablan. Todo lo demas es el juego tal cual. Cada paso se compara a la vez con el modelo (tools/coteja.py).
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import explora  # noqa: E402
import vdp  # noqa: E402
from aventura import BALSA, CASSETTE, COGER, CONSULTAR, COPA, ENTRAR, ESPADA, ESTE, LLAVE, MIRAR, NORTE, OESTE, RELOJ, SALIR, SILEX, SITUACION, STOP, SUR, USAR, VOZ  # noqa: E402,F401
from coteja import pareja, solucion  # noqa: E402
from maquina import ARRANQUE, HZ, imagen  # noqa: E402

_CARGADA = {}


class Jugada:
    """Una partida con su azar fijado. `va(meta)` llega por el camino mas corto a donde meta(partida) se cumpla."""

    def __init__(self, reparto=5, salida=0, mando="T", **k):
        self.op = (reparto, salida, k)
        self.j = pareja(reparto, salida, mando, **k)
        self.m, self.q = self.j.m, self.j.q

    def dice(self, **k):
        """Cambia lo que sale a partir de ahora: {linea: valor}; None, lo de siempre."""
        viejo = self.op[2]
        from coteja import fijo
        base = fijo(**viejo)
        d = {int(x[1:]): v for x, v in k.items()}
        self.j.dice = lambda n: d[n] if n in d else base(n)

    def camino(self, meta):
        r, s, k = self.op
        k = {x: v for x, v in k.items() if x != "llave"}
        p = explora.partida(r, s, **k)
        explora.pon(p, explora.estado(self.q))
        o, _ = explora.corta(p, meta)
        assert o is not None, "no se llega"
        return o

    def va(self, meta, pausa=0):
        for a in self.camino(meta):
            r = self.icono(*a)
            self.m.cuadros(pausa)
        return self

    def sitio(self, n, pausa=0):
        return self.va(lambda p: p.P == n, pausa) if self.q.P != n else self

    def icono(self, *a):
        r = self.j.icono(*a)
        assert not self.j.fallos, self.j.fallos
        return r

    def rueda(self, que):
        g = vdp.Gif(1000 / HZ)
        self.m.cada_cuadro = lambda m: g.pon(imagen(m.indices()))
        try:
            que()
        finally:
            self.m.cada_cuadro = None
        return g


def lleva(*x):
    return lambda p: set(x) <= set(p.lleva)


def con_todo(p):
    """En la puerta del templo con la llave, y muertos el dragon y el Principe Cobra."""
    return p.P == 10 and {ESPADA, LLAVE} <= set(p.lleva) and not p.v["CB%"] and not p.v["DR%"]


def escenas():
    """{nombre: (que hace falta para montarla, lo que se rueda)}. Lo primero devuelve la jugada, ya en su sitio."""
    def pasos(*o, antes=60, entre=120, final=200):
        def f(g):
            g.m.cuadros(antes)
            for k, a in enumerate(o):
                g.icono(*a)
                g.m.cuadros(entre if k + 1 < len(o) else final)
        return f

    def al(sitio, *lleva_, **k):
        """Hasta ese sitio, llevando eso."""
        def f():
            g = Jugada(**k)
            if lleva_:
                g.va(lleva(*lleva_))
            return g.sitio(sitio)
        return f

    def cargando():
        """La cinta, hasta que arranca DAT: la pantalla de carga ya esta puesta."""
        g = Jugada(5, 0)
        g.m.enciende(hasta=0xD265)
        return g

    def presentacion(g):
        m = g.m
        for _ in range(150):                                           # la cinta de verdad tarda minutos: aqui la pantalla se queda tres segundos
            m.cada_cuadro(m)
        assert m.hasta_con_cinta(ARRANQUE) == ARRANQUE
        m.titulo(5, 0)
        m.cuadros(250)
        m.pulsa(" ")
        assert m.hasta_linea(98) == 98
        m.suelta()
        m.cuadros(75)
        m.pulsa("T")
        assert m.hasta_linea(99) == 99
        m.suelta()
        m.espera_icono(azar=g.j.dice)
        m.cuadros(150)

    def entera(cual):
        r, s, ic = solucion(cual)

        def f(g):
            g.m.cuadros(100)
            for a in ic:
                g.icono(*a)
                g.m.cuadros(30)
            g.m.cuadros(250)
        return (lambda: Jugada(r, s)), f

    def gurka():
        """Con la llave y la espada, al lado de la 16, donde espera Gurka."""
        g = Jugada(reparto=5)
        g.va(lleva(COPA, LLAVE, ESPADA)).sitio(15)
        g.op[2]["sitios"] = (0, 0, 0, 0)
        g.dice()
        base, dados = g.j.dice, [0.5]                                  # que se muevan una sola vez: Gurka, a la 16
        g.j.dice = lambda n: dados.pop() if n == 5500 and dados else base(n)
        return g

    def recupera(g):
        g.m.cuadros(60)
        g.icono(ESTE)
        g.m.cuadros(150)
        g.dice()
        for a in ((ESTE,), (ENTRAR,), (SUR,), (USAR, ESPADA)):         # se ha ido a la 64
            g.icono(*a)
            g.m.cuadros(100)
        g.m.cuadros(100)

    def pruebas_llave(g):
        g.m.cuadros(60)
        g.dice(L5015=0.95)
        g.icono(USAR, LLAVE)
        g.m.cuadros(120)
        g.dice()
        g.icono(USAR, LLAVE)
        g.m.cuadros(120)
        g.icono(ENTRAR)
        g.m.cuadros(300)

    def guarda(g):
        g.m.cuadros(50)
        g.icono(CASSETTE, 2, 2)
        g.m.cuadros(150)

    def flecha(g):
        """La flecha por los catorce iconos."""
        from formatos import ICONOS
        g.m.cuadros(25)
        for c, f in ICONOS[:7] + ICONOS[:6:-1]:
            g.m.lleva_flecha(c + 1, f + 1)
            g.m.cuadros(12)
        g.m.cuadros(25)

    def consulta(g):
        g.m.cuadros(50)
        for r in (0.0, 0.07, 0.14, 0.21, 0.95):
            g.dice(L4400=r)
            g.icono(CONSULTAR)
            g.m.cuadros(125)

    def graudler(g):
        g.m.cuadros(50)
        g.dice(L700=0.05)
        g.icono(NORTE)
        g.m.cuadros(150)
    return {
        "presentacion": (cargando, presentacion),
        "partida_corta": entera("corta"),
        "partida_completa": entera("completa"),
        "flecha": (lambda: Jugada(5, 0), flecha),
        "wambel": (lambda: Jugada(5, 0), pasos((NORTE,))),
        "mirar_y_coger": (al(38), pasos((MIRAR, 0), (MIRAR, 1), (COGER,))),
        "consultar": (al(42), consulta),
        "situacion": (al(42), pasos((SITUACION,))),
        "cassette": (al(42), guarda),
        "terminar": (al(42), pasos((STOP, 2), (STOP, 1))),
        "balsa": (al(35, BALSA), pasos((USAR, BALSA), (NORTE,))),
        "graudler": (al(16), graudler),
        "matar_a_graudler": (al(9, COPA, ESPADA), pasos((USAR, ESPADA))),
        "dragora_pide_el_reloj": (al(14, reparto=0), pasos((ESTE,))),
        "dragora_da_la_llave": (al(14, RELOJ), pasos((ESTE,))),
        "gurka_roba_la_llave": (gurka, recupera),
        "principe_cobra": (al(5, COPA, reparto=5), pasos((ESTE,), final=250)),
        "dragon": (al(10, COPA, ESPADA), pasos((USAR, ESPADA))),
        "dragon_del_castillo": (al(64, COPA, ESPADA), pasos((SUR,), (USAR, ESPADA))),
        "hechicero": (al(26, SILEX), pasos((ESTE,), (USAR, SILEX))),
        "la_puerta_y_el_arca": ((lambda: Jugada(5, 0).va(con_todo)), pruebas_llave),
        "muerte_ahogado": (lambda: Jugada(5, 0), pasos((ESTE,), final=300)),
        "muerte_hundido": (al(40, BALSA), pasos((USAR, BALSA), final=300)),
        "muerte_pozo": (al(5), pasos((OESTE,), final=300)),
        "muerte_dragon": (al(17, reparto=0), pasos((NORTE,), final=300)),
        "muerte_principe": (al(5, reparto=0), pasos((ESTE,), final=300)),
        "muerte_hechicero": (al(26, reparto=5), pasos((ESTE,), final=300)),
    }


def montaje():
    """Las escenas, con las de los dos enanos, que necesitan sus propios sitios."""
    e = escenas()

    def enano(armado, vecina, **k):
        def monta():
            g = Jugada(5, 0, habla=True, **k)
            if armado:
                g.va(lleva(COPA, ESPADA))
            return g.sitio(vecina)
        return monta

    def rueda(*o, final=200, tecla=False):
        def f(g):
            g.m.cuadros(60)
            for a in o:
                g.icono(*a)
                g.m.cuadros(150)
            if tecla:
                g.j.tecla()
            g.m.cuadros(final)
        return f
    s, v = (1, 0, 0, 1), (0, 0, 0, 1)                                  # Servax en la 7; Sivilix en la 58
    e["servax"] = (enano(False, 0, sitios=s), rueda((SUR,)))
    e["sivilix"] = (enano(False, 60, sitios=v), rueda((NORTE,)))
    e["maldicion_servax"] = (enano(True, 0, sitios=s), rueda((SUR,), (USAR, ESPADA), tecla=True))
    e["maldicion_sivilix"] = (enano(True, 60, sitios=v), rueda((NORTE,), (USAR, ESPADA), tecla=True))
    return e


def main():
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/gif"
    os.makedirs(d, exist_ok=True)
    for n, (monta, que) in montaje().items():
        if sys.argv[2:] and n not in sys.argv[2:]:
            continue
        g = monta()
        a = g.rueda(lambda: que(g))
        f = os.path.join(d, n + ".gif")
        a.guarda(f)
        print("%-24s %5d imagenes %7.1f s %8d bytes" % (n, len(a), sum(a.durs) / 1000, os.path.getsize(f)), flush=True)


if __name__ == "__main__":
    main()
