#!/usr/bin/env python3
"""Convert a reconstructed Parodius map PNG into SCREEN 5 tile assets.

The source images are emitted by tools/mapa.py at 8 pixels per original
SCREEN 2 character.  This packs each 2x2 character block into one 16x16
SCREEN 5 tile, deduplicates the tiles, and writes a 256-tile page-2 bank,
a byte-per-cell map, and the corresponding V9938 palette.

Usage: python tools/msx2_tiles.py docs/imagenes/mapa_fase1.png output-dir

The tool uses only Python's standard library.  It intentionally fails when
the map needs more than 255 unique tiles: tile 255 is reserved as blank.
The runtime renderer uses a
streaming tile cache, so silently truncating IDs would corrupt the map.
"""
from __future__ import annotations

import argparse
from functools import lru_cache
import json
import struct
import zlib
from pathlib import Path


TMS_PALETTE = (
    (0, 0, 0), (0, 0, 0), (33, 200, 66), (94, 220, 120),
    (84, 85, 237), (125, 118, 252), (212, 82, 77), (66, 235, 245),
    (252, 85, 84), (255, 121, 120), (212, 193, 84), (230, 206, 128),
    (33, 176, 59), (201, 91, 186), (204, 204, 204), (255, 255, 255),
)


def read_png(path: Path) -> tuple[int, int, bytes]:
    """Read non-interlaced 8-bit RGB/RGBA PNG data without third-party libs."""
    data = path.read_bytes()
    if data[:8] != b"\x89PNG\r\n\x1a\n":
        raise ValueError(f"not a PNG: {path}")
    pos, compressed = 8, bytearray()
    width = height = bit_depth = color_type = interlace = None
    while pos < len(data):
        size = struct.unpack_from(">I", data, pos)[0]
        kind = data[pos + 4:pos + 8]
        chunk = data[pos + 8:pos + 8 + size]
        pos += 12 + size
        if kind == b"IHDR":
            width, height, bit_depth, color_type, _compression, _filter, interlace = struct.unpack(
                ">IIBBBBB", chunk
            )
        elif kind == b"IDAT":
            compressed.extend(chunk)
        elif kind == b"IEND":
            break
    if bit_depth != 8 or color_type not in (2, 6) or interlace != 0:
        raise ValueError("expected a non-interlaced 8-bit RGB or RGBA PNG")
    bpp = 3 if color_type == 2 else 4
    stride = width * bpp
    raw = zlib.decompress(compressed)
    if len(raw) != height * (stride + 1):
        raise ValueError("invalid PNG scanline data")
    pixels = bytearray(height * stride)
    src = dst = 0
    previous = bytearray(stride)
    for _y in range(height):
        method = raw[src]
        src += 1
        row = bytearray(raw[src:src + stride])
        src += stride
        if method == 1:
            for i in range(bpp, stride):
                row[i] = (row[i] + row[i - bpp]) & 255
        elif method == 2:
            for i in range(stride):
                row[i] = (row[i] + previous[i]) & 255
        elif method == 3:
            for i in range(stride):
                left = row[i - bpp] if i >= bpp else 0
                row[i] = (row[i] + ((left + previous[i]) >> 1)) & 255
        elif method == 4:
            for i in range(stride):
                left = row[i - bpp] if i >= bpp else 0
                up = previous[i]
                upper_left = previous[i - bpp] if i >= bpp else 0
                p = left + up - upper_left
                pa, pb, pc = abs(p - left), abs(p - up), abs(p - upper_left)
                predictor = left if pa <= pb and pa <= pc else up if pb <= pc else upper_left
                row[i] = (row[i] + predictor) & 255
        elif method != 0:
            raise ValueError(f"unsupported PNG filter {method}")
        pixels[dst:dst + stride] = row
        dst += stride
        previous = row
    if bpp == 4:
        rgb = bytearray(width * height * 3)
        out = 0
        for i in range(0, len(pixels), 4):
            rgb[out:out + 3] = pixels[i:i + 3]
            out += 3
        pixels = rgb
    return width, height, bytes(pixels)


@lru_cache(maxsize=256)
def nearest_tms_color(rgb: tuple[int, int, int]) -> int:
    return min(range(16), key=lambda i: sum((rgb[k] - TMS_PALETTE[i][k]) ** 2 for k in range(3)))


