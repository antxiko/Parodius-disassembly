#!/usr/bin/env python3
"""Build the MSX2 smooth-scroll Parodius ROM (tile mode, msx2-port/tilescroll.asm).

The original 128 KiB RC-759 ROM keeps all its code and VRAM layout; four
small patches hand the playfield and sprite uploads to the engine that the
installer in bank 31 copies to D000h.  The result is a 256 KiB Konami SCC
ROM (banks 16-30 empty)."""
from __future__ import annotations

import argparse
import hashlib
from pathlib import Path

BANK = 0x2000
EXPECTED_SHA = "52fe4700c10f91167a5d2f0596772d1081e8d4d5b529c732b907c15b31170511"
INSTALLER_BANK = 31


def patch(image: bytearray, offset: int, old: bytes, new: bytes, what: str) -> None:
    if image[offset : offset + len(old)] != old:
        raise SystemExit(f"{what}: unexpected bytes at ROM offset {offset:05X}")
    image[offset : offset + len(new)] = new


def apply_ips(image: bytearray, ips: bytes) -> int:
    """Apply an IPS patch in place; return the number of records."""
    if ips[:5] != b"PATCH":
        raise SystemExit("not an IPS file")
    i, records = 5, 0
    while ips[i : i + 3] != b"EOF":
        if i + 5 > len(ips):
            raise SystemExit("truncated IPS file")
        offset = int.from_bytes(ips[i : i + 3], "big")
        size = int.from_bytes(ips[i + 3 : i + 5], "big")
        i += 5
        if size == 0:  # RLE record: 2-byte count, 1-byte value
            size = int.from_bytes(ips[i : i + 2], "big")
            data = ips[i + 2 : i + 3] * size
            i += 3
        else:
            data = ips[i : i + size]
            i += size
        if offset + size > len(image):
            raise SystemExit(f"IPS record at {offset:05X} goes past the ROM")
        image[offset : offset + size] = data
        records += 1
    return records


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("original", type=Path, help="original 128 KiB RC-759 ROM")
    parser.add_argument("bank", type=Path, help="8 KiB tilescroll_bank.bin (org 6000h)")
    parser.add_argument("output", type=Path, help="patched 256 KiB ROM")
    parser.add_argument("--ips", type=Path,
                        help="IPS patch for the original ROM (e.g. a translation), "
                             "applied before the smooth-scroll patches")
    args = parser.parse_args()

    original = args.original.read_bytes()
    if hashlib.sha256(original).hexdigest() != EXPECTED_SHA:
        raise SystemExit("unexpected original ROM (RC-759 SHA-256 mismatch)")
    bank = args.bank.read_bytes()
    if len(bank) != BANK:
        raise SystemExit(f"expected an {BANK}-byte installer bank, got {len(bank)}")

    base = bytearray(original)
    if args.ips:
        # The smooth-scroll patches below check the bytes they replace, so
        # an IPS that touches the same places stops the build.
        records = apply_ips(base, args.ips.read_bytes())
        print(f"applied {records} IPS records from {args.ips.name}")
    image = base + bytearray(b"\xFF" * (16 * BANK))
    p00, p01 = 0, BANK
    # Cartridge INIT 4099h -> 4004h: DI, map bank 31 at 6000h, jump to it.
    patch(image, 0x0002, bytes((0x99, 0x40)), bytes((0x04, 0x40)), "INIT address")
    patch(image, 0x0004, bytes(9),
          bytes((0xF3, 0x3E, INSTALLER_BANK, 0x32, 0x00, 0x70, 0xC3, 0x00, 0x60)),
          "header reserved bytes")
    # p01:67B1 CALL L_664A (playfield to 3800h) -> CALL D003h TS_FRAME.
    patch(image, p01 + 0x07B1, bytes((0xCD, 0x4A, 0x66)), bytes((0xCD, 0x03, 0xD0)),
          "main-loop playfield upload")
    # p01:6717 CALL L_660F (sprites to 3B00h) -> CALL D006h TS_KEEP; TS_FRAME
    # uploads the sprites with the playfield.
    patch(image, p01 + 0x0717, bytes((0xCD, 0x0F, 0x66)), bytes((0xCD, 0x06, 0xD0)),
          "main-loop sprite upload")
    # p00:52EC LD A,(E242h) -> LD A,01h: the star pattern stops imitating the
    # scroll inside its character; R#18 now moves it.
    patch(image, p00 + 0x12EC, bytes((0x3A, 0x42, 0xE2)), bytes((0x3E, 0x01, 0x00)),
          "star pattern")
    # Character objects at the nearest column for the scroll phase
    # (tilescroll.asm TS_CELL): p00:5168 -> JP D009h, and the window that
    # draws them, p01:67A5 CALL 8049h -> D00Ch ... p01:67C0 CALL 5AE0h -> D00Fh.
    patch(image, p00 + 0x1168, bytes((0x7D, 0x1F, 0x1F)), bytes((0xC3, 0x09, 0xD0)),
          "playfield-cell routine")
    patch(image, p01 + 0x07A5, bytes((0xCD, 0x49, 0x80)), bytes((0xCD, 0x0C, 0xD0)),
          "character-object draw start")
    patch(image, p01 + 0x07C0, bytes((0xCD, 0xE0, 0x5A)), bytes((0xCD, 0x0F, 0xD0)),
          "character-object draw end")
    # Sprite enemies that go with the scenery: x - phase in the sprite
    # table (tilescroll.asm TS_GNDX): p00:5EDE LD A,(IX+06h) -> CALL D012h.
    patch(image, p00 + 0x1EDE, bytes((0xDD, 0x7E, 0x06)), bytes((0xCD, 0x12, 0xD0)),
          "enemy sprite x")
    # Character enemies as sprites on V9958 (tilescroll.asm TS_CHOBJ):
    # p00:5ECC CALL L_5EF0 -> CALL D015h.
    patch(image, p00 + 0x1ECC, bytes((0xCD, 0xF0, 0x5E)), bytes((0xCD, 0x15, 0xD0)),
          "character enemy draw")
    # ... and the slots they go to: p00:5EA7 LD DE,EB28h -> CALL D018h.
    patch(image, p00 + 0x1EA7, bytes((0x11, 0x28, 0xEB)), bytes((0xCD, 0x18, 0xD0)),
          "enemy sprite slots")
    image[INSTALLER_BANK * BANK : (INSTALLER_BANK + 1) * BANK] = bank

    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_bytes(image)
    print(f"built {len(image)}-byte tile-mode smooth-scroll ROM")


if __name__ == "__main__":
    main()
