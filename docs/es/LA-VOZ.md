# La voz

El juego lee en alto todo lo que escribe. No usa el chip de sonido: mueve a mano el altavoz con el que el MSX hace el clic de las teclas, que solo sabe estar arriba o abajo. Se enciende con el icono de la oreja, y al empezar está apagada.

Estos MP3 salen de ejecutar el juego y apuntar cada movimiento del altavoz (`tools/sonidos.py`). No están comparados con la grabación de un MSX.

## Para empezar

| | |
|---|---|
| Los créditos | <audio controls src="../audio/voz_051.mp3"></audio> |
| «Estas ante el Hechicero del Templo» | <audio controls src="../audio/voz_010.mp3"></audio> |
| Lo que dice Wambel | <audio controls src="../audio/voz_100.mp3"></audio> |

## Cómo habla

Tiene **23 sonidos**, uno por letra o casi, y los pone uno detrás de otro (0xCDD3). Conoce unas cuantas reglas del castellano:

- La H es muda, salvo detrás de una C.
- QU suena K.
- LL suena Y.
- La C suena Z delante de E y de I, y K en los demás casos.

No hace pausas: los espacios, los puntos y las cifras no suenan, y las palabras salen pegadas. Y con la CH se equivoca un poco: dice primero la K y luego la che, así que «hechicero» le sale *ekchicero*.

Cada sonido es una lista de tiempos: cuánto está el altavoz arriba y cuánto abajo, y cuántas veces se repite (0x0E73). Los 23 ocupan 2 KB. Mientras habla no puede hacer nada más.

| | | |
|---|---|---|
| **A** <audio controls preload="none" src="../audio/letra_A.mp3"></audio> | **B** <audio controls preload="none" src="../audio/letra_B.mp3"></audio> | **C, Z** <audio controls preload="none" src="../audio/letra_CZ.mp3"></audio> |
| **D** <audio controls preload="none" src="../audio/letra_D.mp3"></audio> | **E** <audio controls preload="none" src="../audio/letra_E.mp3"></audio> | **F** <audio controls preload="none" src="../audio/letra_F.mp3"></audio> |
| **G** <audio controls preload="none" src="../audio/letra_G.mp3"></audio> | **CH, X** <audio controls preload="none" src="../audio/letra_HX.mp3"></audio> | **I** <audio controls preload="none" src="../audio/letra_I.mp3"></audio> |
| **J** <audio controls preload="none" src="../audio/letra_J.mp3"></audio> | **K, Q** <audio controls preload="none" src="../audio/letra_KQ.mp3"></audio> | **L** <audio controls preload="none" src="../audio/letra_L.mp3"></audio> |
| **M** <audio controls preload="none" src="../audio/letra_M.mp3"></audio> | **N** <audio controls preload="none" src="../audio/letra_N.mp3"></audio> | **O** <audio controls preload="none" src="../audio/letra_O.mp3"></audio> |
| **P** <audio controls preload="none" src="../audio/letra_P.mp3"></audio> | **R** <audio controls preload="none" src="../audio/letra_R.mp3"></audio> | **S** <audio controls preload="none" src="../audio/letra_S.mp3"></audio> |
| **T** <audio controls preload="none" src="../audio/letra_T.mp3"></audio> | **U** <audio controls preload="none" src="../audio/letra_U.mp3"></audio> | **V** <audio controls preload="none" src="../audio/letra_V.mp3"></audio> |
| **W** <audio controls preload="none" src="../audio/letra_W.mp3"></audio> | **Y** <audio controls preload="none" src="../audio/letra_Y.mp3"></audio> |  |

*Cada sonido, tres veces. La C y la Z comparten uno, la K y la Q otro, y la H es la che.*

## Todo lo que dice

Las 94 frases que pueden salir en el juego, dichas por él.

