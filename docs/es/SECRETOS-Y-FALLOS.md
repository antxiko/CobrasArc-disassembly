# Secretos y fallos

Encontrados leyendo el programa y comprobados ejecutándolo, salvo donde se dice. Los números entre paréntesis son líneas del BASIC o direcciones.

## Nadie puede pasar del 95 %

La puntuación final está pensada para llegar a 100, pero la línea que la calcula tiene **dos erratas** (9000):

- La balsa debía dar 5 puntos. El programa mira la variable `BA` cuando la balsa se apunta en `BA%`, que para el BASIC es otra distinta. Vale siempre cero.
- Hay dos dragones y cada uno debía dar 7. El programa cuenta **dos veces el del templo** y ninguna el del castillo, así que matar al del castillo no sirve de nada.

## El filósofo miente

Graudler da tres consejos, y los tres son falsos:

| Dice | Y la verdad es que |
|---|---|
| «Una sorpresa te espera al oeste» | al oeste está el pozo de lodo |
| «No vayas al norte o moriras» | al norte no hay ningún peligro |
| «El Principe Cobra es invencible, solo el silex lo matara» | con el sílex y sin la copa, muere quien juega |

## La frase que es un camino

Una de las pistas dice: «En el Castillo de Glouster: Nunca Se Esclarece Nada Oscuro». Las iniciales son **N, S, E, N, O**. Desde la entrada del castillo, sur, este, norte y oeste dan la vuelta entera, pasan por el sitio donde puede haber un objeto y evitan el pozo y el dragón. Qué pinta la primera N, no lo sabemos.

## La llave está dentro de lo que abre

En los 22 repartos la llave aparece tirada en el suelo... en la localidad del Arca, detrás de la puerta que abre (0xD73A). El juego se gana antes de poder cogerla. La que sirve la da Dragora.

## El programa que se reescribe

El BASIC no sabe saltar a una línea calculada. Aquí lo consigue **reescribiéndose a sí mismo**: las líneas 9985 y 9990 cambian, dentro del propio programa, el número de línea al que van a saltar las líneas 3 y 2.

## La copa que no se gasta

El Príncipe Cobra «te arrebata la copa y se la bebe», pero la copa sigue en el inventario (2230).

## La balsa que mata

Usar la balsa en la localidad 40 lleva al norte, donde no hay salida, y acaba en el temporal que hunde siempre (4560).

## Otros

- Se puede abrir la puerta del templo con el dragón delante: la llave no pregunta por él (5000).
- Matar a Dragora antes de que dé la llave deja la partida **sin salida**. Esto lo hemos leído, no jugado.
- Al guardar la partida no se apunta dónde está cada personaje.
- Al cargarla se comprueba cada dato menos el de Gurka: la línea 4177 mira dos veces el de Sivilix.
- Al empezar pregunta por un «Joystick Kempston», que es un mando de Spectrum. El que usa es el del MSX.

## Textos que no salen

Hay siete que nadie pide y tres que se piden desde sitios a los que no se llega. Uno de ellos es «El tiempo se ha detenido, huye a toda prisa»: suena a un uso del reloj de arena que se quedó fuera, pero es una suposición.

## Lo que se quedó por la cinta

- La otra música, de la que se habla en [El sonido](EL-SONIDO.html).
- 178 bytes detrás de los sonidos de la voz (0x163F).
- 68 bytes de otro programa dentro de la pantalla de carga (0x88BC de `pantalla.asm`).