def v9938_palette() -> bytes:
    result = bytearray()
    for red, green, blue in TMS_PALETTE:
        r = round(red * 7 / 255)
        g = round(green * 7 / 255)
        b = round(blue * 7 / 255)
        # V9938 palette port order is 0RRR0BBB (red in bits 6..4, blue in
        # bits 2..0), then 00000GGG.  Shifting one bit further (RRR0BBB0)
        # doubles blue and drops red's top bit, which made every colour wrong.
        result.extend(((r << 4) | b, g))
    return bytes(result)


def encode_tile(indices: list[int], width: int, height: int, tx: int, ty: int) -> bytes:
    out = bytearray(128)
    p = 0
    for y in range(16):
        sy = ty * 16 + y
        for x in range(0, 16, 2):
            values = []
            for sx in (tx * 16 + x, tx * 16 + x + 1):
                values.append(indices[sy * width + sx] if sx < width and sy < height else 1)
            out[p] = (values[0] << 4) | values[1]
            p += 1
    return bytes(out)


def store_screen5_tile(atlas: bytearray, tile_id: int, tile: bytes) -> None:
    """Place a 16x16 tile into the row-major 256x256 SCREEN 5 bitmap page."""
    tile_x, tile_y = tile_id & 15, tile_id >> 4
    for y in range(16):
        dst = (tile_y * 16 + y) * 128 + tile_x * 8
        atlas[dst:dst + 8] = tile[y * 8:(y + 1) * 8]


def store_blank_tile(atlas: bytearray) -> None:
    """Reserve tile 255 as opaque black (palette entry 1), not transparent 0."""
    store_screen5_tile(atlas, 255, bytes([0x11]) * 128)


# A star is characters 0x24/0x25 (colour F0h: white on black).  Every frame
# the game writes its one-hot frame phase E242 into line 2 (0x24) or 3
# (0x25) of the pattern (p00:52D3), so the single white dot walks one pixel
# left per frame inside its cell while the name table scrolls 8 pixels each
# 8 frames: a dot that scrolls smoothly with the screen.  With SCREEN 5's
# smooth scroll that is a fixed white pixel at x=7 of its cell (phase 0).
# tools/mapa.py paints it at x=4; move it there.
STAR_WHITE = 15
STAR_X = 7


def star_dots(pixels: list[int], width: int, height: int) -> int:
    """Move the map PNG's isolated star pixels to where the game shows them."""
    found = 0
    for y in range(height):
        if y % 8 not in (2, 3):
            continue
        for x in range(4, width, 8):
            if pixels[y * width + x] != STAR_WHITE:
                continue
            around = [pixels[yy * width + xx]
                      for yy in range(max(0, y - 1), min(height, y + 2))
                      for xx in range(x - 4, min(width, x + 4))
                      if (xx, yy) != (x, y)]
            if any(c > 1 for c in around):
                continue            # part of the scenery, not a lone star
            pixels[y * width + x] = pixels[y * width + x - 1]
            pixels[y * width + x - 4 + STAR_X] = STAR_WHITE
            found += 1
    return found


# Star tiles for the scroll columns the game draws before a phase's route
# (p00:52AF): each 8-pixel column holds one star on its row's line 2 (char
# 0x24) or 3 (char 0x25).  In a 16x16 tile a column's star can only sit at
# y=3 (row byte c odd) or y=10 (c even), so with kL, kR in {0: none, 1: y=3,
# 2: y=10} the eight tiles kL*3+kR = 1..8 are IDs STAR_FIRST..254.  The
# renderer picks them at run time from the ROM table p00:5341; keep
# STAR_FIRST in step with HS_STAR_FIRST in msx2-port/hscroll.asm.
STAR_FIRST = 247


def store_star_tiles(atlas: bytearray) -> None:
    for code in range(1, 9):
        left, right = divmod(code, 3)
        indices = [0] * 256
        for k, x in ((left, 0), (right, 8)):
            if k:
                indices[(3 if k == 1 else 10) * 16 + x + STAR_X] = STAR_WHITE
        store_screen5_tile(atlas, STAR_FIRST + code - 1, encode_tile(indices, 16, 16, 0, 0))


