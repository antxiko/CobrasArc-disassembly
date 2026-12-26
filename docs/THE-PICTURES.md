# The pictures

Drawn from the tape's bytes (`tools/imagenes.py`). The 84 scenes and the 107 texts come out identical, dot by dot, to those of the running game.

![all the drawings](imagenes/los_52_dibujos.png)

*The game's 52 drawings (0x1AED). They are signed by Snatcho.*

With 52 drawings the game makes 84 scenes. The trick is that each scene is a list of pieces, and each piece can have its colours changed: the same mountain range makes dawn, day and night, and the same corridor, three different ones (0xD3EC). The scenes are painted at twice their size.

![the title](imagenes/titulo.png)

*The title, with the credits.*

![the letters](imagenes/las_letras.png)

*The letters (0x4D00), six dots wide: 42 fit on a line.*

![the arrow](imagenes/la_flecha.png)

*The arrow (0x4CF0). The blue is what it lets show of the background.*

![the frame](imagenes/piezas_del_marco.png)

*The eight pieces of the frame (0x4CB0).*

There are no sprites: the arrow is a drawing too, and the game keeps what is under it so as to put it back.
