#!/usr/bin/env python3
"""Generate Windows Phone 8.1 flat status bar SVGs and PNGs for Nokia X2 SystemUI."""

import argparse
import os
from io import BytesIO
import cairosvg
from PIL import Image

WHITE = "#FFFFFF"
WHITE_DIM = "rgba(255,255,255,0.30)"
CYAN = "#00BCE4"
RED = "#E51400"
ORANGE = "#FA6800"
DARK_CUTOUT = "#000000"


def render_svg_to_png(svg_code: str, svg_out: str, png_out: str, width: int, height: int) -> None:
    """Save SVG source and rasterize it into an exact WxH RGBA PNG."""
    os.makedirs(os.path.dirname(svg_out), exist_ok=True)
    os.makedirs(os.path.dirname(png_out), exist_ok=True)
    with open(svg_out, "w", encoding="utf-8") as f:
        f.write(svg_code)
    png_bytes = cairosvg.svg2png(
        bytestring=svg_code.encode("utf-8"),
        output_width=width,
        output_height=height,
    )
    with Image.open(BytesIO(png_bytes)) as im:
        im.convert("RGBA").save(png_out, format="PNG")


def svg_wrap(w: int, h: int, body: str) -> str:
    return (
        f'<svg xmlns="http://www.w3.org/2000/svg" '
        f'width="{w}" height="{h}" viewBox="0 0 {w} {h}">\n'
        f"{body}\n</svg>\n"
    )


def battery_svg(level: int, charging: bool = False, done: bool = False) -> str:
    """WP 8.1 horizontal flat battery icon (32x26)."""
    if done:
        stroke = WHITE
        fill_color = WHITE
    elif level <= 4:
        stroke = RED
        fill_color = RED
    elif level <= 15:
        stroke = ORANGE
        fill_color = ORANGE
    else:
        stroke = WHITE
        fill_color = WHITE

    max_fill_w = 18.0
    fill_w = 0.0 if level <= 0 else max(2.0, round(max_fill_w * (level / 100.0), 2))
    if level >= 98:
        fill_w = max_fill_w

    parts = [
        f'  <rect x="2" y="6.5" width="24" height="13" fill="none" stroke="{stroke}" stroke-width="1.6"/>',
        f'  <rect x="26.5" y="10" width="2.5" height="6" fill="{stroke}"/>',
    ]
    if fill_w > 0:
        parts.append(
            f'  <rect x="5" y="9.2" width="{fill_w}" height="7.6" fill="{fill_color}"/>'
        )
    if level <= 4 and not charging and not done:
        parts.append(f'  <rect x="13" y="9.2" width="2" height="4.8" fill="{RED}"/>')
        parts.append(f'  <rect x="13" y="15.2" width="2" height="1.8" fill="{RED}"/>')

    if charging:
        bolt_pts = "16.5,2.5 10.5,13.2 14.5,13.2 12.2,23.5 19.8,11.8 15.5,11.8"
        parts.append(
            f'  <polygon points="{bolt_pts}" fill="{CYAN}" stroke="{DARK_CUTOUT}" stroke-width="0.9" stroke-linejoin="miter"/>'
        )
    elif done:
        parts.append(
            f'  <polyline points="10.5,13.2 13.2,15.8 18.5,10.2" fill="none" stroke="{CYAN}" stroke-width="2.0" stroke-linecap="square" stroke-linejoin="miter"/>'
        )
    return svg_wrap(32, 26, "\n".join(parts))


def signal_svg(bars_lit: int, total_bars: int = 4, null_state: bool = False) -> str:
    """WP 8.1 square staircase signal bars (29x26, or 36x26 for null)."""
    w = 36 if null_state else 29
    h = 26
    bar_w = 4.2
    gap = 2.0
    start_x = 4.0 if not null_state else 7.0
    base_y = 22.0
    heights = [5.0, 9.0, 13.0, 17.0]
    parts = []
    for idx in range(total_bars):
        bh = heights[idx]
        bx = round(start_x + idx * (bar_w + gap), 2)
        by = round(base_y - bh, 2)
        col = WHITE if (not null_state and idx < bars_lit) else WHITE_DIM
        parts.append(f'  <rect x="{bx}" y="{by}" width="{bar_w}" height="{bh}" fill="{col}"/>')
    if null_state:
        parts.append(
            f'  <path d="M5,6 L11,12 M11,6 L5,12" stroke="{WHITE}" stroke-width="1.8" stroke-linecap="square"/>'
        )
    return svg_wrap(w, h, "\n".join(parts))


