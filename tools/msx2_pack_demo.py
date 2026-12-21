#!/usr/bin/env python3
"""Pack the SCREEN 5 atlas with the tiny PackBits format used by the demo ROM."""

from __future__ import annotations

import argparse
from pathlib import Path


def encode(data: bytes) -> bytes:
    """Encode runs of 2..128 equal bytes and literal packets of 1..128 bytes.

    Token bit 7 set: repeat the following byte (token & 0x7f) + 1 times.
    Token bit 7 clear: copy the following token + 1 literal bytes.
    """
    out = bytearray()
    pos = 0
    while pos < len(data):
        run_end = pos + 1
        while run_end < len(data) and data[run_end] == data[pos] and run_end - pos < 128:
            run_end += 1
        if run_end - pos >= 3:
            count = run_end - pos
            out.extend((0x80 | (count - 1), data[pos]))
            pos = run_end
            continue

        start = pos
        pos = run_end
        while pos < len(data) and pos - start < 128:
            run_end = pos + 1
            while run_end < len(data) and data[run_end] == data[pos] and run_end - pos < 128:
                run_end += 1
            if run_end - pos >= 3:
                break
            pos = min(run_end, start + 128)
        count = pos - start
        out.append(count - 1)
        out.extend(data[start:pos])
    return bytes(out)


def decode(data: bytes) -> bytes:
    out = bytearray()
    pos = 0
    while pos < len(data):
        token = data[pos]
        pos += 1
        count = (token & 0x7F) + 1
        if token & 0x80:
            if pos >= len(data):
                raise ValueError("truncated run packet")
            out.extend(bytes((data[pos],)) * count)
            pos += 1
        else:
            if pos + count > len(data):
                raise ValueError("truncated literal packet")
            out.extend(data[pos : pos + count])
            pos += count
    return bytes(out)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("atlas", type=Path, help="32 KiB SCREEN 5 tiles.bin")
    parser.add_argument("output", type=Path, help="compressed output file")
    args = parser.parse_args()

    source = args.atlas.read_bytes()
    if len(source) != 32768:
        raise SystemExit(f"expected 32768-byte atlas, got {len(source)}")
    packed = encode(source)
    if decode(packed) != source:
        raise SystemExit("internal error: PackBits round-trip differs")
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_bytes(packed)
    print(f"{len(source)} -> {len(packed)} bytes ({len(packed) / len(source):.1%})")


if __name__ == "__main__":
    main()
