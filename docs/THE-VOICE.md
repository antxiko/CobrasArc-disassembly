# The voice

The game reads aloud everything it writes, in Spanish. It does not use the sound chip: it moves by hand the speaker the MSX uses for the key click, which can only be up or down. It is turned on with the ear icon, and starts switched off.

These MP3s come from running the game and noting every movement of the speaker (`tools/sonidos.py`). They have not been compared with a recording of an MSX.

## To begin with

| | |
|---|---|
| The credits | <audio controls src="audio/voz_051.mp3"></audio> |
| "You are facing the Sorcerer of the Temple" | <audio controls src="audio/voz_010.mp3"></audio> |
| What Wambel says | <audio controls src="audio/voz_100.mp3"></audio> |

## How it talks

It has **23 sounds**, one per letter or nearly, and puts them one after another (0xCDD3). It knows a few rules of Spanish:

- H is silent, except after a C.
- QU sounds K.
- LL sounds Y.
- C sounds like the Spanish Z (as in "thin") before E and I, and K otherwise.

It makes no pauses: spaces, full stops and figures are silent, and the words come out stuck together. And it gets CH slightly wrong: it says the K first and then the "ch", so "hechicero" comes out *ekchicero*.

Each sound is a list of times: how long the speaker is up and how long down, and how many times it repeats (0x0E73). All 23 take 2 KB. While it talks it can do nothing else.

| | | |
|---|---|---|
| **A** <audio controls preload="none" src="audio/letra_A.mp3"></audio> | **B** <audio controls preload="none" src="audio/letra_B.mp3"></audio> | **C, Z** <audio controls preload="none" src="audio/letra_CZ.mp3"></audio> |
| **D** <audio controls preload="none" src="audio/letra_D.mp3"></audio> | **E** <audio controls preload="none" src="audio/letra_E.mp3"></audio> | **F** <audio controls preload="none" src="audio/letra_F.mp3"></audio> |
| **G** <audio controls preload="none" src="audio/letra_G.mp3"></audio> | **CH, X** <audio controls preload="none" src="audio/letra_HX.mp3"></audio> | **I** <audio controls preload="none" src="audio/letra_I.mp3"></audio> |
| **J** <audio controls preload="none" src="audio/letra_J.mp3"></audio> | **K, Q** <audio controls preload="none" src="audio/letra_KQ.mp3"></audio> | **L** <audio controls preload="none" src="audio/letra_L.mp3"></audio> |
| **M** <audio controls preload="none" src="audio/letra_M.mp3"></audio> | **N** <audio controls preload="none" src="audio/letra_N.mp3"></audio> | **O** <audio controls preload="none" src="audio/letra_O.mp3"></audio> |
| **P** <audio controls preload="none" src="audio/letra_P.mp3"></audio> | **R** <audio controls preload="none" src="audio/letra_R.mp3"></audio> | **S** <audio controls preload="none" src="audio/letra_S.mp3"></audio> |
| **T** <audio controls preload="none" src="audio/letra_T.mp3"></audio> | **U** <audio controls preload="none" src="audio/letra_U.mp3"></audio> | **V** <audio controls preload="none" src="audio/letra_V.mp3"></audio> |
| **W** <audio controls preload="none" src="audio/letra_W.mp3"></audio> | **Y** <audio controls preload="none" src="audio/letra_Y.mp3"></audio> |  |

*Each sound, three times. C and Z share one, K and Q another, and H is the "ch".*

## Everything it says

The 94 sentences that can come up in the game, spoken by it.

