# Under the hood

## Rebuilding the ROM

The image is not distributed. With yours in the root as `gabalin.rom` (65,536 bytes, sha1 `e4d61ee74867066b04b0f6aba35d98d72665e6e0`):

    make comprueba    # the sha256 of the dump
    make              # the listing, the byte for byte rebuild and the checks
    make test         # the tests (the ones on the game need gcc and the BIOS of a Japanese MSX)
    make web          # the pages, with Jekyll

## The figures

| | |
|---|---|
| bytes | 65,536 |
| of them, code | 17,319 |
| and data, with a name | 48,217 |
| unidentified bytes | 0 |
| instructions | 8,159 |
| commented instructions | 3,652 (44.8%) |
| routines and labels | 791 |

**Compared with the cartridge running**, and the same: the 215 rooms and pieces of garden, the title and all the signs. Everything is measured on our emulator, not on an MSX.

## A cartridge that takes up everything

It is 64 KB not split into banks: all the memory the processor can see. Two quarters of it fall **where the BIOS and the RAM already are**, so to read from them the game switches slots and puts them back as they were, over and over.

## One house, eight colours

The eight stages use **the same set of drawings**. Only one colour changes, the floor's.

## Who signs it

© 1987 PONY INC. The title also has two logos: TOWA and PC. The credits, just as they are written:

| | |
|---|---|
| PRODUCER | KUNIHIKO KAGAWA |
| GAME DESIGN | TAKAYUKI ONODERA, HIKONORI SUZUKI |
| DESIGN STAFF | TAKU SATOH |
| SOUND ENGINEER | MASATAKA OZAKI |
| CHIFF PROGRAMMER | HIKONORI SUZUKI |
| PROGRAMMER | YOSHIAKI SAKAGUCHI, MASATAKA OZAKI |
| ANNOUNCER | NORIKO OKUMURA |
| WORKING DEBUGER | TADASHI WATANABE |
| WORKING DATA MAN | TAKA IWAMOTO, RUMIKO TAKAYASU |
| SPECIAL THANKS TO | HIRONOBU SUZUKI, TAKASHI MATSUURA, FM-7 PC-8801 NICE, SYNTAX ERROR |

## The dump

Two go around, and only the last byte changes. They play the same: the game never reads it. *It seems* the good one is the other, because at that address ours has what the MSX itself would return, not the cartridge.
