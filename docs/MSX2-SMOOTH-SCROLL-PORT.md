# MSX2 smooth-scroll port

## Current design: tile mode + R#18 (`make msx2-game`)

Since 2026-12-04 the port keeps the game's own SCREEN 2 and every original
VRAM routine. `msx2-port/tilescroll.asm` (code and data at `D000h-DFFFh`) only
double-buffers the playfield name table and the sprite attribute table, and
moves the picture 0-7 pixels with R#18 between the original 8-pixel column
steps. The technique follows the third-party MSX2 conversion of Nemesis
(`Nemesis-smooth scroll.rom`); the code is new.

- **Phase.** `p00:51E2` steps one column when the one-hot byte `E242h`,
  rotated each game frame, shifts out its bit. The bit's position is the pixel
  phase: `01h` right after a step, `80h` just before the next one.
- **Tables.** Name tables are `3800h` (also the HUD rows 22-23) and `3C00h`.
  During play the VDP runs GRAPHIC 3: the same tiles with sprite mode 2,
  so 8 sprites can share a line instead of 4. The mode-2 sprite tables are
  colours `4000h`/attributes `4200h` (R#5 = `87h`) and `4400h`/`4600h`
  (R#5 = `8Fh`); sprite mode 2 ignores bits 0-1 of R#5. The game's own
  mode-1 table at `3B00h` is still written each frame for the fallback.
  Writes above `4000h` set R#14, and each frame ends with a write below
  `4000h` so the game finds R#14 = 0.
- **Edge masks.** R#18 moves the whole picture, so on a V9938 its edges
  wobble 0-7 pixels. Sprite slots 0-21 hold solid black 16x16 sprites
  (pattern `FCh`, which the game never uses), 11 per side for lines 0-175.
  The left column has EC set and X = phase + 24; the right column has
  X = 248 + phase. The playfield is therefore always visible from monitor
  x = 8 to 247. The game's visible sprites are compacted into the other 10
  slots, in the order of the original 5th-sprite rotation. When more than
  10 are visible, that rotation makes them flicker. Per line, the masks
  take 2 of the 8 sprites, which leaves 6 for the game (the original had 4).
  Mode-2 colour lines are rewritten only when a slot's colour changes.
- **Each game frame.** `TS_FRAME` replaces `CALL L_664A` at `p01:67B1`.
  - It writes `ED00h` to the hidden name table. This includes the
    stage-4 blink of `L_664A`.
  - It writes `EB00h` to the hidden sprite table. This includes the
    5th-sprite rotation of `L_660F`, with X + phase, plus the edge masks.
  - The next VBlank switches R#0 (GRAPHIC 3), R#2, R#5 and R#18 together.
- **HUD.** A line interrupt at line 170 arms R#19 and polls FH twice, so
  the original HUD neither scrolls nor needs patches.
  - After FH of line 174, it writes R#18 = 0. The VDP takes R#18 at the
    start of a line, so a write during line 175 holds from line 176.
    Written in the retrace after line 175, it came a line late, and the
    HUD's first line moved with the scroll phase.
  - After FH of line 175, it selects name table `3800h`.
- **Pause and falling back.** `TS_KEEP` replaces the sprite upload at
  `p01:6717` and keeps the mode alive while paused. Eight VBlanks without a
  game frame restore the single original tables, for the title screen,
  demo and transitions, back in GRAPHIC 2.
- **V9958 (MSX2+).** `TS_HOOK` reads the VDP ID from S#1 (bits 1-5:
  0 = V9938, 2 = V9958). On a V9958, R#18 stays at the user's value and
  the picture moves with R#26/R#27 instead: left by p = 8 x R#26 - R#27,
  so R#26 = 1 and R#27 = 8 - p, both 0 for p = 0.
  - The hardware scroll moves the picture inside a fixed window and wraps
    it. R#25 MSK blanks x = 0..7, so the left mask sprites go. A right
    column of 11 sprites at the fixed X = 248 hides the wrapped pixels.
  - Sprites do not scroll, so their X gets no phase. The game keeps 21
    sprite slots, 7 per line.
  - At the HUD, everything waits for the FH of line 175. In openMSX,
    writing R#26/R#27 during line 175 delayed that FH, and the HUD row
    then switched about six lines late. The order is R#26, R#27, R#2 and
    R#25, so the scroll is in place when line 176 starts.
- **Character objects.** The stage-1 moai and some pieces, shots and
  objects are drawn as characters into `ED00h`, at screen columns, so R#18
  drags them with the scenery and they snap back 8 pixels once per column.
  Between `p01:67A5` and `67C0` the game saves, draws and restores them, and
  every cell goes through `p00:5168`. In that window, `TS_CELL` maps pixel x
  to the cell of x + phase + 4, the column shown nearest to x. This bounds
  their position error to -3..+4 pixels instead of 0..-7. The snap is
  still 8 pixels, because whole columns cannot do better; it now comes at
  phase 4 instead of at the column step.
- **Ground sprite enemies.** The E500h enemies that go with the scenery
  (IX+10h bit 3, for example type 0Fh in stage 1) keep their x for a whole
  column and lose 8 at the step, so on the smooth scenery they slid and
  jumped back. `p00:5EDE`, where `p00:5ED9` copies their x into the sprite
  table, now calls `TS_GNDX`, which writes x - phase. This only changes
  the picture: the game's x, used for collisions, stays as the original.
  In openMSX (MSX2 and MSX2+), x + 8 x scroll + phase stays constant for
  each such enemy, so it moves with the ground at 1 pixel per frame.
  Other lists that step with `E320h` (shots, objects) were not checked.
- **Character enemies as sprites (V9958 only).** The E500h enemies with
  IX+0Bh bits 7 and 0 (for example the blue 2x2 ones of stage 1, chars
  `A0h-AFh`) are drawn by `p00:5EF0` as characters at columns. Their own
  x steps 8 every 4 frames, so on the smooth scenery they jumped. On a
  V9958, `p00:5ECC` calls `TS_CHOBJ` (D015h) instead:
  - The 2x2 characters become one 16x16 sprite in a private list
    (`CHL`); the enemy's `EB28h` slot stays empty (Y = E0h), as for the
    characters, so the game's sprite table and its mode-1 copy never
    hold them. `p00:5EA7` calls `TS_SPRB` (D018h) first, which empties
    the list and clears the cache on a new stage.
  - Pattern: the four characters' patterns and colours are read from
    VRAM once per drawing and kept in a 16-entry cache (`EPAT`, `ECOL`,
    keyed by drawing id, LRU). Colour is one per line; where the two
    characters of a line differ, the one with more pixels wins.
  - The VDP shows a private copy of the sprite pattern table (`4800h`,
    R#6 = 09h, and `5000h`, R#6 = 0Ah, one per table pair). At each
    VBlank swap an HMMM copies `1800h` there (R#25 CMD lets commands run
    in GRAPHIC 3, addressed as GRAPHIC 7). After the copy, `TS_OVERLAY`
    writes each cache entry used this frame at a pattern no visible game
    sprite uses, from `F8h` down. The game's own table is never touched.
  - The character sprites go after the game's sprites in the mode-2
    table, in a fixed order: the game's rotation still decides among its
    own sprites. Only in frames with character sprites are the game
    sprites' patterns marked as taken.
  - X: `TS_SMOOTH` keeps, per E500h slot, the last x step dW and its
    period P, and shows x + dW x min(t, P-1) / P, t frames after the
    step (8.8 fixed point: dW x 256 / P from a table, added each frame). Enemies moving 8 px every 4 frames move 2 px a frame; ones
    fixed to the scenery move 1 px a frame with it. The game's x and y
    (collisions) are unchanged.
  - On a V9958 the mode-1 table at `3B00h`, shown only after a fall back,
    is written one frame in four (`TST_RAW` is patched to skip it).
  - Measured in openMSX, stage 1: no `A0h-AFh` characters left in the
    playfield on MSX2+; 97% of per-frame x steps of these sprites are
    0, ±1 or ±2 px. MSX2 is unchanged (from 28 s to 70 s: 822 game frames,
    820 before). On MSX2+ TS_FRAME takes about 19 ms (15 ms without the
    feature) and `TS_CHOBJ` about 2.7 ms a frame (the original drawing
    1.75 ms); 140 s of stage 1 give 2258 game frames against 2421, about
    7% slower, as more game frames take 4 VBlanks instead of 3. The
    rest is mostly inherent: the four animation drawings have different
    line colours, so colour lines are rewritten about 4 times a frame,
    and the overlay rewrites each used drawing every frame after the
    copy. Not checked: other stages, real V9958 hardware (CMD and HMMM in
    GRAPHIC 3), a real BIOS.
- **Stars.** `p00:52EC` reads a constant `01h` instead of `E242h`. The star
  dot then stays at x=7 and R#18 moves it.
- **Boot.** The cartridge INIT points at header bytes `4004h-400Ch`. They map
  bank 31, whose installer copies the engine to `D000h` and continues at the
  original INIT `4099h`.

Measured in openMSX (C-BIOS MSX2), phase 1 scrolls at about 2.5-2.6 columns
per second. That is the original's speed; the SCREEN 5 renderer below reached
1.6.

`make msx2-game-trad` builds `parodius_msx2_smooth_trad.rom`: the same
port on top of the English translation patch `../parodius.ips` (override
with `MSX2_IPS=`). The IPS is applied to the original ROM first. It changes
the INIT bank setup and loads helpers into RAM at `F40Fh-F8BFh`, away from
the engine at `D000h`. None of its 43 records touch the places the
port patches; the patcher checks those bytes and stops if an IPS changes
them.

### Building

The build needs `pasmo`, Python 3 and GNU make. It also needs your own dump of
the cartridge (RC-759, 128 KiB), which is not distributed here: `parodius.rom`
in the root, as for the listing, else
`../Parodius - Tako Saves Earth (1988)(Konami)(jp)[RC-759].rom`; or name it
with `MSX2_ORIGINAL_ROM=`. `tools/msx2_patch_tiles.py` checks its SHA-256 and
every byte it replaces.

```
make msx2-game        # work/msx2/parodius_msx2_smooth.rom
make msx2-game-trad   # the same on top of ../parodius.ips
```

The engine and its RAM are copied to `D000h` and must end below `E000h`.
The build prints the size of `tilescroll.bin` and stops if it is over
4096 bytes. The output is a 256 KiB Konami SCC ROM (`-romtype KonamiSCC`
in openMSX). It is a patched copy of the game, so it is not distributed
either.

The SCREEN 5 bitmap renderer described below is kept as
`make msx2-game-screen5`. The sections from here to the end describe that
earlier design, not the one above.

## Previous design: SCREEN 5 bitmap renderer

This is the implementation note for a SCREEN 5 port of the original
Parodius stage renderer. The byte-exact disassembly remains the reference for
game rules and the original cartridge layout; this work adds a separate MSX2
renderer rather than changing generated `parodius_pNN.asm` listings.

## First port artifact: stage maps

The original renderer maintains 22 rows of 32 SCREEN 2 character numbers in
RAM at `0xED00`, then uploads them to the name table at `p01:668A`. The map
builder at `p00:51E2` advances `0xE243` in 8-pixel character columns and
rebuilds the column that enters on the right. `tools/mapa.py` reconstructs the
complete nine stage maps from the cartridge data.

`tools/msx2_tiles.py` converts those reconstructed maps into assets for the
SCREEN 5 renderer:

- `tiles.bin`: one 32 KiB page-2 bitmap, arranged as a 16x16 grid of 16x16
  4bpp tiles; ID 255 is reserved as a black fill tile;
- `map.bin`: one byte per 16x16 map cell, row-major;
- `palette.bin`: the 16-color V9938 palette corresponding to the original
  TMS9918 colors, encoded as `RRR0BBB0` followed by `00000GGG` per V9938
  palette-port format;
- `manifest.json`: source dimensions and tile counts.

Each phase fits its own 256-slot tile bank. The union across phases has 804
distinct tiles, so the current design loads that phase's atlas on stage entry
instead of expecting all nine atlases to fit in one VDP page. Their tile counts
and map widths (each map is 176 pixels, or 11 tile rows) are:

| Stage | Width (tiles) | Unique tiles |
|---:|---:|---:|
| 1 | 144 | 121 |
| 2 | 208 | 102 |
| 3 | 176 | 88 |
| 4 | 160 | 83 |
| 5 | 160 | 62 |
| 6 | 208 | 191 |
| 7 | 128 | 69 |
| 8 | 176 | 162 |
| 9 | 224 | 132 |

Generate all nine per-stage asset sets from the repository root with:

```sh
make msx2-assets
```

The assets are written to `work/msx2/stages/faseN/`. Each phase uses its own
atlas because the combined tile bank exceeds SCREEN 5's 256-tile capacity.
The target also writes a `tiles.rle` file for each atlas. The nine compressed
atlases total 96,337 bytes; the nine maps total 17,424 bytes, and all phases
use the same 32-byte palette. Phase 6 is the largest compressed atlas at
20,515 bytes, so a cartridge loader must stream assets across mapper banks.
`tools/msx2_pack_stages.py` now lays those streams into a 128 KiB extension
image for banks 16 through 31 and generates `stage_catalog.inc` plus a JSON
layout manifest. The assets occupy 113,793 bytes, ending in bank 29; banks 30
and 31 remain free for loader code. The image is an asset extension, not yet a
bootable patched game ROM.

The outputs go under ignored `work/`; generated graphics are not added to the
disassembly repository. The complete static atlas for the active phase fits
in VDP page 2, so scrolling only needs to copy cells entering the work page.
Animated scenery still needs explicit tile updates. The compressed background
set fits within 128 KiB before adding actors, HUD, audio or other game code.

`msx2-port/hscroll.asm` has Parodius-specific `HS_PARA_STAGE_INIT`,
`HS_PARA_CAMERA`, `HSB_CELL`, and a game IRQ bridge. The bridge distinguishes
VBlank from the raster interrupt, applies the renderer's VBlank updates,
chains the original `H.KEYI` handler for timer/audio/game logic. The phase's
main-loop render slot at `p01:67B1` calls the camera and tile builder after the
original game has updated `E243/E242` and built its actor attribute list at
`EB00`; the raster interrupt can then cut off copying before active display.
The patched `L_518C` phase setup maps the extension loader at `6000h`. That
loader selects SCREEN 5, loads the requested stage assets, copies the renderer
to `D000h`, and enters `HS_GAME_STAGE_READY` at `D003h`. Before `CHGMOD 5`, it
saves the game's sprite patterns from `1800h` and relocates them to the page-3
sprite table at `1F000h`; this keeps sprite patterns and the mask pattern out
of the SCREEN 5 bitmap pages. Stage setup derives
`MAPW` from the
original phase bounds, primes the two pages, then the camera bridge combines
the original 8-pixel scroll with the `0xE242` frame phase. The cell copier uses
the map IDs and page-2 bitmap coordinates emitted by this converter. After
camera calculation, the main loop must call `HS_MASKS` when `MSKDRT` is set,
before `HS_BUILD`; this updates the RAM shadow before the next VBlank uploads
the full SAT. Page swaps mark masks dirty because `d` wraps from one edge to
the other. A requested page change is marked pending until VBlank writes R#2;
`HS_BUILD` stays idle during that interval so it cannot draw on the page still
being displayed. `CAMX` also remains at the last applied camera position while
the next page is unavailable, preserving `d = CAMX - 16*PBASE` in the main
loop. Each physical page has a 192-cell tile-ID cache and validity array;
stage setup clears validity, and the builder skips HMMM for unchanged cells.

## Runnable renderer proof of concept

`msx2-port/stage_loader_test_rom.asm` packages the renderer with the banked
stage loader in a standalone 256 KiB Konami SCC cartridge. It loads phase 1's
map, compressed atlas, and palette from extension banks, renders two SCREEN 5
pages, and advances the original camera phase. From the repository root, with
`make`, Python 3, and Pasmo on `PATH`, run:

```sh
make msx2-loader-demo
```

Then load `work/msx2/stage_loader_test.rom` in openMSX with an MSX2 or MSX2+
machine. The build reconstructs and packs all phase assets under ignored
`work/` before assembling the loader and cartridge. The openMSX C-BIOS MSX2 JP
run displays the phase-1 star field and terrain, and the VDP display-page
register alternates between the two rendered pages. The demo uses the BIOS
`ENASLT` call to expose the cartridge in page 2, delays raster interrupts until
both pages are built, and clamps the camera to the map's final legal viewport.
The phase-1 test driver now also freezes its synthetic camera source at the
final viewport, so the end state remains visible for inspection. In openMSX,
the VDP page register (`R#2=$3F`) and horizontal scroll register (`R#18=$08`)
remained stable across observations 20 seconds apart at the end of the run.
This confirms stable page selection and zero in-page offset in the standalone
test; the camera RAM values and integrated game path still need validation.

The standalone test ROM validates the renderer and loader, but does not
validate the patched game. The patched SCREEN 5 game is produced with
`make msx2-game-screen5` and written to `work/msx2/parodius_msx2_screen5.rom`. It keeps
the original game IRQ handler in the chain so timer, audio, input, collision,
and stage state remain owned by the original code. The production bridge has
not yet completed a boot and gameplay run in openMSX or on V9938 hardware.

## Runtime geometry to preserve

The source stage maps are 176 pixels tall: 22 original character rows. The
original two-row status area is separate. The screen-5 scroll renderer needs
to keep the status area readable while R#18 shifts the playfield, so the status
bar must be redrawn or placed in an overlay that does not inherit the playfield
offset.

The game uses a 32-entry sprite attribute table and rotates the order to reduce
flicker. The two-edge seam mask method consumes 24 entries. A SCREEN 5 port
must budget the remaining 8 entries against the original actors and shots, or
draw some game objects into the bitmap page. The V9938's larger per-line sprite
limit does not remove the 32-entry table limit.

The camera source is already suitable for pixel interpolation: `0xE243` is
the coarse scroll in 8-pixel units, while `0xE242` is the rotating frame phase
that decides when the next coarse column is committed. The MSX2 renderer can
apply the corresponding signed subpixel offset through R#18 each VBlank and
commit the next 8-pixel map column when the phase wraps. Both page contents and
the sprite coordinates must use the same camera phase so the boundary swap is
invisible.

## Integration limits and remaining work

1. The original status bar and score/lives HUD upload paths are currently
   suppressed to prevent SCREEN 2 data from corrupting SCREEN 5. The legacy
   software-sprite renderer and scenery/tile animation uploads are also
   bypassed during gameplay; a fixed HUD overlay and SCREEN 5 versions of
   those visual effects still need conversion.
2. The renderer converts at most eight original actors into remaining sprite
   slots after reserving 24 entries for seam masks. Busy scenes can exceed
   this budget; projectiles and additional actors need a bitmap path or a
   different mask strategy.
3. Verify first-stage boot, repeated phase setup, scrolling boundaries,
   sprite colors/coordinates, and all nine stages in openMSX, then validate on
   V9938 hardware.

The patched ROM now connects the production loader and renderer to the
original phase setup path. The build compiles and patches the ROM, but the
current limitations above mean it still needs emulator gameplay validation
before it can be treated as a playable release.

The tile converter deliberately stops at 256 unique tiles. If a future stage
asset exceeds that limit, it reports the first overflow rather than emitting
invalid map indices; the runtime design must then use a smaller streaming
cache.
