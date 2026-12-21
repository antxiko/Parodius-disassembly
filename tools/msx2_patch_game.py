#!/usr/bin/env python3
"""Append the MSX2 extension and patch the original stage graphics hooks."""
from __future__ import annotations

import hashlib
import argparse
from pathlib import Path

BANK = 0x2000
BASE_SIZE = 16 * BANK
EXT_SIZE = 16 * BANK
EXPECTED_SHA = "52fe4700c10f91167a5d2f0596772d1081e8d4d5b529c732b907c15b31170511"
STAGE_HOOK_OFFSET = 0x118C
STAGE_HOOK_SIZE = 0x4D
STAGE_HOOK = bytes((
    0xF3,                         # DI
    0x3A, 0xF1, 0xF0,             # LD A,(F0F1): save 6000h bank
    0xF5,                         # PUSH AF
    0x3E, 0x1E,                   # LD A,30
    0x32, 0x00, 0x70,             # map loader at 6000h
    0x32, 0xF1, 0xF0,             # update mapper shadow
    0x3A, 0x41, 0xE2,             # LD A,(E241): selected phase
    0xCD, 0x03, 0x60,             # CALL 6003: SL_GAME_STAGE_START
    0xF1,                         # POP AF
    0x32, 0x00, 0x70,             # restore 6000h bank
    0x32, 0xF1, 0xF0,             # restore its shadow
    0xFB,                         # EI
    0xC9,                         # RET
))
FRAME_HOOK_OFFSET = BANK + (0x67B1 - 0x6000)
# Replace only CALL L_664A (the ED00h playfield upload to the mode-2 name
# table).  The calls after it must still run: 8401/80AE/7031/8E06 put back
# the playfield under the pieces, shots, objects and 2x2-character enemies
# drawn into ED00h for this frame.  Skipping them left those characters in
# the playfield, where the scenery collision (p02:82EB) killed the player.
FRAME_HOOK = bytes((
    0xCD, 0x06, 0xD0,             # CALL D006 instead of CALL L_664A
))

# Character objects (msx2-port/hscroll.asm HS_OVERLAY).  p00:5168 turns a
# pixel position into its ED00h playfield cell for every routine that draws
# enemies, pieces, shots and objects as characters.  It now jumps to a copy
# of itself in the free tail of the L_518C slot, which also reports the cell
# to the renderer (D00Ch) while the renderer's flag at D012h holds A5h,5Ah.
# p01:67A5 (CALL 8049h, first of the frame's character draws) sets the flag
# through D00Fh; HS_GAME_FRAME at 67B1 clears it.
CELL_OFFSET = 0x5168 - 0x4000
CELL_BODY = bytes((0x7D, 0x1F, 0x1F, 0x1F, 0x1F, 0xCB, 0x1C, 0x1F, 0xCB, 0x1C,
                   0x1F, 0xCB, 0x1C, 0x6C, 0xE6, 0x03, 0xC6, 0xED, 0x67))
CELL_WRAPPER_TAIL = bytes((
    0x3A, 0x12, 0xD0,             # LD A,(D012)
    0xFE, 0xA5,                   # CP A5h
    0x20, 0x0A,                   # JR NZ,done
    0x3A, 0x13, 0xD0,             # LD A,(D013)
    0xFE, 0x5A,                   # CP 5Ah
    0x20, 0x03,                   # JR NZ,done
    0xCD, 0x0C, 0xD0,             # CALL D00C: HS_CELLREC
    0x7C,                         # done: LD A,H (as the original returns)
    0xC9,                         # RET
))
OBJECT_HOOK_OFFSET = BANK + (0x67A5 - 0x6000)
# HUD state in RAM below the renderer (msx2-port/stage_loader.asm SL_HUD).
HUD_COL = 0xCFB0                   # sign colour byte (A0h, F4h or A4h)
HUD_SIGN = 0xCFB1                  # sign number for the table at p09:AF42


