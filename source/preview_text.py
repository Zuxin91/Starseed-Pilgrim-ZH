#!/usr/bin/env python3
"""Offline proof sheets that mirror Startext's bitmap layout (not shipped)."""

from __future__ import annotations

import json
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont


BUILD = Path(__file__).resolve().parent
ASSETS = BUILD / "assets"
PREVIEW = BUILD / "preview"
PREVIEW.mkdir(exist_ok=True)

MAP = json.loads((ASSETS / "glyph_map.json").read_text(encoding="utf-8"))
ATLAS = Image.open(ASSETS / MAP["atlas"]).convert("RGBA")
ALPHABET = "0123456789abcdefghijklmnopqrstuvwxyz!,.?RULD':;-"
GLYPHS = MAP["cjk_glyphs"]
CELL = MAP["cell"]
COLUMNS = MAP["columns"]

DEFAULT = (109, 129, 144)
SOLVED = (51, 51, 51)
BLACK = (0, 0, 0)


def advance(ch: str) -> int:
    return 8 if ch == " " or ord(ch) < 128 else 12


def render(text: str, colour: tuple[int, int, int] = DEFAULT) -> tuple[Image.Image, int]:
    width = 1 + sum(advance(ch) for ch in text)
    out = Image.new("RGBA", (width, 12), (0, 0, 0, 0))
    x = 0
    i = 0
    current = colour
    while i < len(text):
        ch = text[i]
        if ch == "*":
            current = tuple(int(text[i + n : i + n + 2], 16) for n in (1, 3, 5))
            i += 7
            continue
        frame = -1
        if ch != " ":
            idx = ALPHABET.find(ch)
            if idx >= 0:
                frame = idx
            elif "A" <= ch <= "Z":
                frame = ALPHABET.find(ch.lower())
            elif ch in GLYPHS:
                frame = 50 + GLYPHS.index(ch)
            if frame >= 0:
                cell = ATLAS.crop(
                    ((frame % COLUMNS) * CELL, (frame // COLUMNS) * CELL,
                     (frame % COLUMNS) * CELL + CELL, (frame // COLUMNS) * CELL + CELL)
                )
                solid = Image.new("RGBA", cell.size, current + (0,))
                solid.putalpha(cell.getchannel("A"))
                out.alpha_composite(solid, (x, 0))
        x += advance(ch)
        i += 1
    return out, width


BLOCKS = {
    0: [
        ("星种朝圣者，", -24, -48), ("我碎了我们的心，", 0, -36), ("只为让这片天", 0, -24),
        ("不致分崩离析", 0, -12), ("失即是得，", 0, 12), ("无人能够估量", 0, 24),
        ("唯有破碎的心", -24, 36), ("结出星种宝藏", -24, 48),
    ],
    1: [
        ("我心中的众生，", -32, -48), ("我们天穹的裂痕，", -24, -36),
        ("还有那些未逝之人", -16, -24), ("却早已注定要死：", -8, -12),
        ("我起身去平息", 0, 12), ("那我不肯认的宿命；", 8, 24),
        ("我想起一位天使", 16, 36), ("便知我必将飞翔", 24, 48),
    ],
    2: [
        ("我张开双臂", 0, -48), ("    向天际飞去", 0, -36), ("我曾触到云端", 0, -24),
        ("却失去了大地；", 0, -12), ("我伸手摘星", 0, 12), ("星辰也向我伸手；", 0, 24),
        ("我却伸得太远", 0, 36), ("    尝到了黑暗的滋味。", 0, 48),
    ],
    3: [
        ("  向其中一人", 0, 36), ("我愿借出我们的心", 8, 60), ("  为救它的蔚蓝", 216, 36),
        ("我愿写下我们的终章", 208, 60), ("危难之时", -24, 12), (" 我们彼此离散", 0, 24),
        ("    我们打碎了天空", 216, 12), ("   却再也不会重演。", 216, 24),
    ],
    4: [
        ("  身陷泥沼", 0, -48), (" 在寂静中沉沦，", 0, -36), ("我闭上双眼", 0, -24),
        ("任黑暗蔓延", 0, -12), ("英雄仍在战斗，", 0, 12), ("否认自己将死；", 0, 24),
        ("懦夫", 0, 36), ("不敢", 0, 48), ("回首", 0, 60), ("张望", 0, 72),
    ],
    5: [
        ("我坠入", 76, 0), ("暮色", 152, 0), ("我的梦化作", 52, 12), ("尘埃", 152, 12),
        ("被飞鸟与", 64, 24), ("天空，", 152, 24), ("遗弃", 152, 36),
        ("我们曾是尘埃", 296, 144), ("我们的梦化作暮色", 296, 156), ("飞鸟与天空", 296, 168),
        ("遗弃了我们", 296, 180), ("一如我们早已知晓。", 296, 204),
    ],
    6: [("寂静  给了我们时间  去思考。", -28, -24)],
    7: [
        ("无疑，我", 0, -48), ("曾追逐天空", 0, -36), ("却未曾想过", 0, -24), ("究竟为何", 0, -12),
        ("我攀上云端", 352, 96), ("人群为我欢呼", 352, 108), ("为那蔚蓝的梦", 352, 120),
        ("裂开道道缝隙", 352, 132),
    ],
    8: [("默默地", 0, 12), ("憎恶着它", 0, 24), ("绝望的我", 0, -24), ("对它视而不见——", 0, -12)],
    9: [
        ("天空", 0, -48), ("今日入我梦中", 8, -36), ("那些云，", 16, -24), ("令我屏住了呼吸", 24, -12),
        ("我执迷不悟，", 40, 12), ("永远也看不见：", 48, 24), ("我那蓝眼睛的天空，", 56, 36),
        ("它也梦见了我", 72, 60),
    ],
}


def panel(index: int) -> Image.Image:
    entries = BLOCKS[index]
    rendered = [(render(text, SOLVED)[0], x, y) for text, x, y in entries]
    min_x = min(x for _, x, _ in rendered)
    min_y = min(y for _, _, y in rendered)
    max_x = max(x + im.width for im, x, _ in rendered)
    max_y = max(y + im.height for im, _, y in rendered)
    margin = 14
    width = max(230, max_x - min_x + margin * 2)
    height = max(110, max_y - min_y + margin * 2 + 16)
    sheet = Image.new("RGBA", (width, height), (255, 255, 255, 255))
    draw = ImageDraw.Draw(sheet)
    draw.text((margin, 4), f"BLOCK {index}", fill=(180, 80, 60))
    for image, x, y in rendered:
        sheet.alpha_composite(image, (x - min_x + margin, y - min_y + margin + 16))
    return sheet


def make_sheet(indices: list[int], name: str) -> None:
    panels = [panel(i) for i in indices]
    width = max(p.width for p in panels)
    height = sum(p.height + 10 for p in panels)
    sheet = Image.new("RGB", (width, height), (235, 238, 242))
    y = 0
    for p in panels:
        sheet.paste(p.convert("RGB"), (0, y))
        y += p.height + 10
    sheet.resize((width * 2, height * 2), Image.Resampling.NEAREST).save(PREVIEW / name)


def make_final(full: bool) -> None:
    width, height = 430, 330
    sheet = Image.new("RGBA", (width, height), (255, 255, 255, 255))
    ox, oy = 30, 72
    corner_entries = [
        ("忘", 0, 0), ("记", 0, 12), ("真", 192, 0), ("相", 192, 12), ("泯", 192, 192), ("灭", 192, 204),
    ]
    if full:
        for text, x, y in corner_entries:
            im, _ = render(text, SOLVED)
            sheet.alpha_composite(im, (ox + x, oy + y))
    for text, x, y in [("谎", 0, 192), ("言", 0, 204)]:
        im, _ = render(text, DEFAULT)
        sheet.alpha_composite(im, (ox + x, oy + y))
    rows = [
        (48, 24, "人们常说，无知即是福。但凡"), (48, 36, "你不知道的事，就都伤害不了"),
        (24, 48, "你。眼不见则心不烦，看不见便"), (24, 60, "不惦记。太过聪明反而是一种愚"),
        (24, 72, "行。知识带来清醒，清醒便是苦"), (24, 84, "难。有时不如睁一只眼，闭一只"),
        (24, 96, "眼。装疯卖傻才是最划算的选择。"), (24, 108, "你不知道的事情，永远伤害不了"),
        (24, 120, "你。那些善意的小小谎言，又有什"), (24, 132, "么关系？无知即是福气，知道得越"),
        (24, 144, "少越安宁。你不知道的事，便伤不"), (24, 156, "到你分毫。请记住，无知即是福。"),
        (48, 168, "所以啊，装傻才是最划算的。"), (48, 180, "无知即是福，无知即是安宁。"),
    ]
    if full:
        for x, y, text in rows:
            im, _ = render(text, SOLVED)
            sheet.alpha_composite(im, (ox + x, oy + y))
    for x, y, text in [
        (84, 144, "你不知道的事，便伤不"), (84, 156, "请记住，无知即是福。"),
        (48, 168, "所以啊，装傻才是最划算的。"), (48, 180, "无知即是福，无知即是安宁。"),
    ]:
        im, _ = render(text, DEFAULT)
        sheet.alpha_composite(im, (ox + x, oy + y))
    sheet.convert("RGB").resize((width * 2, height * 2), Image.Resampling.NEAREST).save(
        PREVIEW / ("preview_final_full.png" if full else "preview_final_incomplete.png")
    )


make_sheet([0, 1, 2, 3], "preview_blocks_0_3.png")
make_sheet([4, 5, 6, 7, 8, 9], "preview_blocks_4_9.png")
make_final(False)
make_final(True)
print("preview sheets written to", PREVIEW)
