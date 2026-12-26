# Under the hood

## Rebuilding the tape

The tape is not distributed. With yours in the root as `cobrasarc.tsx` (39,442 bytes, sha1 `db0bd815f12a93bdd5e760d325b5e22e3d1930c2`):

    make              # trace, listings, the tape put together byte by byte, checks and tests
    make imagenes     # the pictures (needs PIL)
    make gif          # the games played and the GIFs
    make sonidos      # the MP3s and the voice (needs lameenc)
    make cotejo       # what is drawn against what is run
    make web          # the pages, with Jekyll

`make verify` reassembles the listings, puts the tape back together with them and compares all of it with the original.

## The figures

The rules of the game are a BASIC program of 360 lines, 210 of them commented; with the loader, 7,956 bytes. The rest:

| | |
|---|---|
| bytes of machine code, texts and pictures | 30,935 |
| of which, code | 3,380 |
| and data, all named | 27,555 |
| unidentified bytes | 0 |
| instructions | 1,990 |
| commented instructions | 1,075 (54.0%) |
| routines and labels | 240 |

To check that we understand the game, the fourteen icons were tried, with all their answers, in 146 situations of three games. The 3,368 screens that come out are identical, dot by dot, to those drawn from the tape.

The pace is that of our emulator, at 50 Hz: it has not been compared with an MSX. Saving to disk was read, not tested; to tape it was.

## The tape

It loads with `BLOAD"CAS:",R`. There are six files:

| File | Addresses | What it is |
|---|---|---|
| COBRA | 0x9000-0x9094 | a one-line BASIC loader, and the routine that starts it |
| SEGM | 0x9000-0x9091 | looks for the computer's RAM |
| SCR | 0x8800-0xA401 | the loading screen |
| DAT | 0x8300-0xD282 | the texts, the pictures and the letters |
| COD | 0xCC00-0xD895 | the machine code routines |
| PRO | 0x8200-0xA0A8 | the adventure, in BASIC |

The texts and the pictures go into the RAM that lies **underneath** the BASIC ROM. SEGM is, byte for byte, the same program found on another Dinamic tape from 1985.

While loading, any error restarts the computer.

## Sharing out the work

The BASIC holds the rules: what happens on arriving at each place and with each icon. The machine code paints, writes, talks and moves the arrow.

| Lines | |
|---|---|
| 100 to 210 | one turn: arrive, talk, choose |
| 400 to 900 | the characters |
| 2000 to 2067 | which text describes each place |
| 2100 to 3440 | what happens on arriving |
| 4000 to 4900 | the icons |
| 9000 | the score |

| Routine | |
|---|---|
| `pinta_dibujo` (0xCC06) | a drawing, at its size or doubled |
| `escribe_texto` (0xCCDB) | a text and, if it is on, the voice |
| `escribe_letra` (0xCCFE) | a letter; it scrolls the three lines when needed |
| `dice_texto` (0xCDD3) | the voice: from letters to sounds |
| `hace_sonar` (0xCE5D) | one sound, moving the speaker |
| `elige_icono` (0xD0B4) | the arrow and the icons |
| `usr4_pinta_localidad` (0xD366) | a place and its exits |
| `caida_al_pozo` (0xD538) | the frames and beeps of the pit |

The whole program, line by line and commented, is in `src/juego.asm`.

## A world in 68 bytes

Each place takes **a single byte** (0x170A): four bits for the exits and three for the object. Its pictures are kept apart (0x4B91), and 40 of the 68 also take one byte, because they say "same as that one".

## The memory

| Area | What is there |
|---|---|
| 0x009B-0x0E3E | the 107 texts |
| 0x0E3F-0x163E | the sounds of the voice |
| 0x16F1-0x174D | the layouts and the places |
| 0x174E-0x1AEC | the music that is never played |
| 0x1AED-0x4CAF | the pictures and the scenes |
| 0x4CB0-0x4FFF | the frame, the arrow and the letters |
| 0x8000-0x9E93 | the adventure in BASIC, followed by its variables |
| 0xCC00-0xD895 | the machine code |

## Traces of the Spectrum

- The loading screen is a complete Spectrum screen, which the program translates (0x8831 in `pantalla.asm`).
- The colours of all the drawings are stored as on the Spectrum (0xCF82).
- The letters have the pound sign and the copyright sign in the same place as the Spectrum's.
- The MSX joystick is rearranged to look like a Kempston one (0xD4D9).
