#!/usr/bin/env python3
"""Build a blank 256 KiB cartridge harness for testing the stage loader."""
from __future__ import annotations

import argparse
from pathlib import Path


BANK_SIZE = 0x2000
BASE_BANKS = 16
EXTENSION_SIZE = 16 * BANK_SIZE


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bank0", type=Path, help="8 KiB boot bank assembled at 0x4000")
    parser.add_argument("extension", type=Path, help="128 KiB extension image with loader")
    parser.add_argument("output", type=Path, help="256 KiB openMSX test cartridge")
    args = parser.parse_args()

    first_bank = args.bank0.read_bytes()
    extension = args.extension.read_bytes()
    if len(first_bank) != BANK_SIZE:
        raise SystemExit(f"expected an {BANK_SIZE}-byte boot bank, got {len(first_bank)}")
    if len(extension) != EXTENSION_SIZE:
        raise SystemExit(f"expected a {EXTENSION_SIZE}-byte extension, got {len(extension)}")
    base = first_bank + bytes([0xFF]) * ((BASE_BANKS - 1) * BANK_SIZE)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_bytes(base + extension)
    print(f"built {BASE_BANKS * BANK_SIZE + len(extension)}-byte 32-bank loader test ROM")


if __name__ == "__main__":
    main()
