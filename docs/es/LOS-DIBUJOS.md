# Los dibujos

Dibujados con los bytes de la cinta (`tools/imagenes.py`). Las 84 escenas y los 107 textos salen iguales, punto por punto, que en el juego ejecutado.

![todos los dibujos](../imagenes/los_52_dibujos.png)

*Los 52 dibujos del juego (0x1AED). Los firma Snatcho.*

Con 52 dibujos se hacen 84 escenas. El truco es que cada escena es una lista de piezas, y a cada pieza se le pueden cambiar los colores: con la misma cordillera se hacen el amanecer, el día y la noche, y con el mismo pasillo, tres distintos (0xD3EC). Las escenas se pintan al doble de su tamaño.

![el título](../imagenes/titulo.png)

*El título, con los créditos.*

![las letras](../imagenes/las_letras.png)

*Las letras (0x4D00), de seis puntos de ancho: caben 42 por línea.*

![la flecha](../imagenes/la_flecha.png)

*La flecha (0x4CF0). El azul es lo que deja ver del fondo.*

![el marco](../imagenes/piezas_del_marco.png)

*Las ocho piezas del marco (0x4CB0).*

No hay sprites: la flecha también es un dibujo, y el juego guarda lo que tiene debajo para volver a ponerlo.