def flightmode_svg() -> str:
    """Flat WP 8.1 airplane icon (28x26)."""
    body = (
        f'  <path d="M14,4 L15.8,4 L15.8,10.5 L24,15 L24,17.2 L15.8,14.8 L15.8,19.5 '
        f'L18.5,21.3 L18.5,23 L14,21.8 L9.5,23 L9.5,21.3 L12.2,19.5 L12.2,14.8 '
        f'L4,17.2 L4,15 L12.2,10.5 L12.2,4 Z" fill="{WHITE}"/>'
    )
    return svg_wrap(28, 26, body)


def sim_card_svg(w: int, h: int, label: str, color: str = WHITE, slash: bool = False, lock: bool = False) -> str:
    """Flat WP 8.1 notched SIM card icon with optional number, slash, or lock."""
    pad_x = max(3.5, round((w - 15) / 2.0, 2))
    pad_y = 4.0
    cw = 15.0
    ch = h - 8.0
    notch = 4.2
    x0, y0 = pad_x, pad_y
    x1, y1 = x0 + cw, y0 + ch
    outline = f"M{x0},{y0} L{x1-notch},{y0} L{x1},{y0+notch} L{x1},{y1} L{x0},{y1} Z"
    parts = [f'  <path d="{outline}" fill="none" stroke="{color}" stroke-width="1.5" stroke-linejoin="miter"/>']

    if label:
        tx = round((x0 + x1) / 2.0, 2)
        ty = round(y0 + ch * 0.72, 2)
        parts.append(
            f'  <text x="{tx}" y="{ty}" text-anchor="middle" font-family="Open Sans, DejaVu Sans, sans-serif" '
            f'font-weight="700" font-size="10.5" fill="{color}">{label}</text>'
        )
    if slash:
        parts.append(
            f'  <line x1="{x0-1.5}" y1="{y1-1}" x2="{x1+1.5}" y2="{y0+1}" stroke="{color}" stroke-width="1.8" stroke-linecap="square"/>'
        )
    if lock:
        lx = round((x0 + x1) / 2.0 - 3.5, 2)
        ly = round(y0 + ch * 0.42, 2)
        parts.append(f'  <rect x="{lx}" y="{ly}" width="7" height="5.5" fill="{color}"/>')
        parts.append(
            f'  <path d="M{lx+1.5},{ly} V{ly-2.2} A2,2 0 0 1 {lx+5.5},{ly-2.2} V{ly}" '
            f'fill="none" stroke="{color}" stroke-width="1.3"/>'
        )
    return svg_wrap(w, h, "\n".join(parts))


def badge_svg(w: int, h: int, text: str, color: str = WHITE, font_size: float = 9.2) -> str:
    """Compact flat network type badge (E, G, 3G, H, H+, 4G, 1X, LTE, R)."""
    tx = round(w / 2.0, 2)
    ty = round(h * 0.80, 2)
    body = (
        f'  <text x="{tx}" y="{ty}" text-anchor="middle" '
        f'font-family="Open Sans, DejaVu Sans, sans-serif" font-weight="700" '
        f'letter-spacing="-0.4" font-size="{font_size}" fill="{color}">{text}</text>'
    )
    return svg_wrap(w, h, body)


def network_pill_svg(w: int, h: int, text: str, color: str = WHITE) -> str:
    """Full-height status bar RAT badge (n_status_network_*)."""
    fs = 11.5 if len(text) <= 2 else 9.8
    tx = round(w / 2.0, 2)
    ty = round(h * 0.68, 2)
    body = (
        f'  <text x="{tx}" y="{ty}" text-anchor="middle" '
        f'font-family="Open Sans, DejaVu Sans, sans-serif" font-weight="700" '
        f'letter-spacing="-0.4" font-size="{fs}" fill="{color}">{text}</text>'
    )
    return svg_wrap(w, h, body)


