# Por dentro

## Rehacer la cinta

La cinta no se distribuye. Con la tuya en la raíz como `cobrasarc.tsx` (39.442 bytes, sha1 `db0bd815f12a93bdd5e760d325b5e22e3d1930c2`):

    make              # trazado, listados, la cinta montada byte a byte, comprobaciones y pruebas
    make imagenes     # las imágenes (necesita PIL)
    make gif          # las partidas y los GIF
    make sonidos      # los MP3 y la voz (necesita lameenc)
    make cotejo       # lo dibujado contra lo ejecutado
    make web          # las páginas, con Jekyll

`make verify` reensambla los listados, vuelve a montar la cinta con ellos y la compara entera con la original.

## Las cifras

Las reglas del juego son un programa en BASIC de 360 líneas, 210 de ellas comentadas; con el cargador, 7.956 bytes. Lo demás:

| | |
|---|---|
| bytes de código máquina, textos y dibujos | 30.935 |
| de ellos, código | 3.380 |
| y datos, con nombre | 27.555 |
| bytes sin identificar | 0 |
| instrucciones | 1.990 |
| instrucciones comentadas | 1.075 (54,0 %) |
| rutinas y etiquetas | 240 |

Para comprobar que entendemos el juego se han probado los catorce iconos, con todas sus respuestas, en 146 situaciones de tres partidas. Las 3.368 pantallas que salen son iguales, punto por punto, que las dibujadas desde la cinta.

El ritmo es el de nuestro emulador, a 50 Hz: no está comparado con un MSX. Guardar en disco está leído, pero no probado; en cinta sí.

## La cinta

Se carga con `BLOAD"CAS:",R`. Son seis ficheros:

| Fichero | Direcciones | Qué es |
|---|---|---|
| COBRA | 0x9000-0x9094 | un cargador en BASIC de una línea, y la rutina que lo arranca |
| SEGM | 0x9000-0x9091 | busca la RAM del ordenador |
| SCR | 0x8800-0xA401 | la pantalla de carga |
| DAT | 0x8300-0xD282 | los textos, los dibujos y las letras |
| COD | 0xCC00-0xD895 | las rutinas en código máquina |
| PRO | 0x8200-0xA0A8 | la aventura, en BASIC |

Los textos y los dibujos van a la RAM que hay **debajo** de la ROM del BASIC. SEGM es, byte a byte, el mismo programa que lleva otra cinta de Dinamic de 1985.

Mientras se carga, cualquier error reinicia el ordenador.

## El reparto del trabajo

El BASIC lleva las reglas: qué pasa al llegar a cada sitio y con cada icono. El código máquina pinta, escribe, habla y mueve la flecha.

| Líneas | |
|---|---|
| 100 a 210 | un turno: llegar, hablar, elegir |
| 400 a 900 | los personajes |
| 2000 a 2067 | qué texto describe cada localidad |
| 2100 a 3440 | qué pasa al llegar |
| 4000 a 4900 | los iconos |
| 9000 | la puntuación |

| Rutina | |
|---|---|
| `pinta_dibujo` (0xCC06) | un dibujo, a su tamaño o al doble |
| `escribe_texto` (0xCCDB) | un texto y, si toca, lo dice |
| `escribe_letra` (0xCCFE) | una letra; sube las tres líneas cuando hace falta |
| `dice_texto` (0xCDD3) | la voz: de letras a sonidos |
| `hace_sonar` (0xCE5D) | un sonido, moviendo el altavoz |
| `elige_icono` (0xD0B4) | la flecha y los iconos |
| `usr4_pinta_localidad` (0xD366) | una localidad y sus salidas |
| `caida_al_pozo` (0xD538) | los marcos y los pitidos del pozo |

El programa entero, línea a línea y comentado, está en `src/juego.asm`.

## Un mundo en 68 bytes

Cada localidad ocupa **un solo byte** (0x170A): cuatro bits para las salidas y tres para el objeto. Sus dibujos van aparte (0x4B91), y 40 de las 68 también se guardan en un byte, porque dicen «igual que aquella».

## La memoria

| Zona | Qué hay |
|---|---|
| 0x009B-0x0E3E | los 107 textos |
| 0x0E3F-0x163E | los sonidos de la voz |
| 0x16F1-0x174D | los repartos y las localidades |
| 0x174E-0x1AEC | la música que no se toca |
| 0x1AED-0x4CAF | los dibujos y las escenas |
| 0x4CB0-0x4FFF | el marco, la flecha y las letras |
| 0x8000-0x9E93 | la aventura en BASIC, y detrás sus variables |
| 0xCC00-0xD895 | el código máquina |

## Restos del Spectrum

- La pantalla de carga es una pantalla de Spectrum completa, que el programa traduce (0x8831 de `pantalla.asm`).
- Los colores de todos los dibujos están guardados como en el Spectrum (0xCF82).
- Las letras tienen el símbolo de la libra y el del copyright en el mismo sitio que las del Spectrum.
- El joystick del MSX se reordena para que parezca un Kempston (0xD4D9).
