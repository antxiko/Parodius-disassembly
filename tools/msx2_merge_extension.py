#!/usr/bin/env python3
"""Place the stage loader and SCREEN 5 helper in reserved banks 30 and 31."""
from __future__ import annotations

import argparse
from pathlib import Path


BANK_SIZE = 0x2000
FIRST_BANK = 16
BANK_COUNT = 16
LOADER_BANK = 30
HELPER_BANK = 31
IMAGE_SIZE = BANK_SIZE * BANK_COUNT
LOADER_OFFSET = (LOADER_BANK - FIRST_BANK) * BANK_SIZE
HELPER_OFFSET = (HELPER_BANK - FIRST_BANK) * BANK_SIZE


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("asset_image", type=Path, help="128 KiB bank image from msx2_pack_stages.py")
    parser.add_argument("loader", type=Path, help="8 KiB bank assembled at 0x6000")
    parser.add_argument("helper", type=Path, help="8 KiB helper bank assembled at 0xA000")
    parser.add_argument("output", type=Path, help="128 KiB merged extension image")
    args = parser.parse_args()

    image = bytearray(args.asset_image.read_bytes())
    loader = args.loader.read_bytes()
    helper = args.helper.read_bytes()
    if len(image) != IMAGE_SIZE:
        raise SystemExit(f"expected a {IMAGE_SIZE}-byte extension image, got {len(image)}")
    if len(loader) > BANK_SIZE:
        raise SystemExit(f"stage loader exceeds one bank: {len(loader)} bytes")
    if len(helper) != BANK_SIZE:
        raise SystemExit(f"expected an {BANK_SIZE}-byte helper bank, got {len(helper)}")
    if any(byte != 0xFF for byte in image[LOADER_OFFSET : LOADER_OFFSET + BANK_SIZE]):
        raise SystemExit("bank 30 is not empty; refusing to overwrite packed assets")
    if any(byte != 0xFF for byte in image[HELPER_OFFSET : HELPER_OFFSET + BANK_SIZE]):
        raise SystemExit("bank 31 is not empty; refusing to overwrite packed assets")

    image[LOADER_OFFSET : LOADER_OFFSET + len(loader)] = loader
    image[HELPER_OFFSET : HELPER_OFFSET + BANK_SIZE] = helper
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_bytes(image)
    print(f"placed {len(loader)} loader bytes in bank {LOADER_BANK} and {len(helper)} helper bytes in bank {HELPER_BANK}")


if __name__ == "__main__":
    main()
