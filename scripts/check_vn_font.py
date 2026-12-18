#!/usr/bin/env python3
"""Verify Vietnamese glyph coverage in TrueType/OpenType font files."""

import sys
from fontTools.ttLib import TTFont

VIETNAMESE_CHARS = (
    "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"
    "ÀÁÂÃÈÉÊÌÍÒÓÔÕÙÚÝàáâãèéêìíòóôõùúý"
    "ĂăĐđĨĩŨũƠơƯư"
    "ẠạẢảẤấẦầẨẩẪẫẬậẮắẰằẲẳẴẵẶặ"
    "ẸẹẺẻẼẽẾếỀềỂểỄễỆệ"
    "ỈỉỊị"
    "ỌọỎỏỐốỒồỔổỖỗỘộỚớỜờỞởỠỡỢợ"
    "ỤụỦủỨứỪừỬửỮữỰự"
    "ỲỳỴỵỶỷỸỹ"
)


def check_font(path: str) -> bool:
    """Print Vietnamese glyph coverage for a single font file."""
    font = TTFont(path)
    cmap = font.getBestCmap() or {}
    chars = sorted(set(VIETNAMESE_CHARS))
    missing = [ch for ch in chars if ord(ch) not in cmap]
    covered = len(chars) - len(missing)
    pct = (covered / len(chars)) * 100.0
    print(f"{path}: {covered}/{len(chars)} ({pct:.1f}%)", end="")
    if missing:
        print(f" | missing: {''.join(missing)}")
        return False
    print(" | OK (100% Vietnamese)")
    return True


def main() -> int:
    if len(sys.argv) < 2:
        print("Usage: check_vn_font.py <font.ttf> [...]", file=sys.stderr)
        return 2
    all_ok = True
    for font_path in sys.argv[1:]:
        if not check_font(font_path):
            all_ok = False
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
