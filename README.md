# Parodius - commented disassembly

*(También [en castellano](README.es.md).)*

The commented disassembly of **Parodius** (パロディウス, *Tako Saves Earth*; Konami, 1988, RC-759) for the MSX: a 128 KB MegaROM with Konami's SCC mapper, sixteen 8 KB banks.

- **100%** of the binary explained: 35,953 bytes of code and 95,119 of named data, not one byte unassigned.
- **40.1%** of the listing commented, 2,385 routines, none below 10% comments.
- The listing reassembles into the original ROM **byte for byte**.
- All nine stages (three of them secret), the five characters and their weapons, the enemies, the bosses, the intro and the ending are **drawn from the ROM** or rebuilt from its bytes, not captured, and checked against openMSX's VRAM; the music comes from running the cartridge's own sound engine.

The website: <https://antxiko.github.io/Parodius-disassembly/>
(in Spanish: <https://antxiko.github.io/Parodius-disassembly/es/>).

## Reproducing it

The cartridge image is not distributed. Put yours in the root as `parodius.rom` (sha256 `52fe4700...`) and run `make`. The details, in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## MSX2 smooth-scroll port

`make msx2-game` builds a patched ROM in which the scenery scrolls 1 pixel a frame on MSX2 (V9938, R#18) and MSX2+ (V9958, R#26/R#27), instead of 8 pixels at a time. On MSX2+ the enemies drawn as characters also become smooth sprites. The ROM is not distributed: you build it from your own cartridge. How it works and how it was checked: [MSX2-SMOOTH-SCROLL-PORT](docs/MSX2-SMOOTH-SCROLL-PORT.md).

## Legal

The game belongs to Konami and its rights holders. The `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
