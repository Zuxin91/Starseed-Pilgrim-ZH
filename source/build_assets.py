#!/usr/bin/env python3
"""Generate the combined ASCII/CJK pixel-font atlas for the Chinese patch."""

from __future__ import annotations

import json
import re
import unicodedata
from pathlib import Path

from PIL import Image, ImageChops, ImageDraw, ImageFont


BUILD = Path(__file__).resolve().parent
PROJECT = BUILD.parent
SCRIPTS = BUILD
ASSETS = BUILD / "assets"

SOURCE_SCRIPTS = [
    "Startext.as",
    "Limbo.as",
    "Limbo_Menu.as",
    "Limbo_Menu_First.as",
    "Limbo_Idle.as",
    "Main.as",
]

FONT_PATH = (
    PROJECT
    / "fonts"
    / "fusion-pixel-12px-proportional-zh_hans.ttf"
)
ORIGINAL_ATLAS = ASSETS / "94_Startext_FONT_original.png"
OUTPUT_ATLAS = ASSETS / "94_Startext_FONT_zh.png"
OUTPUT_MAP = ASSETS / "glyph_map.json"

CELL = 12
COLUMNS = 10
ASCII_FRAMES = 50


def collect_glyphs() -> str:
    text = "".join((SCRIPTS / name).read_text(encoding="utf-8") for name in SOURCE_SCRIPTS)
    chars = sorted({ch for ch in text if ord(ch) >= 128})
    if "\u3000" not in chars:
        chars.append("\u3000")
        chars.sort()
    for ch in chars:
        if ch in {'"', "\\"}:
            raise ValueError(f"unsupported character in glyph table: {ch!r}")
        if unicodedata.category(ch) in {"Cc", "Cs"}:
            raise ValueError(f"control character in glyph table: {ch!r}")
    return "".join(chars)


def write_glyph_table(glyphs: str) -> None:
    path = SCRIPTS / "Startext.as"
    text = path.read_text(encoding="utf-8")
    if '"__CJK_GLYPHS__"' in text:
        text = text.replace('"__CJK_GLYPHS__"', f'"{glyphs}"', 1)
    else:
        text, count = re.subn(
            r'(private static const CJK_GLYPHS:String = ")[^"]*(";)',
            lambda m: m.group(1) + glyphs + m.group(2),
            text,
            count=1,
        )
        if count != 1:
            raise RuntimeError("could not locate CJK_GLYPHS in Startext.as")
    path.write_text(text, encoding="utf-8", newline="\n")


def build_atlas(glyphs: str) -> None:
    ASSETS.mkdir(parents=True, exist_ok=True)
    old = Image.open(ORIGINAL_ATLAS).convert("RGBA")
    if old.size != (80, 60):
        raise ValueError(f"unexpected original atlas size: {old.size}")

    total_frames = ASCII_FRAMES + len(glyphs)
    rows = (total_frames + COLUMNS - 1) // COLUMNS
    atlas = Image.new("RGBA", (COLUMNS * CELL, rows * CELL), (0, 0, 0, 0))

    # Keep all 50 original 8x12 frames, padded into the lower-left of 12x12 cells.
    for frame in range(ASCII_FRAMES):
        src_x = (frame % 10) * 8
        src_y = (frame // 10) * 12
        cell = old.crop((src_x, src_y, src_x + 8, src_y + 12))
        atlas.paste(cell, ((frame % COLUMNS) * CELL, (frame // COLUMNS) * CELL))

    font = ImageFont.truetype(str(FONT_PATH), CELL)
    missing_glyph = bytes(font.getmask("\U0010ffff"))
    missing = []
    for offset, ch in enumerate(glyphs):
        frame = ASCII_FRAMES + offset
        dst_x = (frame % COLUMNS) * CELL
        dst_y = (frame // COLUMNS) * CELL
        if ch == "\u3000":
            continue
        mask = font.getmask(ch)
        if bytes(mask) == missing_glyph or mask.size == (0, 0):
            missing.append(ch)
            continue
        cell_mask = Image.new("L", (CELL, CELL), 0)
        ImageDraw.Draw(cell_mask).text((0, -3), ch, font=font, fill=255)
        # Embolden horizontally by one pixel so the CJK strokes match the
        # visual weight of the original chunky Latin pixel font.
        shifted = Image.new("L", (CELL, CELL), 0)
        shifted.paste(cell_mask, (1, 0))
        cell_mask = ImageChops.lighter(cell_mask, shifted)
        values = set(cell_mask.get_flattened_data())
        if not values.issubset({0, 255}):
            raise ValueError(f"non-bitmap glyph render for {ch!r}: {sorted(values)[:20]}")
        white = Image.new("RGBA", (CELL, CELL), (255, 255, 255, 0))
        white.putalpha(cell_mask)
        atlas.alpha_composite(white, (dst_x, dst_y))

    if missing:
        raise ValueError("missing glyphs: " + " ".join(f"U+{ord(ch):04X}" for ch in missing))

    atlas.save(OUTPUT_ATLAS, optimize=True)
    mapping = {
        "font": FONT_PATH.name,
        "font_license": "SIL Open Font License 1.1",
        "cell": CELL,
        "columns": COLUMNS,
        "ascii_frames": ASCII_FRAMES,
        "atlas": OUTPUT_ATLAS.name,
        "width": atlas.width,
        "height": atlas.height,
        "cjk_glyphs": glyphs,
    }
    OUTPUT_MAP.write_text(json.dumps(mapping, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"glyphs={len(glyphs)} frames={total_frames} atlas={atlas.width}x{atlas.height}")


def main() -> None:
    glyphs = collect_glyphs()
    write_glyph_table(glyphs)
    build_atlas(glyphs)


if __name__ == "__main__":
    main()
