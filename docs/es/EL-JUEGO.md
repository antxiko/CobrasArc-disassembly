# El juego

![la pantalla de carga](../imagenes/pantalla_de_carga.png)

*La pantalla de carga (0x8900 de `pantalla.asm`).*

Una aventura en la que **no se escribe nada**: se maneja con una flecha y catorce iconos. Hay que encontrar el Arca de la Cobra, que está dentro del Templo Cobra. Y tiene una rareza: el juego **habla**. Si se le pide, lee en voz alta todos sus textos.

![la presentación](../imagenes/presentacion.gif)

*De la pantalla de carga a la primera decisión. La carga de verdad dura unos siete minutos; aquí, tres segundos.*

El juego no explica cuál es el objetivo; se deduce del mensaje del final y de la brújula, que siempre dice hacia dónde queda el Templo Cobra.

## Los iconos

![los iconos](../imagenes/los_iconos.png)

![la flecha](../imagenes/flecha.gif)

*La flecha se mueve con los cursores y se pulsa con el espacio, o con el joystick.*

Por orden, de arriba abajo:

| Icono | Qué hace |
|---|---|
| Flechas O, N, S, E | oeste, norte, sur y este |
| Lupa | con una pulsación enseña de cerca lo que hay en el suelo; con dos, solo lo dice |
| Casete | guardar o cargar la partida, en disco o en cinta |
| STOP | abandonar |
| COGER | coge lo que hay en el suelo |
| Fuego | pedir consejo: cuatro de cada quince veces da una pista |
| USAR | usa algo de lo que se lleva |
| Brújula | hacia dónde queda el Templo Cobra, y las salidas |
| Puerta con la flecha hacia dentro | entrar |
| Puerta con la flecha hacia fuera | salir |
| Oreja | poner y quitar la voz |

![mirar y coger](../imagenes/mirar_y_coger.gif)

*La lupa y COGER.*

![consultar](../imagenes/consultar.gif)

*El fuego, con sus cuatro pistas.*

![la brújula](../imagenes/situacion.gif)

*La brújula.*

![el casete](../imagenes/cassette.gif)

![disco o cinta](../imagenes/menu_disco_cinta.png) ![cargar o guardar](../imagenes/menu_load_save.png)

*Guardar la partida.*

![abandonar](../imagenes/terminar.gif)

![abandonar o volver](../imagenes/menu_abort_volver.png)

*Abandonar.*

## Los objetos

| | Para qué sirve |
|---|---|
| ![copa](../imagenes/objeto_copa.png) Copa de oro | el Príncipe Cobra se la bebe y muere. Basta con llevarla |
| ![reloj](../imagenes/objeto_reloj.png) Reloj de arena | Dragora da la llave a quien se lo enseña |
| ![sílex](../imagenes/objeto_silex.png) Sílex | mata al Hechicero |
| ![llave](../imagenes/objeto_llave.png) Llave | abre el Templo Cobra. Dos de cada tres veces se atasca |
| ![espada](../imagenes/objeto_espada.png) Espada | con ella los dragones no atacan, y se les puede matar. A los demás, también |
| ![balsa](../imagenes/objeto_balsa.png) Balsa | para cruzar el mar. Está siempre en la localidad 38 |

## Los personajes

![Wambel](../imagenes/escena_wambel.png)

![Wambel habla](../imagenes/wambel.gif)

*Wambel, señor de las lluvias. Sale al dar el primer paso, y no vuelve.*

![Servax](../imagenes/escena_servax.png)

![Servax habla](../imagenes/servax.gif)

*Servax, el enano verde. Una de cada cinco veces dice que la copa sirve contra el Príncipe Cobra.*

![Sivilix](../imagenes/escena_sivilix.png)

![Sivilix habla](../imagenes/sivilix.gif)

*Sivilix, el enano púrpura. Una de cada cinco, que el sílex vence al Hechicero.*

![Graudler](../imagenes/escena_graudler.png)

![Graudler habla](../imagenes/graudler.gif)

*Graudler, el filósofo. Da tres consejos distintos, y [los tres son mentira](SECRETOS-Y-FALLOS.html).*

![Dragora](../imagenes/escena_dragora.png)

![Dragora pide el reloj](../imagenes/dragora_pide_el_reloj.gif)

![Dragora da la llave](../imagenes/dragora_da_la_llave.gif)

*Dragora, la hechicera: pide el reloj de arena y, cuando lo ve, da la llave.*

![Gurka](../imagenes/escena_gurka.png)

![Gurka roba la llave](../imagenes/gurka_roba_la_llave.gif)

*Gurka, el bárbaro: roba la llave y huye. Para recuperarla hay que encontrarlo y matarlo.*

Casi todos cambian de sitio de vez en cuando.

## Los enemigos

![el Príncipe Cobra](../imagenes/escena_principe_cobra.png)

![vencer al Príncipe Cobra](../imagenes/principe_cobra.gif)

*El Príncipe Cobra, y cómo se le vence: con la copa.*

![el Hechicero](../imagenes/escena_hechicero.png)

![vencer al Hechicero](../imagenes/hechicero.gif)

*El Hechicero, con el sílex.*

![un dragón](../imagenes/escena_dragon.png)

![el dragón del templo](../imagenes/dragon.gif)

![el dragón del castillo](../imagenes/dragon_del_castillo.gif)

*Los dos dragones, el del templo y el del castillo, con la espada.*

## Las maneras de perder

![ahogado](../imagenes/muerte_ahogado.gif)

*Entrar en el mar sin la balsa.*

![hundido](../imagenes/muerte_hundido.gif)

*El temporal: en dos sitios hunde a cualquiera, con balsa o sin ella.*

![el pozo](../imagenes/muerte_pozo.gif)

*El pozo de lodo.*

![el dragón](../imagenes/muerte_dragon.gif)

*Un dragón, sin la espada.*

![el Príncipe Cobra](../imagenes/muerte_principe.gif)

*El Príncipe Cobra, sin la copa.*

![el Hechicero](../imagenes/muerte_hechicero.gif)

*El Hechicero, sin el sílex.*

![la maldición de Servax](../imagenes/maldicion_servax.gif)

![la maldición de Sivilix](../imagenes/maldicion_sivilix.gif)

*Matar a cualquiera de los dos enanos.*

Para grabar estas escenas hemos **fijado el azar**: dónde está cada personaje, si habla y si la llave gira. Lo demás es el juego tal cual, manejado con sus teclas.