| | |
|---|---|
| Estas en una caverna,en los subterraneos del laberinto. | <audio controls preload="none" src="../audio/voz_000.mp3"></audio> |
| Estas en un corredor del laberinto. | <audio controls preload="none" src="../audio/voz_001.mp3"></audio> |
| Enhorabuena, has hallado el Arca de la Cobra. | <audio controls preload="none" src="../audio/voz_002.mp3"></audio> |
| El Principe Cobra te impide el paso. | <audio controls preload="none" src="../audio/voz_003.mp3"></audio> |
| Ves al Principe Cobra muerto. | <audio controls preload="none" src="../audio/voz_004.mp3"></audio> |
| Has caido en el pozo de lodo. | <audio controls preload="none" src="../audio/voz_005.mp3"></audio> |
| Un dragon custodia la entrada del Templo Cobra. | <audio controls preload="none" src="../audio/voz_006.mp3"></audio> |
| Hay un dragon muerto,a los pies de la pu-erta del Templo Cobra. | <audio controls preload="none" src="../audio/voz_007.mp3"></audio> |
| Te encuentras en la entrada del Castillo de Glouster. | <audio controls preload="none" src="../audio/voz_008.mp3"></audio> |
| Te hallas ante el Templo Magico. | <audio controls preload="none" src="../audio/voz_009.mp3"></audio> |
| Estas ante el Hechicero del Templo. | <audio controls preload="none" src="../audio/voz_010.mp3"></audio> |
| Ves al Hechicero muerto en el suelo. | <audio controls preload="none" src="../audio/voz_011.mp3"></audio> |
| Ves el mar ligeramente embravecido. | <audio controls preload="none" src="../audio/voz_012.mp3"></audio> |
| Ves el mar embravecido.Se acerca un temporal. | <audio controls preload="none" src="../audio/voz_013.mp3"></audio> |
| El temporal ha aumentado,te hundes. | <audio controls preload="none" src="../audio/voz_014.mp3"></audio> |
| Amanece.Te encuentras en una cordillera. | <audio controls preload="none" src="../audio/voz_015.mp3"></audio> |
| Es de dia,te hallas en la cordillera. | <audio controls preload="none" src="../audio/voz_016.mp3"></audio> |
| Ha anochecido.Estas en la cordillera. | <audio controls preload="none" src="../audio/voz_017.mp3"></audio> |
| Estas en la orilla del mar. | <audio controls preload="none" src="../audio/voz_018.mp3"></audio> |
| Estas en el desierto de Niobia. | <audio controls preload="none" src="../audio/voz_019.mp3"></audio> |
| SITUACION:Hyrga-Cordillera del Himalaya-Al suroeste del Templo Cobra. | <audio controls preload="none" src="../audio/voz_020.mp3"></audio> |
| SITUACION:Ciudad amurallada de Greystone.-Al sur del Templo Cobra. | <audio controls preload="none" src="../audio/voz_021.mp3"></audio> |
| SITUACION:Vendha-Desierto de Niobia-Al sureste del Templo Cobra. | <audio controls preload="none" src="../audio/voz_022.mp3"></audio> |
| Te hallas en el interior del Templo Magi-co. | <audio controls preload="none" src="../audio/voz_023.mp3"></audio> |
| Estas en el Castillo de Glouster. | <audio controls preload="none" src="../audio/voz_024.mp3"></audio> |
| El dragon del Castillo de Glouster no te permite avanzar. | <audio controls preload="none" src="../audio/voz_025.mp3"></audio> |
| El dragon del Castillo de Glouster yace  muerto en el suelo. | <audio controls preload="none" src="../audio/voz_026.mp3"></audio> |
| El Hechicero conjura contra ti,te has de-sintegrado. | <audio controls preload="none" src="../audio/voz_027.mp3"></audio> |
| Destruir al Hechicero lo conseguiras con el tiempo. | <audio controls preload="none" src="../audio/voz_029.mp3"></audio> |
| El Principe Cobra es abstemio. | <audio controls preload="none" src="../audio/voz_030.mp3"></audio> |
| En el Castillo de Glouster:Nunca Se Esclarece Nada Oscuro. | <audio controls preload="none" src="../audio/voz_031.mp3"></audio> |
| Solo una puerta responde a la clave. | <audio controls preload="none" src="../audio/voz_032.mp3"></audio> |
| Tu fuerza mistica esta muy debilitada. | <audio controls preload="none" src="../audio/voz_033.mp3"></audio> |
| Pulse una tecla para continuar | <audio controls preload="none" src="../audio/voz_034.mp3"></audio> |
| ERROR DE CARGA... | <audio controls preload="none" src="../audio/voz_035.mp3"></audio> |
| O.K. | <audio controls preload="none" src="../audio/voz_037.mp3"></audio> |
| Eso no lo puedes hacer. | <audio controls preload="none" src="../audio/voz_038.mp3"></audio> |
| Ves | <audio controls preload="none" src="../audio/voz_039.mp3"></audio> |
| la copa de oro | <audio controls preload="none" src="../audio/voz_040.mp3"></audio> |
| el reloj de arena | <audio controls preload="none" src="../audio/voz_041.mp3"></audio> |
| el silex | <audio controls preload="none" src="../audio/voz_042.mp3"></audio> |
| la espada | <audio controls preload="none" src="../audio/voz_044.mp3"></audio> |
| la balsa | <audio controls preload="none" src="../audio/voz_045.mp3"></audio> |
| La llave se ha atascado. | <audio controls preload="none" src="../audio/voz_047.mp3"></audio> |
| El dragon te lo impide. | <audio controls preload="none" src="../audio/voz_048.mp3"></audio> |
| La aventura ha llegado a su fin.Has realizado un | <audio controls preload="none" src="../audio/voz_049.mp3"></audio> |
| No veo a nadie. | <audio controls preload="none" src="../audio/voz_050.mp3"></audio> |
| COBRA'S ARC - © Luis Mezquita GRANADA 1986Adaptacion:Marcos Jouron  Graficos:Snatcho             DINAMIC Software | <audio controls preload="none" src="../audio/voz_051.mp3"></audio> |
| Has caido al mar las fuertes corrientes te arrastran lejos de la orilla.Estas ahogandote. | <audio controls preload="none" src="../audio/voz_052.mp3"></audio> |
| El dragon cae sobre ti,desgarrandote la cabeza.Mueres instantaneamente. | <audio controls preload="none" src="../audio/voz_053.mp3"></audio> |
| El Principe Cobra te aprisiona y te arroja al pozo de lodo. | <audio controls preload="none" src="../audio/voz_054.mp3"></audio> |
| El Principe Cobra te arrebata la copa y se la bebe,cayendo fulminado. | <audio controls preload="none" src="../audio/voz_055.mp3"></audio> |
| SALIDAS: | <audio controls preload="none" src="../audio/voz_056.mp3"></audio> |
| Norte, | <audio controls preload="none" src="../audio/voz_057.mp3"></audio> |
| sur, | <audio controls preload="none" src="../audio/voz_058.mp3"></audio> |
| oeste, | <audio controls preload="none" src="../audio/voz_059.mp3"></audio> |
| este, | <audio controls preload="none" src="../audio/voz_060.mp3"></audio> |
| Ninguna | <audio controls preload="none" src="../audio/voz_061.mp3"></audio> |
| No veo nada en especial. | <audio controls preload="none" src="../audio/voz_062.mp3"></audio> |
| El Templo Cobra esta en direccion | <audio controls preload="none" src="../audio/voz_063.mp3"></audio> |
| La puerta esta cerrada. | <audio controls preload="none" src="../audio/voz_064.mp3"></audio> |
| No puedes avanzar en esa direccion. | <audio controls preload="none" src="../audio/voz_065.mp3"></audio> |
| Ves algo en el suelo. | <audio controls preload="none" src="../audio/voz_068.mp3"></audio> |
| Teclado o Joystick Kempston (T J)? | <audio controls preload="none" src="../audio/voz_069.mp3"></audio> |
| nor | <audio controls preload="none" src="../audio/voz_071.mp3"></audio> |
| te | <audio controls preload="none" src="../audio/voz_072.mp3"></audio> |
| Has cogido | <audio controls preload="none" src="../audio/voz_076.mp3"></audio> |
| Elimina al Principe Cobra con la copa,no resistira. | <audio controls preload="none" src="../audio/voz_078.mp3"></audio> |
| Con el silex venceras al Hechicero. | <audio controls preload="none" src="../audio/voz_079.mp3"></audio> |
| Una sorpresa te espera al oeste. | <audio controls preload="none" src="../audio/voz_080.mp3"></audio> |
| No vayas al norte o moriras. | <audio controls preload="none" src="../audio/voz_081.mp3"></audio> |
| El Principe Cobra es invencible,solo el silex lo matara. | <audio controls preload="none" src="../audio/voz_082.mp3"></audio> |
| Busca el reloj de arena. | <audio controls preload="none" src="../audio/voz_083.mp3"></audio> |
| El reloj de arena me ha servido para con-seguir la llave.Ahora cogela. | <audio controls preload="none" src="../audio/voz_084.mp3"></audio> |
| Gurka te ha quitado la llave y ha huido. | <audio controls preload="none" src="../audio/voz_085.mp3"></audio> |
| Has recuperado la llave. | <audio controls preload="none" src="../audio/voz_086.mp3"></audio> |
| Aqui esta | <audio controls preload="none" src="../audio/voz_087.mp3"></audio> |
| Servax,el enano verde | <audio controls preload="none" src="../audio/voz_088.mp3"></audio> |
| Sivilix,el enano purpura | <audio controls preload="none" src="../audio/voz_089.mp3"></audio> |
| Wambel,señor de las lluvias | <audio controls preload="none" src="../audio/voz_090.mp3"></audio> |
| Graudler,el filosofo | <audio controls preload="none" src="../audio/voz_091.mp3"></audio> |
| Dragora,la hechicera | <audio controls preload="none" src="../audio/voz_092.mp3"></audio> |
| Gurka,el barbaro | <audio controls preload="none" src="../audio/voz_093.mp3"></audio> |
| Servax dice: | <audio controls preload="none" src="../audio/voz_094.mp3"></audio> |
| Sivilix dice: | <audio controls preload="none" src="../audio/voz_095.mp3"></audio> |
| Wambel dice: | <audio controls preload="none" src="../audio/voz_096.mp3"></audio> |
| Graudler dice: | <audio controls preload="none" src="../audio/voz_097.mp3"></audio> |
| Dragora dice: | <audio controls preload="none" src="../audio/voz_098.mp3"></audio> |
| El poder del Principe Cobra es inmenso,tu fuerza mistica te ayudara a encontrar la forma de vencerle. | <audio controls preload="none" src="../audio/voz_100.mp3"></audio> |
| Has matado a | <audio controls preload="none" src="../audio/voz_101.mp3"></audio> |
| La maldicion del enano | <audio controls preload="none" src="../audio/voz_102.mp3"></audio> |
| verde | <audio controls preload="none" src="../audio/voz_103.mp3"></audio> |
| purpura | <audio controls preload="none" src="../audio/voz_104.mp3"></audio> |
| cae sobre ti. | <audio controls preload="none" src="../audio/voz_105.mp3"></audio> |