| | |
|---|---|
| Estas en una caverna,en los subterraneos del laberinto.<br>*You are in a cavern, in the vaults beneath the labyrinth.* | <audio controls preload="none" src="audio/voz_000.mp3"></audio> |
| Estas en un corredor del laberinto.<br>*You are in a corridor of the labyrinth.* | <audio controls preload="none" src="audio/voz_001.mp3"></audio> |
| Enhorabuena, has hallado el Arca de la Cobra.<br>*Congratulations, you have found the Ark of the Cobra.* | <audio controls preload="none" src="audio/voz_002.mp3"></audio> |
| El Principe Cobra te impide el paso.<br>*Prince Cobra blocks your way.* | <audio controls preload="none" src="audio/voz_003.mp3"></audio> |
| Ves al Principe Cobra muerto.<br>*You see Prince Cobra, dead.* | <audio controls preload="none" src="audio/voz_004.mp3"></audio> |
| Has caido en el pozo de lodo.<br>*You have fallen into the mud pit.* | <audio controls preload="none" src="audio/voz_005.mp3"></audio> |
| Un dragon custodia la entrada del Templo Cobra.<br>*A dragon guards the entrance to the Cobra Temple.* | <audio controls preload="none" src="audio/voz_006.mp3"></audio> |
| Hay un dragon muerto,a los pies de la pu-erta del Templo Cobra.<br>*There is a dead dragon at the foot of the Cobra Temple door.* | <audio controls preload="none" src="audio/voz_007.mp3"></audio> |
| Te encuentras en la entrada del Castillo de Glouster.<br>*You are at the entrance to Glouster Castle.* | <audio controls preload="none" src="audio/voz_008.mp3"></audio> |
| Te hallas ante el Templo Magico.<br>*You are standing before the Magic Temple.* | <audio controls preload="none" src="audio/voz_009.mp3"></audio> |
| Estas ante el Hechicero del Templo.<br>*You are facing the Sorcerer of the Temple.* | <audio controls preload="none" src="audio/voz_010.mp3"></audio> |
| Ves al Hechicero muerto en el suelo.<br>*You see the Sorcerer, dead on the ground.* | <audio controls preload="none" src="audio/voz_011.mp3"></audio> |
| Ves el mar ligeramente embravecido.<br>*You see the sea, slightly rough.* | <audio controls preload="none" src="audio/voz_012.mp3"></audio> |
| Ves el mar embravecido.Se acerca un temporal.<br>*You see the sea, rough. A storm is coming.* | <audio controls preload="none" src="audio/voz_013.mp3"></audio> |
| El temporal ha aumentado,te hundes.<br>*The storm has grown worse, you are sinking.* | <audio controls preload="none" src="audio/voz_014.mp3"></audio> |
| Amanece.Te encuentras en una cordillera.<br>*Day breaks. You are in a mountain range.* | <audio controls preload="none" src="audio/voz_015.mp3"></audio> |
| Es de dia,te hallas en la cordillera.<br>*It is daytime, you are in the mountain range.* | <audio controls preload="none" src="audio/voz_016.mp3"></audio> |
| Ha anochecido.Estas en la cordillera.<br>*Night has fallen. You are in the mountain range.* | <audio controls preload="none" src="audio/voz_017.mp3"></audio> |
| Estas en la orilla del mar.<br>*You are on the seashore.* | <audio controls preload="none" src="audio/voz_018.mp3"></audio> |
| Estas en el desierto de Niobia.<br>*You are in the Niobia desert.* | <audio controls preload="none" src="audio/voz_019.mp3"></audio> |
| SITUACION:Hyrga-Cordillera del Himalaya-Al suroeste del Templo Cobra.<br>*LOCATION: Hyrga - Himalayan range - south-west of the Cobra Temple.* | <audio controls preload="none" src="audio/voz_020.mp3"></audio> |
| SITUACION:Ciudad amurallada de Greystone.-Al sur del Templo Cobra.<br>*LOCATION: Walled city of Greystone - south of the Cobra Temple.* | <audio controls preload="none" src="audio/voz_021.mp3"></audio> |
| SITUACION:Vendha-Desierto de Niobia-Al sureste del Templo Cobra.<br>*LOCATION: Vendha - Niobia desert - south-east of the Cobra Temple.* | <audio controls preload="none" src="audio/voz_022.mp3"></audio> |
| Te hallas en el interior del Templo Magi-co.<br>*You are inside the Magic Temple.* | <audio controls preload="none" src="audio/voz_023.mp3"></audio> |
| Estas en el Castillo de Glouster.<br>*You are in Glouster Castle.* | <audio controls preload="none" src="audio/voz_024.mp3"></audio> |
| El dragon del Castillo de Glouster no te permite avanzar.<br>*The dragon of Glouster Castle will not let you go on.* | <audio controls preload="none" src="audio/voz_025.mp3"></audio> |
| El dragon del Castillo de Glouster yace  muerto en el suelo.<br>*The dragon of Glouster Castle lies dead on the ground.* | <audio controls preload="none" src="audio/voz_026.mp3"></audio> |
| El Hechicero conjura contra ti,te has de-sintegrado.<br>*The Sorcerer casts a spell on you, you have disintegrated.* | <audio controls preload="none" src="audio/voz_027.mp3"></audio> |
| Destruir al Hechicero lo conseguiras con el tiempo.<br>*You will manage to destroy the Sorcerer in time.* | <audio controls preload="none" src="audio/voz_029.mp3"></audio> |
| El Principe Cobra es abstemio.<br>*Prince Cobra is a teetotaller.* | <audio controls preload="none" src="audio/voz_030.mp3"></audio> |
| En el Castillo de Glouster:Nunca Se Esclarece Nada Oscuro.<br>*In Glouster Castle: Nothing Dark Is Ever Made Clear. (The Spanish initials N, S, E, N, O are compass points: O is west.)* | <audio controls preload="none" src="audio/voz_031.mp3"></audio> |
| Solo una puerta responde a la clave.<br>*Only one door answers to the key.* | <audio controls preload="none" src="audio/voz_032.mp3"></audio> |
| Tu fuerza mistica esta muy debilitada.<br>*Your mystic force is very weak.* | <audio controls preload="none" src="audio/voz_033.mp3"></audio> |
| Pulse una tecla para continuar<br>*Press a key to continue* | <audio controls preload="none" src="audio/voz_034.mp3"></audio> |
| ERROR DE CARGA...<br>*LOADING ERROR...* | <audio controls preload="none" src="audio/voz_035.mp3"></audio> |
| O.K.<br>*O.K.* | <audio controls preload="none" src="audio/voz_037.mp3"></audio> |
| Eso no lo puedes hacer.<br>*You can't do that.* | <audio controls preload="none" src="audio/voz_038.mp3"></audio> |
| Ves<br>*You see* | <audio controls preload="none" src="audio/voz_039.mp3"></audio> |
| la copa de oro<br>*the golden cup* | <audio controls preload="none" src="audio/voz_040.mp3"></audio> |
| el reloj de arena<br>*the hourglass* | <audio controls preload="none" src="audio/voz_041.mp3"></audio> |
| el silex<br>*the flint* | <audio controls preload="none" src="audio/voz_042.mp3"></audio> |
| la espada<br>*the sword* | <audio controls preload="none" src="audio/voz_044.mp3"></audio> |
| la balsa<br>*the raft* | <audio controls preload="none" src="audio/voz_045.mp3"></audio> |
| La llave se ha atascado.<br>*The key has got stuck.* | <audio controls preload="none" src="audio/voz_047.mp3"></audio> |
| El dragon te lo impide.<br>*The dragon stops you.* | <audio controls preload="none" src="audio/voz_048.mp3"></audio> |
| La aventura ha llegado a su fin.Has realizado un<br>*The adventure has come to its end. You have completed* | <audio controls preload="none" src="audio/voz_049.mp3"></audio> |
| No veo a nadie.<br>*I don't see anybody.* | <audio controls preload="none" src="audio/voz_050.mp3"></audio> |
| COBRA'S ARC - © Luis Mezquita GRANADA 1986Adaptacion:Marcos Jouron  Graficos:Snatcho             DINAMIC Software<br>*COBRA'S ARC - (c) Luis Mezquita GRANADA 1986. Conversion: Marcos Jouron. Graphics: Snatcho. DINAMIC Software* | <audio controls preload="none" src="audio/voz_051.mp3"></audio> |
| Has caido al mar las fuertes corrientes te arrastran lejos de la orilla.Estas ahogandote.<br>*You have fallen into the sea; the strong currents drag you far from the shore. You are drowning.* | <audio controls preload="none" src="audio/voz_052.mp3"></audio> |
| El dragon cae sobre ti,desgarrandote la cabeza.Mueres instantaneamente.<br>*The dragon falls on you, tearing your head apart. You die instantly.* | <audio controls preload="none" src="audio/voz_053.mp3"></audio> |
| El Principe Cobra te aprisiona y te arroja al pozo de lodo.<br>*Prince Cobra seizes you and throws you into the mud pit.* | <audio controls preload="none" src="audio/voz_054.mp3"></audio> |
| El Principe Cobra te arrebata la copa y se la bebe,cayendo fulminado.<br>*Prince Cobra snatches the cup from you and drinks from it, dropping dead.* | <audio controls preload="none" src="audio/voz_055.mp3"></audio> |
| SALIDAS:<br>*EXITS:* | <audio controls preload="none" src="audio/voz_056.mp3"></audio> |
| Norte,<br>*North,* | <audio controls preload="none" src="audio/voz_057.mp3"></audio> |
| sur,<br>*south,* | <audio controls preload="none" src="audio/voz_058.mp3"></audio> |
| oeste,<br>*west,* | <audio controls preload="none" src="audio/voz_059.mp3"></audio> |
| este,<br>*east,* | <audio controls preload="none" src="audio/voz_060.mp3"></audio> |
| Ninguna<br>*None* | <audio controls preload="none" src="audio/voz_061.mp3"></audio> |
| No veo nada en especial.<br>*I don't see anything special.* | <audio controls preload="none" src="audio/voz_062.mp3"></audio> |
| El Templo Cobra esta en direccion<br>*The Cobra Temple lies to the* | <audio controls preload="none" src="audio/voz_063.mp3"></audio> |
| La puerta esta cerrada.<br>*The door is closed.* | <audio controls preload="none" src="audio/voz_064.mp3"></audio> |
| No puedes avanzar en esa direccion.<br>*You can't go that way.* | <audio controls preload="none" src="audio/voz_065.mp3"></audio> |
| Ves algo en el suelo.<br>*You see something on the ground.* | <audio controls preload="none" src="audio/voz_068.mp3"></audio> |
| Teclado o Joystick Kempston (T J)?<br>*Keyboard or Kempston Joystick (T/J)?* | <audio controls preload="none" src="audio/voz_069.mp3"></audio> |
| nor<br>*nor(th)* | <audio controls preload="none" src="audio/voz_071.mp3"></audio> |
| te<br>*(nor)th* | <audio controls preload="none" src="audio/voz_072.mp3"></audio> |
| Has cogido<br>*You have taken* | <audio controls preload="none" src="audio/voz_076.mp3"></audio> |
| Elimina al Principe Cobra con la copa,no resistira.<br>*Do away with Prince Cobra using the cup, he will not resist.* | <audio controls preload="none" src="audio/voz_078.mp3"></audio> |
| Con el silex venceras al Hechicero.<br>*With the flint you will defeat the Sorcerer.* | <audio controls preload="none" src="audio/voz_079.mp3"></audio> |
| Una sorpresa te espera al oeste.<br>*A surprise awaits you to the west.* | <audio controls preload="none" src="audio/voz_080.mp3"></audio> |
| No vayas al norte o moriras.<br>*Don't go north or you will die.* | <audio controls preload="none" src="audio/voz_081.mp3"></audio> |
| El Principe Cobra es invencible,solo el silex lo matara.<br>*Prince Cobra is invincible, only the flint will kill him.* | <audio controls preload="none" src="audio/voz_082.mp3"></audio> |
| Busca el reloj de arena.<br>*Look for the hourglass.* | <audio controls preload="none" src="audio/voz_083.mp3"></audio> |
| El reloj de arena me ha servido para con-seguir la llave.Ahora cogela.<br>*The hourglass has helped me to get the key. Now take it.* | <audio controls preload="none" src="audio/voz_084.mp3"></audio> |
| Gurka te ha quitado la llave y ha huido.<br>*Gurka has taken the key from you and fled.* | <audio controls preload="none" src="audio/voz_085.mp3"></audio> |
| Has recuperado la llave.<br>*You have got the key back.* | <audio controls preload="none" src="audio/voz_086.mp3"></audio> |
| Aqui esta<br>*Here is* | <audio controls preload="none" src="audio/voz_087.mp3"></audio> |
| Servax,el enano verde<br>*Servax, the green dwarf* | <audio controls preload="none" src="audio/voz_088.mp3"></audio> |
| Sivilix,el enano purpura<br>*Sivilix, the purple dwarf* | <audio controls preload="none" src="audio/voz_089.mp3"></audio> |
| Wambel,señor de las lluvias<br>*Wambel, lord of the rains* | <audio controls preload="none" src="audio/voz_090.mp3"></audio> |
| Graudler,el filosofo<br>*Graudler, the philosopher* | <audio controls preload="none" src="audio/voz_091.mp3"></audio> |
| Dragora,la hechicera<br>*Dragora, the sorceress* | <audio controls preload="none" src="audio/voz_092.mp3"></audio> |
| Gurka,el barbaro<br>*Gurka, the barbarian* | <audio controls preload="none" src="audio/voz_093.mp3"></audio> |
| Servax dice:<br>*Servax says:* | <audio controls preload="none" src="audio/voz_094.mp3"></audio> |
| Sivilix dice:<br>*Sivilix says:* | <audio controls preload="none" src="audio/voz_095.mp3"></audio> |
| Wambel dice:<br>*Wambel says:* | <audio controls preload="none" src="audio/voz_096.mp3"></audio> |
| Graudler dice:<br>*Graudler says:* | <audio controls preload="none" src="audio/voz_097.mp3"></audio> |
| Dragora dice:<br>*Dragora says:* | <audio controls preload="none" src="audio/voz_098.mp3"></audio> |
| El poder del Principe Cobra es inmenso,tu fuerza mistica te ayudara a encontrar la forma de vencerle.<br>*Prince Cobra's power is immense, your mystic force will help you find the way to defeat him.* | <audio controls preload="none" src="audio/voz_100.mp3"></audio> |
| Has matado a<br>*You have killed* | <audio controls preload="none" src="audio/voz_101.mp3"></audio> |
| La maldicion del enano<br>*The curse of the dwarf* | <audio controls preload="none" src="audio/voz_102.mp3"></audio> |
| verde<br>*green* | <audio controls preload="none" src="audio/voz_103.mp3"></audio> |
| purpura<br>*purple* | <audio controls preload="none" src="audio/voz_104.mp3"></audio> |
| cae sobre ti.<br>*falls on you.* | <audio controls preload="none" src="audio/voz_105.mp3"></audio> |
