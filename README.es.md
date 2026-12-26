# Cobra's Arc - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Cobra's Arc** (Dinamic, 1986) para MSX, una cinta con las reglas en BASIC y el resto, voz incluida, en código máquina.

- **100 %** del binario explicado: 3.380 bytes de código y 27.555 de datos con nombre; ni un byte sin asignar.
- **54,0 %** de las instrucciones comentadas, 240 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- El juego habla: sus 94 frases, dichas por él, en [LA VOZ](docs/es/LA-VOZ.md).
- El mapa y las 68 localidades: [EL MUNDO](docs/es/EL-MUNDO.md). Cómo se acaba: [LA SOLUCIÓN](docs/es/LA-SOLUCION.md).
- El filósofo que miente, el 95 % y otros hallazgos: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).

La web: <https://antxiko.github.io/CobrasArc-disassembly/es/>
(en inglés: <https://antxiko.github.io/CobrasArc-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `cobrasarc.tsx` (sha1 `db0bd815...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
