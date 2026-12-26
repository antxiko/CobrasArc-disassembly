#!/usr/bin/env python3
"""Lo que las partidas de tools/coteja.py y tools/escenas.py, y unas cuantas pruebas de aqui, ejecutan y leen de la cinta: que sentencias del BASIC, que
instrucciones y que bytes de los textos y dibujos no salen nunca. Lo que quede se mira en el listado: esto no prueba por si solo que algo sobre.

    cubierto.py       escribe medidas/cubierto.txt
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import aventura as A  # noqa: E402
import coteja as C  # noqa: E402
import escenas as E  # noqa: E402


def cassette():
    """Guarda en cinta, sigue jugando, vuelve a cargar; luego, cinta vacia y una partida imposible."""
    g = E.Jugada(5, 0).sitio(38)
    g.icono(A.COGER)
    g.icono(A.CASSETTE, 2, 2)
    g.icono(A.ESTE)
    grab = [bytes(b) for b in g.m.grabado]
    g.m.pon_cinta(grab)
    g.icono(A.CASSETTE, 1, 2)
    assert g.q.P == 38 and g.q.lleva == [A.BALSA]
    g.m.pon_cinta([])                                                  # sin cinta: error de lectura
    cinta, g.q.cinta = g.q.cinta, None
    g.icono(A.CASSETTE, 1, 2)
    assert g.q.textos()[0] == 35
    for k, v in ((0, 2), (2, 22), (3, 2), (7, 7), (0x13, 2), (0x1E, 68), (0x1F, 2)):
        mala = bytearray(cinta)
        mala[k] = v
        g.q.cinta = bytes(mala)
        b = bytearray(grab[1])
        b[6:6 + len(mala)] = mala
        g.m.pon_cinta([grab[0], bytes(b)])
        g.icono(A.CASSETTE, 1, 2)
        assert g.q.textos()[0] == 35, (k, v)
    g.q.cinta = cinta
    g.icono(A.CASSETTE, 0, 0)
    g.icono(A.CASSETTE, 0, 2)
    return g


def con_joystick():
    g = E.Jugada(5, 0, mando="J")
    for a in C.solucion("corta")[2]:
        g.icono(*a)
    assert g.q.P == 3
    return g


def con_voz():
    g = E.Jugada(5, 0)
    g.icono(A.VOZ)
    assert ("voz", 37) in g.q.sucesos
    g.icono(A.NORTE)
    g.icono(A.VOZ)
    return g


def dice_todo(m):
    """Los 107 textos por 0xCCDB con la voz puesta, y los 84 escenas por 0xD366: (textos distintos, escenas distintas) de lo que dibuja tools/formatos.py."""
    import formatos as F
    from sonidos import llama_y_queda
    mal = [0, 0]
    m.mem[0xCB07] = 1
    q = F.Pantalla()
    q.pat[:6144], q.col[:] = bytes(m.vram[0:6144]), bytes(m.vram[0x2000:0x3800])
    q.x, q.y = m.mem[0xD0B1], m.mem[0xD0B2]
    for n in range(107):
        llama_y_queda(m, 0xCCDB, c=n)
        q.texto(F.TEXTOS[n])
        mal[0] += bytes(m.vram[0:6144]) != bytes(q.pat[:6144])
    m.mem[0xCB07] = 0
    for n in range(84):
        m.pw(0xF7F8, n)
        llama_y_queda(m, 0xD366)
        q.escena(n)
        mal[1] += bytes(m.vram[0:6144]) != bytes(q.pat[:6144]) or bytes(m.vram[0x2000:0x3800]) != bytes(q.col)
    return mal


def paseo():
    """Las 68 localidades, pisadas una a una desde el comienzo que queda mas cerca."""
    import explora
    cual = {0: [], 1: [], 2: []}
    for n in range(68):
        cs = []
        for s in range(3):
            p = explora.partida(5, s)
            c = [] if p.P == n else explora.corta(p, lambda p: p.P == n)[0]
            if c is not None:
                cs.append((len(c), s, c))
        _, s, c = min(cs)
        cual[s].append((n, c))
    for s, cs in cual.items():
        g = E.Jugada(5, s)
        ini = g.j.guarda()
        for n, c in cs:
            g.j.recupera(ini)
            for a in c:
                g.icono(*a)
            assert g.q.P == n, n
        yield g


def muertes():
    """La segunda orden delante del Hechicero, y vuelta al titulo con una partida nueva."""
    g = E.Jugada(5, 0).va(E.lleva(A.SILEX)).sitio(27)
    g.icono(A.SITUACION)
    assert g.icono(A.SITUACION) == "tecla" and g.q.textos()[0] == 27
    g.j.dice = lambda n: 0.5
    assert g.j.tecla() == "titulo"
    return g


def otros():
    """La espada contra Gurka sin que haya robado nada, contra Dragora y donde no hay nadie; la llave dos veces; salir de los dos interiores; Graudler de las
    tres maneras; coger dos veces."""
    g = E.Jugada(5, 0, sitios=(0, 0, 0, 0)).va(E.lleva(A.COPA, A.ESPADA)).sitio(25)
    g.icono(A.USAR, A.ESPADA)
    g.icono(A.USAR, A.COPA)
    g.icono(A.USAR, A.BALSA)
    g.sitio(16)
    g.icono(A.USAR, A.ESPADA)
    g.icono(A.USAR, A.ESPADA)
    yield g
    h = E.Jugada(5, 0, sitios=(0, 0, 0, 2)).sitio(17)
    h.icono(A.ENTRAR)
    h.icono(A.SALIR)
    for x in (0.05, 0.15, 0.25):
        h.dice(L700=x)
        h.sitio(9)
        h.icono(A.STOP, 2)
    yield h
    k = E.Jugada(5, 0, sitios=(0, 0, 1, 1)).va(E.lleva(A.COPA, A.ESPADA)).sitio(25)
    k.icono(A.USAR, A.ESPADA)
    yield k
    r = E.Jugada(5, 0).va(E.con_todo)
    for _ in range(3):
        r.icono(A.USAR, A.LLAVE)
    yield r
    d = E.Jugada(5, 0).va(E.lleva(A.COPA, A.ESPADA)).sitio(66)
    d.icono(A.USAR, A.ESPADA)
    d.icono(A.USAR, A.ESPADA)
    yield d
    # la puerta abierta con el Principe Cobra vivo
    t = E.Jugada(9, 0).va(lambda p: p.P == 10 and {A.ESPADA, A.LLAVE} <= set(p.lleva) and p.v["CB%"] == 1)
    t.icono(A.USAR, A.ESPADA)
    t.icono(A.ENTRAR)
    t.icono(A.USAR, A.LLAVE)
    t.icono(A.ENTRAR)
    assert t.q.textos() == [38] and t.q.P == 10
    yield t


def ctrl_stop():
    """CTRL+STOP mientras contesta: linea 9999, y otra vez el titulo."""
    g = E.Jugada(5, 0)
    m = g.m
    m.lleva_flecha(16, 17)
    m.dispara()
    m.pulsa("ctrl", "stop")
    m.cuadros(12)
    m.suelta()
    assert m.hasta_linea(20, tope=2000) == 20
    return g

def main():
    m = json_ = None
    visto, leido, pasadas = bytearray(65536), bytearray(65536), set()

    def suma(j):
        pasadas.update(j.q.pasadas)
        for a in range(65536):
            visto[a] |= j.m.visto[a]
            leido[a] |= j.m.leido[a]
    for c in ("corta", "completa"):
        r, s, ic = C.solucion(c)
        j = C.pareja(r, s)
        C.recorre(j, ic, True)
        assert not j.fallos
        suma(j)
    for n, (monta, que) in E.montaje().items():
        g = monta()
        g.m.cada_cuadro = lambda m: None
        que(g)
        g.m.cada_cuadro = None
        if n != "presentacion":                                        # esa vuelve a cargar la cinta, y la carga lo lee todo
            suma(g.j)
    for f in (cassette, con_joystick, con_voz, muertes, otros, paseo, ctrl_stop):
        r = f()
        for g in [r] if isinstance(r, E.Jugada) else r:
            suma(g.j)
    from sonidos import en_un_icono
    m = en_un_icono()
    print("textos y escenas distintos:", dice_todo(m))
    for a in range(65536):
        visto[a] |= m.visto[a]
        leido[a] |= m.leido[a] if a < 0x5000 and not 0x1700 < a < 0x174E else 0
    o = ["Sentencias del BASIC que no se han ejecutado (linea, y cual de ella):"]
    for n in A.ORDEN:
        s = A.parte(A.LINEAS[n])
        falta = [x for i, x in enumerate(s) if (n, i) not in pasadas and not x.startswith("NEXT")]
        if falta and not 20 <= n <= 70 and n not in (1, 97):
            o.append("  %d  %s" % (n, " : ".join(falta)))
    with open(os.path.join(RAIZ, "work", "codigo.trace.json")) as f:
        json_ = json.load(f)
    import re
    dirs = []
    with open(os.path.join(RAIZ, "src", "codigo.asm"), encoding="utf-8") as f:
        for ln in f:
            m = re.match(r"^\t(?!defb|defw|org)([^;]*);([0-9a-f]{4})", ln)
            if m:
                dirs.append((int(m.group(2), 16), " ".join(m.group(1).split())))
    o.append("Instrucciones de src/codigo.asm que no se han ejecutado (de %d):" % len(dirs))
    o += ["  %04X  %s" % x for x in dirs if not visto[x[0]]]
    o.append("Bytes de src/datos.asm que nadie ha leido:")
    a = 0x9B
    while a < 0x5000:
        if leido[a]:
            a += 1
            continue
        b = a
        while b < 0x5000 and not leido[b]:
            b += 1
        o.append("  %04X-%04X  (%d)" % (a, b - 1, b - a))
        a = b
    o.append("Bytes de datos de src/codigo.asm que nadie ha leido:")
    k = [x for x in list(range(0xCFDF, 0xD0B4)) if not leido[x]]
    o.append("  " + " ".join("%04X" % x for x in k))
    import formatos as F
    o.append("Textos que no ha escrito ninguna partida:")
    o += ["  %d  %s" % (n, ascii(F.TEXTOS[n].decode("latin-1"))) for n in range(107) if n not in A.DICHOS]
    t = "\n".join(o) + "\n"
    print(t)
    with open(os.path.join(RAIZ, "medidas", "cubierto.txt"), "w", encoding="utf-8", newline="\n") as f:
        f.write(t)


if __name__ == "__main__":
    main()
