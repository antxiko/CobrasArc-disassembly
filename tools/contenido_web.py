#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = "Cobra's Arc"
EDITOR = 'Dinamic'
ANIO = 1986
REPOSITORIO = 'https://github.com/antxiko/CobrasArc-disassembly'
SHA1 = 'db0bd815f12a93bdd5e760d325b5e22e3d1930c2'
TAM = 30935
CODIGO = 3380
DATOS = 27555
RUTINAS = 240
INSTRUCCIONES = 1990
COMENTARIOS = 1075


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': "<em>Cobra's Arc</em> es un juego de Dinamic Software de 1986 para MSX. Todos los derechos sobre el juego siguen siendo "
       'de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': "<em>Cobra's Arc</em> is a 1986 Dinamic Software game for the MSX. All rights in the game remain with their holders. This "
       'is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': "Cobra's Arc - desensamblado comentado",
        'claim': 'Una aventura de 1986 que se maneja con iconos y <b>lee en voz alta sus propios textos</b>, sin m&aacute;s que '
                 'el altavoz de las teclas. Aqu&iacute; est&aacute;n el mapa, las 68 localidades, las 94 frases que dice y la '
                 'soluci&oacute;n, jugada. Y sus secretos: <b>un fil&oacute;sofo que miente siempre</b>, una frase que esconde '
                 'un camino y <b>un 100 % imposible por dos erratas</b>.',
        'ficha': ['Dinamic Software - <b>(c) 1986</b>',
                  'de <b>Luis Mezquita</b>, gr&aacute;ficos de <b>Snatcho</b>',
                  'adaptaci&oacute;n de <b>Marcos Jour&oacute;n</b>',
                  'cinta de <b>39.442 bytes</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>db0bd815...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen y cada voz sale de <b>los datos de la '
                 'cinta</b> o de <b>ejecutarla</b> en un emulador nuestro, y las partidas est&aacute;n jugadas con las teclas.'},
 'en': {'titulo': "Cobra's Arc - commented disassembly",
        'claim': 'A 1986 adventure played with icons that <b>reads its own texts aloud</b>, with nothing but the key-click '
                 'speaker. Here are the map, the 68 places, the 94 sentences it speaks and the solution, played. And its '
                 'secrets: <b>a philosopher who always lies</b>, a sentence that hides a path and <b>a 100% made impossible by '
                 'two misprints</b>.',
        'ficha': ['Dinamic Software - <b>(c) 1986</b>',
                  'by <b>Luis Mezquita</b>, graphics by <b>Snatcho</b>',
                  'conversion by <b>Marcos Jour&oacute;n</b>',
                  '<b>39,442-byte</b> tape',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>db0bd815...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture and every voice comes from <b>the '
                 "tape's own data</b> or from <b>running it</b> on an emulator of ours, and the games are played with the keys."}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the icons, the objects, the characters and the ways to lose',
   'los iconos, los objetos, los personajes y las maneras de perder'),
  ('THE-VOICE.html',
   'LA-VOZ.html',
   'The voice',
   'La voz',
   'how it talks, and its 94 sentences',
   'c&oacute;mo habla, y sus 94 frases'),
  ('THE-WORLD.html', 'EL-MUNDO.html', 'The world', 'El mundo', 'the map and the 68 places', 'el mapa y las 68 localidades'),
  ('THE-SOLUTION.html',
   'LA-SOLUCION.html',
   'The solution',
   'La soluci&oacute;n',
   'the shortest game and the one that scores most',
   'la partida m&aacute;s corta y la que m&aacute;s puntos da'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the 52 drawings that make 84 scenes',
   'los 52 dibujos con los que se hacen 84 escenas'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'the title music and the fall into the pit',
   'la m&uacute;sica del t&iacute;tulo y la ca&iacute;da al pozo'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'all 107, translated, and who signs it',
   'los 107, traducidos, y qui&eacute;n lo firma')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the philosopher who lies, the sentence that is a path and the impossible 100%',
   'el fil&oacute;sofo que miente, la frase que es un camino y el 100 % imposible')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the tape, the BASIC and the machine code, and a world in 68 bytes',
   'la cinta, el BASIC y el c&oacute;digo m&aacute;quina, y un mundo en 68 bytes')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_de_carga.png'
