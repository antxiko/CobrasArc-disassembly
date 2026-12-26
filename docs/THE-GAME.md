# The game

![the loading screen](imagenes/pantalla_de_carga.png)

*The loading screen (0x8900 in `pantalla.asm`).*

An adventure, in Spanish, in which **you type nothing**: it is played with an arrow and fourteen icons. You have to find the Ark of the Cobra, which is inside the Cobra Temple. And it has a peculiarity: the game **talks**. If asked, it reads all its texts aloud.

![the introduction](imagenes/presentacion.gif)

*From the loading screen to the first decision. The real loading takes about seven minutes; here, three seconds.*

The game does not explain the goal; you gather it from the message of the ending and from the compass, which always says which way the Cobra Temple lies.

## The icons

![the icons](imagenes/los_iconos.png)

![the arrow](imagenes/flecha.gif)

*The arrow moves with the cursors and is pressed with the space bar, or with the joystick.*

In order, from top to bottom:

| Icon | What it does |
|---|---|
| Arrows O, N, S, E | west, north, south and east |
| Magnifying glass | one press shows what is on the ground close up; two, it only tells you |
| Cassette | save or load the game, on disk or tape |
| STOP | quit |
| COGER | take what is on the ground |
| Fire | ask for advice: four times out of fifteen it gives a clue |
| USAR | use something you carry |
| Compass | which way the Cobra Temple lies, and the exits |
| Door with the arrow pointing in | go in |
| Door with the arrow pointing out | go out |
| Ear | turn the voice on and off |

![looking and taking](imagenes/mirar_y_coger.gif)

*The magnifying glass and COGER (take).*

![asking](imagenes/consultar.gif)

*The fire, with its four clues.*

![the compass](imagenes/situacion.gif)

*The compass.*

![the cassette](imagenes/cassette.gif)

![disk or tape](imagenes/menu_disco_cinta.png) ![load or save](imagenes/menu_load_save.png)

*Saving the game.*

![quitting](imagenes/terminar.gif)

![quit or go back](imagenes/menu_abort_volver.png)

*Quitting.*

## The objects

| | What it is for |
|---|---|
| ![cup](imagenes/objeto_copa.png) Golden cup | Prince Cobra drinks from it and dies. Carrying it is enough |
| ![hourglass](imagenes/objeto_reloj.png) Hourglass | Dragora gives the key to whoever shows it to her |
| ![flint](imagenes/objeto_silex.png) Flint | kills the Sorcerer |
| ![key](imagenes/objeto_llave.png) Key | opens the Cobra Temple. Two times out of three it gets stuck |
| ![sword](imagenes/objeto_espada.png) Sword | with it the dragons do not attack, and can be killed. So can everybody else |
| ![raft](imagenes/objeto_balsa.png) Raft | for crossing the sea. It is always at place 38 |

## The characters

![Wambel](imagenes/escena_wambel.png)

![Wambel speaks](imagenes/wambel.gif)

*Wambel, lord of the rains. He appears at your first step, and never again.*

![Servax](imagenes/escena_servax.png)

![Servax speaks](imagenes/servax.gif)

*Servax, the green dwarf. One time in five he says the cup works against Prince Cobra.*

![Sivilix](imagenes/escena_sivilix.png)

![Sivilix speaks](imagenes/sivilix.gif)

*Sivilix, the purple dwarf. One in five, that the flint defeats the Sorcerer.*

![Graudler](imagenes/escena_graudler.png)

![Graudler speaks](imagenes/graudler.gif)

*Graudler, the philosopher. He gives three different pieces of advice, and [all three are lies](SECRETS-AND-BUGS.html).*

![Dragora](imagenes/escena_dragora.png)

![Dragora asks for the hourglass](imagenes/dragora_pide_el_reloj.gif)

![Dragora gives the key](imagenes/dragora_da_la_llave.gif)

*Dragora, the sorceress: she asks for the hourglass and, on seeing it, gives the key.*

![Gurka](imagenes/escena_gurka.png)

![Gurka steals the key](imagenes/gurka_roba_la_llave.gif)

*Gurka, the barbarian: he steals the key and flees. To get it back you have to find him and kill him.*

Almost all of them change places now and then.

## The enemies

![Prince Cobra](imagenes/escena_principe_cobra.png)

![defeating Prince Cobra](imagenes/principe_cobra.gif)

*Prince Cobra, and how to defeat him: with the cup.*

![the Sorcerer](imagenes/escena_hechicero.png)

![defeating the Sorcerer](imagenes/hechicero.gif)

*The Sorcerer, with the flint.*

![a dragon](imagenes/escena_dragon.png)

![the temple dragon](imagenes/dragon.gif)

![the castle dragon](imagenes/dragon_del_castillo.gif)

*The two dragons, the temple's and the castle's, with the sword.*

## The ways to lose

![drowned](imagenes/muerte_ahogado.gif)

*Entering the sea without the raft.*

![sunk](imagenes/muerte_hundido.gif)

*The storm: in two places it sinks anybody, raft or no raft.*

![the pit](imagenes/muerte_pozo.gif)

*The mud pit.*

![the dragon](imagenes/muerte_dragon.gif)

*A dragon, without the sword.*

![Prince Cobra](imagenes/muerte_principe.gif)

*Prince Cobra, without the cup.*

![the Sorcerer](imagenes/muerte_hechicero.gif)

*The Sorcerer, without the flint.*

![Servax's curse](imagenes/maldicion_servax.gif)

![Sivilix's curse](imagenes/maldicion_sivilix.gif)

*Killing either of the two dwarves.*

To record these scenes we **fixed the chance**: where each character is, whether they speak and whether the key turns. The rest is the game as it is, driven with its keys.