def patch_ret(image: bytearray, offset: int, label: str) -> None:
    if image[offset] in (0xC9, 0xC3):
        raise ValueError(f"{label} already appears patched at ROM offset {offset:04X}")
    image[offset] = 0xC9


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("original", type=Path, help="original 128 KiB RC-759 ROM")
    parser.add_argument("extension", type=Path, help="merged 128 KiB extension image")
    parser.add_argument("output", type=Path, help="patched 256 KiB game ROM")
    args = parser.parse_args()

    original = args.original.read_bytes()
    extension = args.extension.read_bytes()
    if len(original) != BASE_SIZE:
        raise SystemExit(f"expected a {BASE_SIZE}-byte original ROM, got {len(original)}")
    if len(extension) != EXT_SIZE:
        raise SystemExit(f"expected a {EXT_SIZE}-byte extension image, got {len(extension)}")
    digest = hashlib.sha256(original).hexdigest()
    if digest != EXPECTED_SHA:
        raise SystemExit(f"unexpected original ROM SHA-256: {digest}")
    if original[:2] != b"AB":
        raise SystemExit("original cartridge header is not AB")

    image = bytearray(original + extension)
    if len(STAGE_HOOK) > STAGE_HOOK_SIZE:
        raise SystemExit("stage hook does not fit the original L_518C routine")
    if image[CELL_OFFSET : CELL_OFFSET + len(CELL_BODY) + 1] != CELL_BODY + bytes((0xC9,)):
        raise ValueError("p00:5168 is not the expected playfield-cell routine")
    wrapper = CELL_BODY + CELL_WRAPPER_TAIL
    if len(STAGE_HOOK) + len(wrapper) > STAGE_HOOK_SIZE:
        raise SystemExit("cell wrapper does not fit after the stage hook")
    wrapper_addr = 0x4000 + STAGE_HOOK_OFFSET + len(STAGE_HOOK)
    image[STAGE_HOOK_OFFSET : STAGE_HOOK_OFFSET + STAGE_HOOK_SIZE] = (
        STAGE_HOOK + wrapper + bytes(STAGE_HOOK_SIZE - len(STAGE_HOOK) - len(wrapper))
    )
    image[CELL_OFFSET : CELL_OFFSET + 3] = bytes((0xC3, wrapper_addr & 0xFF, wrapper_addr >> 8))
    if image[OBJECT_HOOK_OFFSET : OBJECT_HOOK_OFFSET + 3] != bytes((0xCD, 0x49, 0x80)):
        raise ValueError("p01:67A5 is not CALL 8049h")
    image[OBJECT_HOOK_OFFSET : OBJECT_HOOK_OFFSET + 3] = bytes((0xCD, 0x0F, 0xD0))

    # These entry points are legacy mode-1 VRAM renderers/animation uploads.
    # Game state, actor movement, collision, spawn tables, input and sound
    # run elsewhere and remain enabled. SCREEN 5 owns visible terrain and the
    # converted hardware-sprite table; the old HUD remains suppressed until
    # SL_HUD redraws it from RAM in a fixed SCREEN 5 band.
    p00 = 0
    p01 = BANK
    patch_ret(image, p00 + (0x52D3 - 0x4000), "legacy VRAM scenery animation")
    patch_ret(image, p00 + (0x5A49 - 0x4000), "legacy character-tile animation")
    patch_ret(image, p00 + (0x50EA - 0x4000), "legacy score/lives HUD")
    patch_ret(image, p00 + (0x5127 - 0x4000), "legacy lives HUD")
    patch_ret(image, p01 + (0x664A - 0x6000), "legacy special-stage scenery upload")
    patch_ret(image, p01 + (0x660F - 0x6000), "legacy sprite SAT upload")
    patch_ret(image, p01 + (0x668A - 0x6000), "legacy playfield upload")
    # Status bar and effect sign (msx2-port/stage_loader.asm SL_HUD draws the
    # HUD band).  The three sign-colour entry points only record their colour
    # in HUD_COL; the bar is recomputed from E24D/E250 by SL_HUD, so its
    # VRAM writes go; the sign number chosen by L_6586 goes to HUD_SIGN.
    hud_block = 0x6542
    expect = bytes.fromhex(
        "21e0110140003ea0cd56001837"      # 6542: FILVRM A0h, JR 6586
        "21e0110140003ef4cd5600182a"      # 654F: FILVRM F4h, JR 6586
        "21e0110140003ea4cd5600"          # 655C: FILVRM A4h
        "21d43acd1a4f06083e3cd9ed793cd910f9"  # 6567: names 3Ch..43h at 3AD4h
        "21c13acd1a4fcdc965"              # 6578: bar at 3AC1h
    )
    at = p01 + (hud_block - 0x6000)
    if image[at : at + len(expect)] != expect:
        raise ValueError("p01:6542..6580 is not the expected power-up bar code")
    code = bytearray(len(expect))
    def put(addr: int, data: bytes) -> None:
        code[addr - hud_block : addr - hud_block + len(data)] = data
    lo, hi = HUD_COL & 0xFF, HUD_COL >> 8
    put(0x6542, bytes((0x3E, 0xA0, 0x32, lo, hi, 0x18, 0x6586 - 0x6549)))
    put(0x654F, bytes((0x3E, 0xF4, 0x32, lo, hi, 0x18, 0x6586 - 0x6556)))
    put(0x655C, bytes((0x3E, 0xA4, 0x32, lo, hi, 0x18, 0x6581 - 0x6563)))
    put(0x6578, bytes((0x18, 0x6581 - 0x657A)))  # bar: only the sign remains
    image[at : at + len(code)] = code
    sign = p01 + (0x65A7 - 0x6000)
    if image[sign : sign + 4] != bytes((0x21, 0xE0, 0x31, 0xF5)):
        raise ValueError("p01:65A7 is not the effect-sign upload")
    image[sign : sign + 4] = bytes((0x32, HUD_SIGN & 0xFF, HUD_SIGN >> 8, 0xC9))
    # Effect timer: its digit is drawn by SL_HUD; drop the FILVRM at 3ADDh
    # but keep the jump to L_654F, which records the sign colour F4h.
    clear = p01 + (0x6A12 - 0x6000)
    if image[clear : clear + 3] != bytes((0xCD, 0x56, 0x00)):
        raise ValueError("p01:6A12 is not CALL FILVRM")
    image[clear : clear + 3] = bytes(3)
    timer_digit = p01 + (0x69F8 - 0x6000)
    if image[timer_digit : timer_digit + 3] != bytes((0xC2, 0x41, 0x51)):
        raise ValueError("effect-timer digit jump at p01:69F8 is not JP NZ,5141h")
    image[timer_digit : timer_digit + 3] = bytes((0xC0, 0x00, 0x00))  # RET NZ
    if image[FRAME_HOOK_OFFSET : FRAME_HOOK_OFFSET + len(FRAME_HOOK)] != bytes((0xCD, 0x4A, 0x66)):
        raise ValueError("main-loop renderer hook at p01:67B1 is not CALL L_664A")
    image[FRAME_HOOK_OFFSET : FRAME_HOOK_OFFSET + len(FRAME_HOOK)] = FRAME_HOOK

    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_bytes(image)
    print(f"built patched {len(image)}-byte game ROM from verified RC-759 source")
    print("patched phase setup and replaced the legacy scenery draw slot")


if __name__ == "__main__":
    main()