def convert(source: Path, out_dir: Path) -> dict[str, int]:
    width, height, rgb = read_png(source)
    if width % 16:
        raise ValueError(f"map width {width} is not a multiple of 16 pixels")
    pixels = [nearest_tms_color(tuple(rgb[i:i + 3])) for i in range(0, len(rgb), 3)]
    stars = star_dots(pixels, width, height)
    map_w, map_h = width // 16, (height + 15) // 16
    ids: dict[bytes, int] = {}
    atlas = bytearray(256 * 128)
    tilemap = bytearray(map_w * map_h)
    for ty in range(map_h):
        for tx in range(map_w):
            tile = encode_tile(pixels, width, height, tx, ty)
            tile_id = ids.get(tile)
            if tile_id is None:
                tile_id = len(ids)
                if tile_id >= STAR_FIRST:
                    raise ValueError(
                        f"map needs more than {STAR_FIRST} unique 16x16 tiles (first overflow at ({tx}, {ty})); "
                        f"tiles {STAR_FIRST}..254 are the pre-route stars and 255 is the blank page-fill tile"
                    )
                ids[tile] = tile_id
                store_screen5_tile(atlas, tile_id, tile)
            tilemap[ty * map_w + tx] = tile_id
    store_star_tiles(atlas)
    store_blank_tile(atlas)
    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "tiles.bin").write_bytes(atlas)
    (out_dir / "map.bin").write_bytes(tilemap)
    (out_dir / "palette.bin").write_bytes(v9938_palette())
    meta = {
        "source": source.name,
        "source_pixels": [width, height],
        "tile_size": [16, 16],
        "map_tiles": [map_w, map_h],
        "unique_tiles": len(ids),
        "atlas_bytes": len(atlas),
        "map_bytes": len(tilemap),
        "bottom_padding_pixels": map_h * 16 - height,
        "stars": stars,
    }
    (out_dir / "manifest.json").write_text(json.dumps(meta, indent=2) + "\n", encoding="utf-8")
    return meta


def convert_shared(sources: list[Path], out_dir: Path) -> dict[str, object]:
    """Build one shared 256-tile bank and a separate map for each phase."""
    ids: dict[bytes, int] = {}
    atlas = bytearray(256 * 128)
    manifests = []
    maps = []
    for source in sources:
        width, height, rgb = read_png(source)
        if width % 16:
            raise ValueError(f"map width {width} is not a multiple of 16 pixels: {source}")
        pixels = [nearest_tms_color(tuple(rgb[i:i + 3])) for i in range(0, len(rgb), 3)]
        map_w, map_h = width // 16, (height + 15) // 16
        tilemap = bytearray(map_w * map_h)
        for ty in range(map_h):
            for tx in range(map_w):
                tile = encode_tile(pixels, width, height, tx, ty)
                tile_id = ids.get(tile)
                if tile_id is None:
                    tile_id = len(ids)
                    if tile_id >= 255:
                        raise ValueError(
                            f"shared bank exceeds 255 unique tiles at {source.name} ({tx}, {ty}); "
                            "tile 255 is reserved as the blank page-fill tile"
                        )
                    ids[tile] = tile_id
                    store_screen5_tile(atlas, tile_id, tile)
                tilemap[ty * map_w + tx] = tile_id
        maps.append((source.stem.replace("mapa_", ""), bytes(tilemap)))
        manifests.append({
            "source": source.name,
            "source_pixels": [width, height],
            "map_tiles": [map_w, map_h],
            "map_bytes": len(tilemap),
        })
    store_blank_tile(atlas)
    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "tiles.bin").write_bytes(atlas)
    (out_dir / "palette.bin").write_bytes(v9938_palette())
    for name, tilemap in maps:
        (out_dir / f"{name}.map.bin").write_bytes(tilemap)
    result = {
        "shared_unique_tiles": len(ids),
        "atlas_bytes": len(atlas),
        "stages": manifests,
    }
    (out_dir / "manifest.json").write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    return result


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("map_png", type=Path, nargs="+")
    parser.add_argument("output_dir", type=Path)
    args = parser.parse_args()
    result = (convert(args.map_png[0], args.output_dir) if len(args.map_png) == 1
              else convert_shared(args.map_png, args.output_dir))
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
