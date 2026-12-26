# Cobra's Arc - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Cobra's Arc** (Dinamic, 1986) for the MSX, a tape with the rules in BASIC and the rest, voice included, in machine code.

- **100 %** of the binary explained: 3,380 bytes of code and 27,555 of named data; not one byte unassigned.
- **54.0 %** of the instructions commented, 240 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The game talks: its 94 sentences, spoken by it, in [THE VOICE](docs/THE-VOICE.md).
- The map and the 68 places: [THE WORLD](docs/THE-WORLD.md). How to finish it: [THE SOLUTION](docs/THE-SOLUTION.md).
- The philosopher who lies, the 95% and other finds: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).

The site: <https://antxiko.github.io/CobrasArc-disassembly/>
(in Spanish: <https://antxiko.github.io/CobrasArc-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `cobrasarc.tsx` (sha1 `db0bd815...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
