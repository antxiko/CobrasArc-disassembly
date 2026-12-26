# Secrets and bugs

Found by reading the program and checked by running it, except where stated. The numbers in brackets are lines of the BASIC or addresses.

## Nobody can get past 95%

The final score is meant to reach 100, but the line that works it out has **two misprints** (9000):

- The raft should give 5 points. The program looks at the variable `BA` when the raft is noted in `BA%`, which to BASIC is a different one. It is always zero.
- There are two dragons and each should give 7. The program counts **the temple one twice** and the castle one not at all, so killing the castle one is no use.

## The philosopher lies

Graudler gives three pieces of advice, and all three are false:

| He says | And the truth is that |
|---|---|
| "A surprise awaits you to the west" | to the west is the mud pit |
| "Don't go north or you will die" | there is no danger to the north |
| "Prince Cobra is invincible, only the flint will kill him" | with the flint and without the cup, it is the player who dies |

## The sentence that is a path

One of the clues says: "En el Castillo de Glouster: Nunca Se Esclarece Nada Oscuro" (in Glouster Castle, nothing dark is ever made clear). The initials are **N, S, E, N, O**, compass points in Spanish, O being west. From the castle entrance, south, east, north and west go all the way round, pass the spot where there may be an object and avoid the pit and the dragon. What the first N is for, we do not know.

## The key is inside what it opens

In all 22 layouts the key lies on the ground... in the place of the Ark, behind the door it opens (0xD73A). The game is won before it can be picked up. The one that works comes from Dragora.

## The program that rewrites itself

BASIC cannot jump to a calculated line. Here it manages by **rewriting itself**: lines 9985 and 9990 change, inside the program, the line number that lines 3 and 2 are about to jump to.

## The cup that never runs out

Prince Cobra "snatches the cup from you and drinks from it", but the cup stays in the inventory (2230).

## The raft that kills

Using the raft at place 40 takes you north, where there is no exit, and ends in the storm that always sinks you (4560).

## Others

- The temple door can be opened with the dragon in front: the key does not ask about it (5000).
- Killing Dragora before she gives the key leaves the game **with no way out**. We read this, we did not play it.
- Saving the game does not record where each character is.
- Loading it checks every value except Gurka's: line 4177 looks at Sivilix's twice.
- At the start it asks about a "Joystick Kempston", which is a Spectrum joystick interface. The one it uses is the MSX's.

## Texts that never appear

There are seven nobody asks for and three asked for from places that are never reached. One of them is "Time has stopped, run as fast as you can": it sounds like a use for the hourglass that was left out, but that is a guess.

## Left behind on the tape

- The other music, mentioned in [The sound](THE-SOUND.html).
- 178 bytes after the sounds of the voice (0x163F).
- 68 bytes of another program inside the loading screen (0x88BC in `pantalla.asm`).