def data_arrows_svg(w: int, h: int, state: int, sim_accent: bool = False) -> str:
    """WP-style compact upload/download triangles (state: 1=idle, 2=down, 3=up, 4=both)."""
    up_on = state in (3, 4)
    dn_on = state in (2, 4)
    active_col = CYAN if sim_accent else WHITE
    up_col = active_col if up_on else WHITE_DIM
    dn_col = active_col if dn_on else WHITE_DIM
    cx = w / 2.0
    up = f"{cx-3.2},12 {cx+0.8},7 {cx+4.8},12"
    dn = f"{cx-4.8},14 {cx+3.2},14 {cx-0.8},19"
    body = (
        f'  <polygon points="{up}" fill="{up_col}"/>\n'
        f'  <polygon points="{dn}" fill="{dn_col}"/>'
    )
    return svg_wrap(w, h, body)


def build_specs():
    """Return list of (svg_relpath, png_filename, width, height, svg_content)."""
    specs = []

    # 1. Battery icons (32x26)
    levels = [0, 15, 28, 43, 57, 71, 85, 100]
    for lv in levels:
        specs.append((f"battery/stat_sys_battery_{lv}.svg", f"stat_sys_battery_{lv}.png", 32, 26, battery_svg(lv)))
        specs.append((
            f"battery/stat_sys_battery_charge_anim{lv}.svg",
            f"stat_sys_battery_charge_anim{lv}.png",
            32,
            26,
            battery_svg(lv, charging=True),
        ))
    specs.append(("battery/n_status_batterycharging_done.svg", "n_status_batterycharging_done.png", 32, 26, battery_svg(100, done=True)))

    # 2. Signal bars (29x26) + null (36x26) + flightmode (28x26)
    for b in range(5):
        specs.append((f"signal/stat_sys_signal_{b}.svg", f"stat_sys_signal_{b}.png", 29, 26, signal_svg(b)))
        specs.append((f"signal/stat_sys_signal_{b}_fully.svg", f"stat_sys_signal_{b}_fully.png", 29, 26, signal_svg(b)))
    specs.append(("signal/stat_sys_signal_null.svg", "stat_sys_signal_null.png", 36, 26, signal_svg(0, null_state=True)))
    specs.append(("signal/stat_sys_signal_flightmode.svg", "stat_sys_signal_flightmode.png", 28, 26, flightmode_svg()))

    # 3. Dual-SIM & No-SIM icons
    specs.extend([
        ("sim/status_simone.svg", "status_simone.png", 36, 26, sim_card_svg(36, 26, "1", WHITE)),
        ("sim/status_simone_accent.svg", "status_simone_accent.png", 36, 26, sim_card_svg(36, 26, "1", CYAN)),
        ("sim/status_simtwo.svg", "status_simtwo.png", 36, 26, sim_card_svg(36, 26, "2", WHITE)),
        ("sim/status_simtwo_accent.svg", "status_simtwo_accent.png", 36, 26, sim_card_svg(36, 26, "2", CYAN)),
        ("sim/status_nosim.svg", "status_nosim.png", 20, 26, sim_card_svg(20, 26, "", WHITE_DIM, slash=True)),
        ("sim/stat_sys_no_sim.svg", "stat_sys_no_sim.png", 18, 27, sim_card_svg(18, 27, "", WHITE_DIM, slash=True)),
        ("sim/stat_sys_no_sim1_new.svg", "stat_sys_no_sim1_new.png", 26, 27, sim_card_svg(26, 27, "1", WHITE_DIM, slash=True)),
        ("sim/stat_sys_no_sim2_new.svg", "stat_sys_no_sim2_new.png", 26, 27, sim_card_svg(26, 27, "2", WHITE_DIM, slash=True)),
        ("sim/status_sim_offline.svg", "status_sim_offline.png", 29, 26, sim_card_svg(29, 26, "×", WHITE_DIM)),
        ("sim/n_status_locked_sim.svg", "n_status_locked_sim.png", 20, 26, sim_card_svg(20, 26, "", WHITE, lock=True)),
    ])

    # 4. Data activity arrows (26x26)
    for st in (1, 2, 3, 4):
        specs.append((f"data/n_status_data_{st}.svg", f"n_status_data_{st}.png", 26, 26, data_arrows_svg(26, 26, st, False)))
        specs.append((f"data/n_status_data_sim1_{st}.svg", f"n_status_data_sim1_{st}.png", 26, 26, data_arrows_svg(26, 26, st, False)))
        specs.append((f"data/n_status_data_sim2_{st}.svg", f"n_status_data_sim2_{st}.png", 26, 26, data_arrows_svg(26, 26, st, True)))

    # 5. Small mobile_type overlays (stat_sys_data_* & n_status_network_mode_h_plus*)
    small_badges = [
        ("e", "E", 8, 11, 9.5),
        ("g", "G", 9, 11, 9.5),
        ("h", "H", 9, 11, 9.5),
        ("roam", "R", 9, 11, 9.5),
        ("3g", "3G", 16, 11, 9.0),
        ("1x", "1X", 16, 11, 9.0),
        ("4g", "4G", 16, 11, 9.0),
        ("lte", "LTE", 30, 27, 11.5),
    ]
    for key, txt, bw, bh, fs in small_badges:
        specs.append((f"data/stat_sys_data_connected_{key}.svg", f"stat_sys_data_connected_{key}.png", bw, bh, badge_svg(bw, bh, txt, WHITE, fs)))
        specs.append((f"data/stat_sys_data_fully_connected_{key}.svg", f"stat_sys_data_fully_connected_{key}.png", bw, bh, badge_svg(bw, bh, txt, WHITE, fs)))

    specs.append(("data/n_status_network_mode_h_plus.svg", "n_status_network_mode_h_plus.png", 16, 11, badge_svg(16, 11, "H+", WHITE, 9.0)))
    specs.append(("data/n_status_network_mode_h_plus_accent.svg", "n_status_network_mode_h_plus_accent.png", 16, 11, badge_svg(16, 11, "H+", CYAN, 9.0)))

    # 6. Nokia RAT badges (n_status_network_*)
    rat_badges = [
        ("n_status_network_e", "E", 36, 26, False),
        ("n_status_network_e_accent", "E", 36, 26, True),
        ("n_status_network_g", "G", 36, 26, False),
        ("n_status_network_g_accent", "G", 36, 26, True),
        ("n_status_network_3g", "3G", 29, 26, False),
        ("n_status_network_3g_accent", "3G", 36, 26, True),
        ("n_status_network_h", "H", 36, 26, False),
        ("n_status_network_h_accent", "H", 36, 26, True),
        ("n_status_network_4g", "4G", 29, 26, False),
        ("n_status_network_4g_accent", "4G", 36, 26, True),
        ("n_status_network_1x", "1X", 36, 26, False),
        ("n_status_network_1x_accent", "1X", 36, 26, True),
        ("n_status_network_2g", "2G", 29, 26, False),
        ("n_status_network_2_5g", "E", 29, 26, False),
        ("n_status_network_3_5g", "H", 29, 26, False),
    ]
    for name, txt, rw, rh, accent in rat_badges:
        specs.append((f"data/{name}.svg", f"{name}.png", rw, rh, network_pill_svg(rw, rh, txt, CYAN if accent else WHITE)))

    return specs


def main() -> int:
    parser = argparse.ArgumentParser(description="Generate WP 8.1 status bar icons.")
    parser.add_argument("--svg-dir", default="assets/icons_svg", help="Output SVG directory")
    parser.add_argument(
        "--png-dir",
        default="decompiled/SystemUI/res/drawable-hdpi-v4",
        help="Target drawable-hdpi directory",
    )
    args = parser.parse_args()

    specs = build_specs()
    generated = 0
    for svg_rel, png_name, w, h, svg_code in specs:
        assert not png_name.endswith(".9.png"), f"Refusing to touch 9-patch: {png_name}"
        svg_path = os.path.join(args.svg_dir, svg_rel)
        png_path = os.path.join(args.png_dir, png_name)
        render_svg_to_png(svg_code, svg_path, png_path, w, h)
        generated += 1

    print(f"Generated {generated} SVG + PNG pairs into {args.svg_dir} and {args.png_dir}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
