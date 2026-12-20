#!/usr/bin/env python3
"""
Generate authentic, pixel-aligned Windows Phone 8.1 status bar icons for Nokia X2
(SystemUI, Keyguard Lockscreen, and framework-res):

- Single unified optical height (OPTICAL_H ~ 16px on 26px canvas / ~22px on 36-38px canvas)
  and single shared baseline (Y_BOTTOM) across EVERY icon so they align dead-level pixel-for-pixel.
- Dual-SIM & single-SIM 5-bar stepped vertical WP 8.1 signal bars:
  #FFFFFF active, #55FFFFFF inactive, airy 2px gaps, crisp slim superscript 1/2 (no box),
  no-SIM / null dimmed 5 bars + sharp white '×'.
- Crisp straight WP 8.1 data labels: G, E, 3G, H, H+, 4G, LTE, 1X.
- Authentic WP 8.1 Wi-Fi fan: 4 concentric ~92° arcs + bottom dot matching OPTICAL_H & Y_BOTTOM.
- Authentic WP 8.1 Battery: sharp 0dp horizontal rectangle, 2px white border, 1px inner gap,
  small right positive nub, smooth fill 0..100% (WP red <=15%).
- Authentic Lumia WP 8.1 Charging icon: crisp flat white 2-prong wall plug on the left of the battery
  (NO old Android lightning bolt!).
- All secondary status icons redrawn flat white on identical OPTICAL_H & Y_BOTTOM:
  Bluetooth, Bluetooth Connected, Airplane, Vibrate, Silent, Alarm, GPS, Headset, Sync.
- Syncs SystemUI WP 8.1 battery & charging icons into Keyguard Lockscreen and framework-res.
- Exports assets/preview_status_icons.png featuring a complete mock WP 8.1 status bar on #000000
  plus zoomed alignment guide strips.
"""

import glob
import math
import os
import re
import shutil
from PIL import Image, ImageChops, ImageDraw, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SYSTEMUI_RES = os.path.join(ROOT, "decompiled", "SystemUI", "res")
SYSTEMUI_HDPI = os.path.join(SYSTEMUI_RES, "drawable-hdpi-v4")
KEYGUARD_HDPI = os.path.join(ROOT, "decompiled", "Keyguard", "res", "drawable-hdpi-v4")
FRAMEWORK_RES = os.path.join(ROOT, "decompiled", "framework-res", "res")
BATTERY_REF_PATH = os.path.join(SYSTEMUI_HDPI, "stat_sys_battery_100.png")
PREVIEW_PATH = os.path.join(ROOT, "assets", "preview_status_icons.png")

FONT_SEMI = os.path.join(ROOT, "assets", "fonts", "OpenSans-SemiBold.ttf")
FONT_BOLD = os.path.join(ROOT, "assets", "fonts", "OpenSans-Bold.ttf")
FONT_REG = os.path.join(ROOT, "assets", "fonts", "OpenSans-Regular.ttf")
SEGMDL2_FONT = os.path.join(ROOT, "assets", "wp81_official_icons", "segmdl2.ttf")
HAS_SEGMDL2 = os.path.isfile(SEGMDL2_FONT)

# Official Segoe MDL2 Assets codepoints used when segmdl2.ttf is present
MDL2_GLYPHS = {
    "bt": "\uE702",
    "airplane": "\uE709",
    "vibrate": "\uE877",
    "silent": "\uE74F",
    "alarm": "\uE823",
    "gps": "\uE81D",
    "headset": "\uE7F6",
    "sync": "\uE895",
}

WHITE = (255, 255, 255, 255)
DIM = (255, 255, 255, 0x55)          # #55FFFFFF requested by spec
SUBTLE_WHITE = (255, 255, 255, 240)
LOW_RED = (229, 20, 0, 255)          # WP 8.1 red accent
WP_CYAN = (0, 120, 215, 255)         # WP 8.1 Cobalt / Accent
TRANSPARENT = (0, 0, 0, 0)

SS = 8  # Supersampling scale for ultra-sharp arcs & diagonal lines

# Unified optical reference band (matches SystemUI stat_sys_battery_100.png 32x26 -> h=16, y=5..21)
REF = {
    "canvas_w": 32,
    "canvas_h": 26,
    "top": 5,
    "bottom": 21,
    "content_h": 16,
    "center_y": 13.0,
    "center_y_ratio": 13.0 / 26.0,
    "content_h_ratio": 16.0 / 26.0,
}


def load_font(path, size):
    return ImageFont.truetype(path, size)


def target_vertical_band(canvas_h, ref=REF):
    """
    Single unified optical band (y_top, y_bottom, optical_h, center_y) across ALL canvases:
    - 26px & 27px status bar canvases share exact pixel band: y_top=5, y_bottom=21, h=16, cy=13.0.
    - 36px & 38px hdpi canvases share OPTICAL_H=22px (~21-22px per spec) on exact proportional baseline.
    - Smaller 13px split icons scale proportionally.
    """
    if canvas_h in (26, 27):
        return 5, 21, 16, 13.0
    if canvas_h == 36:
        return 7, 29, 22, 18.0
    if canvas_h == 38:
        return 8, 30, 22, 19.0
    if canvas_h == 24:
        return 4, 20, 16, 12.0

    scaled_h = max(6, round(canvas_h * ref["content_h_ratio"]))
    if (canvas_h % 2) != (scaled_h % 2):
        scaled_h += 1 if scaled_h < canvas_h - 2 else -1
    scaled_cy = canvas_h * ref["center_y_ratio"]
    y_top = round(scaled_cy - scaled_h / 2.0)
    y_bottom = y_top + scaled_h
    return y_top, y_bottom, scaled_h, (y_top + y_bottom) / 2.0


def mask_erase(img, draw_fn):
    cut = Image.new("L", img.size, 0)
    cd = ImageDraw.Draw(cut)
    draw_fn(cd)
    inv = cut.point(lambda v: 255 - v)
    img.putalpha(ImageChops.multiply(img.split()[3], inv))


def draw_text_centered(draw, text, font, cx, cy, fill):
    bbox = draw.textbbox((0, 0), text, font=font)
    tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
    draw.text((cx - tw / 2 - bbox[0], cy - th / 2 - bbox[1]), text, font=font, fill=fill)


def draw_text_right_top(draw, text, font, x_right, y_top, fill):
    bbox = draw.textbbox((0, 0), text, font=font)
    draw.text((x_right - bbox[2], y_top - bbox[1]), text, font=font, fill=fill)


def draw_text_left_top(draw, text, font, x_left, y_top, fill):
    bbox = draw.textbbox((0, 0), text, font=font)
    draw.text((x_left - bbox[0], y_top - bbox[1]), text, font=font, fill=fill)


def draw_text_right_center(draw, text, font, x_right, y_center, fill):
    bbox = draw.textbbox((0, 0), text, font=font)
    th = bbox[3] - bbox[1]
    draw.text((x_right - bbox[2], y_center - th / 2 - bbox[1]), text, font=font, fill=fill)


def draw_text_left_center(draw, text, font, x_left, y_center, fill):
    bbox = draw.textbbox((0, 0), text, font=font)
    th = bbox[3] - bbox[1]
    draw.text((x_left - bbox[0], y_center - th / 2 - bbox[1]), text, font=font, fill=fill)


def draw_text_layer(w, h, draw_fn):
    layer = Image.new("RGBA", (w * SS, h * SS), TRANSPARENT)
    draw_fn(ImageDraw.Draw(layer))
    return layer.resize((w, h), Image.BOX)


def draw_x_overlay(w, h, cx, cy, arm, stroke, fill=WHITE):
    layer = Image.new("RGBA", (w * SS, h * SS), TRANSPARENT)
    d = ImageDraw.Draw(layer)
    scx, scy = cx * SS, cy * SS
    sa = arm * SS
    sw = max(1, round(stroke * SS))
    d.line((scx - sa, scy - sa, scx + sa, scy + sa), fill=fill, width=sw)
    d.line((scx - sa, scy + sa, scx + sa, scy - sa), fill=fill, width=sw)
    r = sw / 2.0
    for px, py in (
        (scx - sa, scy - sa),
        (scx + sa, scy + sa),
        (scx - sa, scy + sa),
        (scx + sa, scy - sa),
    ):
        d.ellipse((px - r, py - r, px + r, py + r), fill=fill)
    return layer.resize((w, h), Image.BOX)


def draw_no_sim_badge(w, h, cx, cy, r, stroke, fill=WHITE):
    """Authentic WP 8.1 circle-slash (no-SIM) badge with 1px cutout halo for crisp visibility."""
    cut = Image.new("L", (w * SS, h * SS), 0)
    cd = ImageDraw.Draw(cut)
    layer = Image.new("RGBA", (w * SS, h * SS), TRANSPARENT)
    d = ImageDraw.Draw(layer)
    scx, scy = cx * SS, cy * SS
    sr = r * SS
    sw = max(1, round(stroke * SS))
    pad = 0.9 * SS

    cd.ellipse((scx - sr - pad, scy - sr - pad, scx + sr + pad, scy + sr + pad), fill=255)
    d.ellipse((scx - sr, scy - sr, scx + sr, scy + sr), outline=fill, width=sw)
    ir = max(1.0, sr - sw * 0.45)
    off = ir * 0.7071
    d.line((scx - off, scy - off, scx + off, scy + off), fill=fill, width=sw)
    return cut.resize((w, h), Image.BOX), layer.resize((w, h), Image.BOX)


def render_mdl2_glyph(w, h, key, fill=WHITE):
    """Render official Segoe MDL2 glyph aligned strictly to OPTICAL_H & Y_BOTTOM if segmdl2.ttf exists."""
    if not HAS_SEGMDL2 or key not in MDL2_GLYPHS:
        return None
    glyph = MDL2_GLYPHS[key]
    y_top, y_bottom, max_h, y_center = target_vertical_band(h)
    probe = Image.new("RGBA", (max(w, h) * SS * 2, max(w, h) * SS * 2), TRANSPARENT)
    pd = ImageDraw.Draw(probe)
    font = load_font(SEGMDL2_FONT, round(max_h * 1.15 * SS))
    bbox = pd.textbbox((0, 0), glyph, font=font)
    gw, gh = max(1, bbox[2] - bbox[0]), max(1, bbox[3] - bbox[1])
    target_h = max_h * SS
    scale = target_h / gh
    max_w = (w - 2) * SS
    if gw * scale > max_w:
        scale = max_w / gw
    font = load_font(SEGMDL2_FONT, max(8, round(max_h * 1.15 * SS * scale)))
    canvas = Image.new("RGBA", (w * SS, h * SS), TRANSPARENT)
    d = ImageDraw.Draw(canvas)
    draw_text_centered(d, glyph, font, (w / 2.0) * SS, y_center * SS, fill)
    return canvas.resize((w, h), Image.BOX)


def bar_geometry_5(x_right, y_bottom, max_h, bar_w, gap):
    """Authentic WP 8.1 5-bar linear staircase rising exactly to max_h (OPTICAL_H)."""
    if max_h == 16:
        heights = [3, 6, 9, 12, 16]
    elif max_h == 22:
        heights = [4, 8, 12, 17, 22]
    else:
        heights = [max(2, round(max_h * (i + 1) / 5.0)) for i in range(5)]
    n_bars = 5
    total_w = n_bars * bar_w + (n_bars - 1) * gap
    x_start = x_right - total_w
    bars = []
    for i in range(n_bars):
        h = heights[i]
        x0 = x_start + i * (bar_w + gap)
        bars.append((x0, y_bottom - h, x0 + bar_w, y_bottom))
    return bars


def level_to_active_bars(level):
    """Map Android 0..4 signal levels cleanly to WP 8.1 5-bar display (4 => full 5/5)."""
    return {0: 0, 1: 1, 2: 2, 3: 3, 4: 5}.get(level, max(0, min(5, level)))


def draw_bars_crisp(img, bars, level, dim_all=False):
    active = 0 if dim_all else level_to_active_bars(level)
    d = ImageDraw.Draw(img)
    for i, (x0, y0, x1, y1) in enumerate(bars):
        color = WHITE if i < active else DIM
        d.rectangle((x0, y0, x1 - 1, y1 - 1), fill=color)


# ---------------------------------------------------------------------------
# Signal & Network Icons (5-bar WP 8.1)
# ---------------------------------------------------------------------------

def make_plain_signal(w, h, level, rtl=False):
    if h >= 32:
        bar_w, gap = 4, 3
        w = max(w, 46)
    else:
        bar_w, gap = 3, 3  # 5*3 + 4*3 = 27px airy WP 8.1 bars
        w = max(w, 37)     # ~+28% wider than old 29px canvas
    img = Image.new("RGBA", (w, h), TRANSPARENT)
    _, y_bottom, max_h, _ = target_vertical_band(h)
    total_w = 5 * bar_w + 4 * gap
    x_right = w - max(2, (w - total_w) // 2)
    bars = bar_geometry_5(x_right, y_bottom, max_h, bar_w, gap)
    draw_bars_crisp(img, bars, level)
    if rtl:
        img = img.transpose(Image.FLIP_LEFT_RIGHT)
    return img


def make_cdma_roam_signal(w, h, level, tag="R"):
    bar_w, gap = 3, 3
    w = max(w, 37)
    img = Image.new("RGBA", (w, h), TRANSPARENT)
    y_top, y_bottom, max_h, _ = target_vertical_band(h)
    total_w = 5 * bar_w + 4 * gap
    x_right = w - max(2, (w - total_w) // 2)
    bars = bar_geometry_5(x_right, y_bottom, max_h, bar_w, gap)
    draw_bars_crisp(img, bars, level)
    f = load_font(FONT_BOLD, round(9.0 * SS))
    img = Image.alpha_composite(
        img,
        draw_text_layer(w, h, lambda d: draw_text_left_top(d, tag, f, bars[0][0] * SS, y_top * SS, WHITE)),
    )
    return img


def make_null_signal(w, h, sim_idx=None, rtl=False):
    y_top, y_bottom, max_h, _ = target_vertical_band(h)

    if h >= 32:
        bar_w, gap, pad_r = 4, 3, 3
        w = max(w, 46)
        b_cx, b_cy, b_r, b_stroke = 10.0, y_top + 5.2, 4.6, 1.65
    elif sim_idx is not None:
        bar_w, gap, pad_r = 3, 3, 3
        w = max(w, 42)
        b_cx, b_cy, b_r, b_stroke = 6.2, y_top + 4.0, 3.6, 1.3
    else:
        bar_w, gap, pad_r = 3, 3, 3
        w = max(w, 38)
        b_cx, b_cy, b_r, b_stroke = 7.8, y_top + 4.2, 3.8, 1.3

    img = Image.new("RGBA", (w, h), TRANSPARENT)
    bars = bar_geometry_5(w - pad_r, y_bottom, max_h, bar_w, gap)
    draw_bars_crisp(img, bars, 0, dim_all=True)

    if sim_idx is not None:
        # Sharp white 'x' clearly separated from the 5 dimmed bars and superscript 1/2
        x_cx = max(4.8, bars[0][0] - 5.0)
        img = Image.alpha_composite(img, draw_x_overlay(w, h, x_cx, y_top + 4.0, 2.5, 1.4, WHITE))
        f_sim = load_font(FONT_SEMI, round(8.0 * SS))
        sx = bars[0][0] + 0.6
        img = Image.alpha_composite(
            img,
            draw_text_layer(w, h, lambda d: draw_text_left_top(d, str(sim_idx), f_sim, sx * SS, (y_top + 0.2) * SS, WHITE)),
        )
    else:
        cut_1x, badge_1x = draw_no_sim_badge(w, h, b_cx, b_cy, b_r, b_stroke, WHITE)
        inv = cut_1x.point(lambda v: 255 - v)
        img.putalpha(ImageChops.multiply(img.split()[3], inv))
        img = Image.alpha_composite(img, badge_1x)

    if rtl:
        img = img.transpose(Image.FLIP_LEFT_RIGHT)
    return img


def make_dual_sim_signal(w, h, level, sim_idx, net_label, roaming=False):
    """5-bar WP 8.1 Dual-SIM signal (3px bar / 3px gap) + slim superscript 1/2 + crisp G/E/3G/H/H+ label."""
    label_text = net_label.upper()
    if len(label_text) >= 2:
        w = max(w, 82)
    else:
        w = max(w, 64)

    img = Image.new("RGBA", (w, h), TRANSPARENT)
    y_top, y_bottom, max_h, y_center = target_vertical_band(h)

    bar_w, gap, pad_r = 3, 3, 3
    bars = bar_geometry_5(w - pad_r, y_bottom, max_h, bar_w, gap)
    draw_bars_crisp(img, bars, level)
    bars_x0 = bars[0][0]

    sim_text = f"{sim_idx}R" if roaming else str(sim_idx)

    def _draw_labels(d):
        sim_sz = 7.8 if not roaming else 7.0
        f_sim = load_font(FONT_SEMI, round(sim_sz * SS))
        # Slim superscript sitting cleanly inside Y_TOP..Y_BOTTOM above bars 0 & 1
        sim_left = (bars_x0 + 0.2) * SS
        draw_text_left_top(d, sim_text, f_sim, sim_left, (y_top + 0.2) * SS, WHITE)

        # Clean straight Segoe-like data label beside bars, aligned on shared center_y
        f_net = load_font(FONT_REG, round((14.2 if label_text in ("3G", "H+") else 15.0) * SS))
        draw_text_right_center(d, label_text, f_net, (bars_x0 - 6.0) * SS, y_center * SS, WHITE)

    img = Image.alpha_composite(img, draw_text_layer(w, h, _draw_labels))
    return img


def make_net_signal(w, h, level, net_label, roaming=False):
    y_top, y_bottom, max_h, y_center = target_vertical_band(h)
    label_text = net_label.upper()

    if h <= 14:
        img = Image.new("RGBA", (w, h), TRANSPARENT)
        bar_w, gap, pad_r = 2, 2, 1
        bars = bar_geometry_5(w - pad_r, y_bottom, max_h, bar_w, gap)
        draw_bars_crisp(img, bars, level)
        bars_x0 = bars[0][0]
        text = f"{label_text}R" if roaming else label_text
        f_net = load_font(FONT_SEMI, round((7.8 if roaming else 9.0) * SS))
        img = Image.alpha_composite(
            img,
            draw_text_layer(w, h, lambda d: draw_text_right_center(d, text, f_net, (bars_x0 - 2.5) * SS, y_center * SS, WHITE)),
        )
        return img

    w = max(w, 48 if roaming or len(label_text) >= 2 else 44)
    img = Image.new("RGBA", (w, h), TRANSPARENT)
    bar_w, gap, pad_r = 3, 3, 3
    bars = bar_geometry_5(w - pad_r, y_bottom, max_h, bar_w, gap)
    draw_bars_crisp(img, bars, level)
    bars_x0 = bars[0][0]

    def _draw_full(d):
        f_sz = 8.4 if len(label_text) >= 2 else 10.2
        f_net = load_font(FONT_SEMI, round(f_sz * SS))
        draw_text_right_top(d, label_text, f_net, (bars_x0 - 2.5) * SS, (y_top - 0.3) * SS, WHITE)
        if roaming:
            f_r = load_font(FONT_SEMI, round(6.8 * SS))
            draw_text_left_top(d, "R", f_r, 1.0 * SS, (y_top + 0.0) * SS, WHITE)

    img = Image.alpha_composite(img, draw_text_layer(w, h, _draw_full))
    return img


def make_standalone_data(w, h, label, rtl=False):
    """Crisp straight WP 8.1 standalone data glyph (G, E, 3G, H, H+, 4G, 1X, LTE, R)."""
    text = label.upper()
    def _draw(d):
        if h <= 13:
            f_sz = 8.2 if len(text) >= 2 else 9.8
            f = load_font(FONT_SEMI, round(f_sz * SS))
            draw_text_centered(d, text, f, (w / 2.0) * SS, (h / 2.0) * SS, WHITE)
        else:
            _, _, max_h, y_center = target_vertical_band(h)
            f_sz = min(max_h * 0.82, 13.0 if len(text) <= 2 else 10.2)
            f = load_font(FONT_SEMI, round(f_sz * SS))
            draw_text_centered(d, text, f, (w / 2.0) * SS, y_center * SS, WHITE)
    img = draw_text_layer(w, h, _draw)
    if rtl:
        img = img.transpose(Image.FLIP_LEFT_RIGHT)
    return img


def make_sim_badge(w, h, sim_idx, accent=False):
    _, _, _, y_center = target_vertical_band(h)
    color = WP_CYAN if accent else WHITE
    f = load_font(FONT_REG, round(15.5 * SS))
    return draw_text_layer(w, h, lambda d: draw_text_centered(d, str(sim_idx), f, (w / 2.0) * SS, y_center * SS, color))


# ---------------------------------------------------------------------------
# Wi-Fi Icon (4 concentric ~92° arcs + bottom dot, exact OPTICAL_H & Y_BOTTOM)
# ---------------------------------------------------------------------------

def make_wifi_icon(w, h, level, is_null=False, is_no_network=False, badge=None):
    y_top, y_bottom, max_h, _ = target_vertical_band(h)
    canvas = Image.new("RGBA", (w * SS, h * SS), TRANSPARENT)
    d = ImageDraw.Draw(canvas)

    scale = max_h / 16.0
    cx = (w / 2.0) * SS
    dot_r = 1.25 * scale * SS
    thick = 1.48 * scale * SS
    cy = (y_bottom - 1.35 * scale) * SS
    # 4 concentric crisp WP 8.1 arcs + bottom dot spanning exactly OPTICAL_H!
    ring_radii = [
        4.15 * scale * SS,
        7.35 * scale * SS,
        10.55 * scale * SS,
        13.75 * scale * SS,
    ]
    arc_half_deg = 46.0  # ~92° total opening
    start_deg = 270.0 - arc_half_deg
    end_deg = 270.0 + arc_half_deg

    def draw_arc_band(r_center, thickness, color):
        r_in = r_center - thickness / 2.0
        r_out = r_center + thickness / 2.0
        steps = 64
        pts = []
        for i in range(steps + 1):
            a = math.radians(start_deg + (end_deg - start_deg) * i / steps)
            pts.append((cx + r_out * math.cos(a), cy + r_out * math.sin(a)))
        for i in range(steps, -1, -1):
            a = math.radians(start_deg + (end_deg - start_deg) * i / steps)
            pts.append((cx + r_in * math.cos(a), cy + r_in * math.sin(a)))
        d.polygon(pts, fill=color)
        cap_r = thickness / 2.0 * 0.96
        for deg in (start_deg, end_deg):
            a = math.radians(deg)
            px = cx + r_center * math.cos(a)
            py = cy + r_center * math.sin(a)
            d.ellipse((px - cap_r, py - cap_r, px + cap_r, py + cap_r), fill=color)

    all_dim = is_null or is_no_network or (badge == "?")
    dot_active = (not all_dim) and (level >= 1)
    d.ellipse((cx - dot_r, cy - dot_r, cx + dot_r, cy + dot_r), fill=WHITE if dot_active else DIM)

    for idx, r_c in enumerate(ring_radii):
        arc_active = (not all_dim) and (level >= idx + 1)
        draw_arc_band(r_c, thick, WHITE if arc_active else DIM)

    img = canvas.resize((w, h), Image.BOX)

    if is_null:
        img = Image.alpha_composite(
            img,
            draw_x_overlay(w, h, 5.2 * (w / 30.0), y_top + 3.2 * scale, 2.2 * scale, 1.45 * scale, WHITE),
        )
    elif badge == "?":
        f_q = load_font(FONT_BOLD, round(13.0 * scale * SS))
        img = Image.alpha_composite(
            img,
            draw_text_layer(w, h, lambda dq: draw_text_centered(dq, "?", f_q, (w / 2.0) * SS, ((y_top + y_bottom) / 2.0) * SS, WHITE)),
        )
    return img


# ---------------------------------------------------------------------------
# Battery & Charging Plug (Authentic Lumia WP 8.1)
# ---------------------------------------------------------------------------

def make_wp81_battery(w, h, level, charging=False):
    """
    Authentic WP 8.1 horizontal battery icon (32x26, strictly aligned to y=5..21, OPTICAL_H=16):
    - Sharp 0dp corners, 2px white frame, small positive cap on right, 1px air-gap to inner fill
    - Smooth fill 0..100% (WP red <=15% when not charging)
    - Charging: crisp flat white 2-prong electric plug DEAD-CENTERED on (body_cx, body_cy)
      with a sharp 1px transparent cutout halo so it pops cleanly even at 100% full white fill!
    """
    y_top, y_bottom, max_h, y_center = target_vertical_band(h)
    img = Image.new("RGBA", (w, h), TRANSPARENT)
    d = ImageDraw.Draw(img)

    # Outer frame coordinates (strict integer pixels, 0dp sharp corners)
    scale = max_h / 16.0
    border = max(2, round(2.0 * scale))
    gap_in = max(1, round(1.0 * scale))
    cap_w = max(3, round(3.0 * scale))
    bx0 = max(1, round(2.0 * scale))
    bx1 = w - cap_w - max(1, round(2.0 * scale))  # for w=32 -> bx1=27
    by0 = y_top
    by1 = y_bottom - 1  # inclusive bottom row = 20 (height = 16px exactly: rows 5..20)

    is_low = (not charging) and (level <= 15)
    frame_color = LOW_RED if (level <= 4 and not charging) else WHITE
    fill_color = LOW_RED if is_low else WHITE

    # Right positive terminal nub (centered vertically on battery body)
    body_cy = (by0 + by1) / 2.0
    cap_half = max(3, round(max_h * 0.24))
    cap_top = int(round(body_cy - cap_half)) + 1
    cap_bot = int(round(body_cy + cap_half))
    d.rectangle((bx1 + 1, cap_top, bx1 + cap_w, cap_bot), fill=frame_color)

    # Crisp 2px outer frame
    d.rectangle((bx0, by0, bx1, by1), outline=frame_color, width=border)

    # 1px transparent air-gap inside border -> inner fill box
    ix0 = bx0 + border + gap_in
    ix1 = bx1 - border - gap_in
    iy0 = by0 + border + gap_in
    iy1 = by1 - border - gap_in
    inner_w = ix1 - ix0 + 1

    if level > 0 and inner_w > 0:
        fw = max(1, round(inner_w * min(100, level) / 100.0))
        d.rectangle((ix0, iy0, ix0 + fw - 1, iy1), fill=fill_color)

    if charging:
        # Authentic Lumia WP 8.1 2-prong wall plug DEAD-CENTERED on the rectangular battery body
        plug_layer = Image.new("RGBA", (w * SS, h * SS), TRANSPARENT)
        pd = ImageDraw.Draw(plug_layer)
        halo = Image.new("L", (w * SS, h * SS), 0)
        hd = ImageDraw.Draw(halo)

        body_cx = (bx0 + bx1 + 1) / 2.0  # for bx0=2, bx1=27 -> exact center 15.0 (half-open [2..28))
        px = body_cx * SS
        ps = scale * SS

        prong_w = 1.45 * ps
        prong_off = 2.0 * ps
        p1x = px - prong_off
        p2x = px + prong_off

        # Vertical bounds stay strictly inside [y_top .. y_bottom] (exact OPTICAL_H=16, Y_BOTTOM=21)
        prong_top = (y_top + 0.05 * scale) * SS
        body_t = (y_top + 4.2 * scale) * SS
        body_b = (y_top + 10.6 * scale) * SS
        shoulder_b = (y_top + 12.1 * scale) * SS
        cord_b = (y_bottom - 0.15 * scale) * SS

        body_hw = 3.85 * ps
        shoulder_hw = 2.2 * ps
        cord_hw = 0.9 * ps

        # Crisp 1px transparent cutout border around every part of the plug
        cut_pad = 1.0 * ps
        hd.rectangle((p1x - prong_w / 2.0 - cut_pad, prong_top - cut_pad, p1x + prong_w / 2.0 + cut_pad, body_t + cut_pad), fill=255)
        hd.rectangle((p2x - prong_w / 2.0 - cut_pad, prong_top - cut_pad, p2x + prong_w / 2.0 + cut_pad, body_t + cut_pad), fill=255)
        hd.rectangle((px - body_hw - cut_pad, body_t - cut_pad, px + body_hw + cut_pad, body_b + cut_pad), fill=255)
        hd.rectangle((px - shoulder_hw - cut_pad, body_b - cut_pad, px + shoulder_hw + cut_pad, shoulder_b + cut_pad), fill=255)
        hd.rectangle((px - cord_hw - cut_pad, shoulder_b - cut_pad, px + cord_hw + cut_pad, cord_b + cut_pad), fill=255)

        halo_1x = halo.resize((w, h), Image.BOX)
        inv = halo_1x.point(lambda v: 0 if v >= 85 else 255 - round(v * 255 / 85))
        img.putalpha(ImageChops.multiply(img.split()[3], inv))

        # Draw flat white Lumia WP 8.1 plug silhouette (dead-centered on body_cx, body_cy)
        pd.rectangle((p1x - prong_w / 2.0, prong_top, p1x + prong_w / 2.0, body_t + 0.5 * ps), fill=WHITE)
        pd.rectangle((p2x - prong_w / 2.0, prong_top, p2x + prong_w / 2.0, body_t + 0.5 * ps), fill=WHITE)
        pd.rectangle((px - body_hw, body_t, px + body_hw, body_b), fill=WHITE)
        pd.rectangle((px - shoulder_hw, body_b - 0.3 * ps, px + shoulder_hw, shoulder_b), fill=WHITE)
        pd.rectangle((px - cord_hw, shoulder_b - 0.3 * ps, px + cord_hw, cord_b), fill=WHITE)

        img = Image.alpha_composite(img, plug_layer.resize((w, h), Image.BOX))

    return img


def make_fw_vertical_battery(w, h, level, charging=False, unknown=False):
    img = Image.new("RGBA", (w, h), TRANSPARENT)
    d = ImageDraw.Draw(img)
    margin_x = 2 if w <= 16 else 3
    margin_y = 2
    cap_h = 2 if h <= 32 else 3
    cap_w = max(5, w - 2 * margin_x - 6)
    bx0, bx1 = margin_x, w - margin_x - 1
    by0, by1 = margin_y + cap_h, h - margin_y - 1
    cap_x0 = (w - cap_w) // 2
    outline_color = LOW_RED if (not unknown and not charging and level == 0) else WHITE
    d.rectangle((cap_x0, margin_y, cap_x0 + cap_w - 1, by0 - 1), fill=outline_color)
    d.rectangle((bx0, by0, bx1, by1), outline=outline_color, width=2)
    ix0, ix1, iy0, iy1 = bx0 + 3, bx1 - 3, by0 + 3, by1 - 3
    if unknown:
        f = load_font(FONT_BOLD, round((w * 0.65) * SS))
        img = Image.alpha_composite(img, draw_text_layer(w, h, lambda dq: draw_text_centered(dq, "?", f, (w / 2.0) * SS, ((by0 + by1 + 1) / 2.0) * SS, WHITE)))
        return img
    if level > 0:
        fc = LOW_RED if (not charging and level <= 15) else WHITE
        fh = max(2, round((iy1 - iy0 + 1) * min(100, level) / 100.0))
        d.rectangle((ix0, iy1 - fh + 1, ix1, iy1), fill=fc)
    return img


# ---------------------------------------------------------------------------
# Secondary Status Icons (Uniform OPTICAL_H & Y_BOTTOM, flat white WP 8.1)
# ---------------------------------------------------------------------------

def make_bluetooth(w, h, connected=False):
    m = render_mdl2_glyph(w, h, "bt")
    if m is not None:
        return m
    y_top, y_bottom, max_h, y_center = target_vertical_band(h)
    canvas = Image.new("RGBA", (w * SS, h * SS), TRANSPARENT)
    d = ImageDraw.Draw(canvas)
    cx = (w / 2.0) * SS
    half_h = (max_h / 2.0 - 0.9) * SS
    rw = min(w * 0.25, max_h * 0.29) * SS
    sw = max(1, round(1.5 * (max_h / 16.0) * SS))
    top_y = y_center * SS - half_h
    bot_y = y_center * SS + half_h
    mid_y = y_center * SS
    pts = [
        (cx - rw * 0.95, mid_y - half_h * 0.48),
        (cx + rw, mid_y + half_h * 0.48),
        (cx, bot_y),
        (cx, top_y),
        (cx + rw, mid_y - half_h * 0.48),
        (cx - rw * 0.95, mid_y + half_h * 0.48),
    ]
    d.line(pts, fill=WHITE, width=sw)
    if connected:
        dr = 1.35 * (max_h / 16.0) * SS
        d.ellipse((cx - rw * 1.55 - dr, mid_y - dr, cx - rw * 1.55 + dr, mid_y + dr), fill=WHITE)
        d.ellipse((cx + rw * 1.55 - dr, mid_y - dr, cx + rw * 1.55 + dr, mid_y + dr), fill=WHITE)
    return canvas.resize((w, h), Image.BOX)


def make_airplane(w, h):
    m = render_mdl2_glyph(w, h, "airplane")
    if m is not None:
        return m
    y_top, y_bottom, max_h, y_center = target_vertical_band(h)
    canvas = Image.new("RGBA", (w * SS, h * SS), TRANSPARENT)
    d = ImageDraw.Draw(canvas)
    cx = (w / 2.0) * SS
    cy = y_center * SS
    s = (max_h / 16.0) * SS
    # Authentic WP 8.1 Lumia status bar airplane pointing RIGHT spanning exact OPTICAL_H (top..bottom)
    pts = [
        (cx + 8.0 * s, cy),            # nose tip (right)
        (cx + 6.2 * s, cy + 1.35 * s),
        (cx + 2.0 * s, cy + 1.35 * s),
        (cx - 1.8 * s, cy + 7.95 * s), # bottom wing tip
        (cx - 3.5 * s, cy + 7.95 * s),
        (cx - 1.3 * s, cy + 1.35 * s),
        (cx - 5.2 * s, cy + 1.2 * s),
        (cx - 6.8 * s, cy + 3.7 * s),  # bottom tail
        (cx - 8.0 * s, cy + 3.7 * s),
        (cx - 6.9 * s, cy),
        (cx - 8.0 * s, cy - 3.7 * s),  # top tail
        (cx - 6.8 * s, cy - 3.7 * s),
        (cx - 5.2 * s, cy - 1.2 * s),
        (cx - 1.3 * s, cy - 1.35 * s),
        (cx - 3.5 * s, cy - 7.95 * s), # top wing tip
        (cx - 1.8 * s, cy - 7.95 * s),
        (cx + 2.0 * s, cy - 1.35 * s),
        (cx + 6.2 * s, cy - 1.35 * s),
    ]
    d.polygon(pts, fill=WHITE)
    return canvas.resize((w, h), Image.BOX)


def make_vibrate(w, h):
    m = render_mdl2_glyph(w, h, "vibrate")
    if m is not None:
        return m
    y_top, y_bottom, max_h, y_center = target_vertical_band(h)
    canvas = Image.new("RGBA", (w * SS, h * SS), TRANSPARENT)
    d = ImageDraw.Draw(canvas)
    cx = (w / 2.0) * SS
    cy = y_center * SS
    s = (max_h / 16.0) * SS
    d.rectangle((cx - 4.0 * s, y_top * SS, cx + 4.0 * s, (y_bottom - 0.4) * SS), outline=WHITE, width=max(1, round(1.5 * s)))
    sw = max(1, round(1.4 * s))
    for sign in (-1, 1):
        d.line((cx + sign * 6.4 * s, cy - 4.4 * s, cx + sign * 6.4 * s, cy + 4.4 * s), fill=WHITE, width=sw)
        d.line((cx + sign * 9.0 * s, cy - 2.6 * s, cx + sign * 9.0 * s, cy + 2.6 * s), fill=WHITE, width=sw)
    return canvas.resize((w, h), Image.BOX)


def make_silent(w, h):
    """Crisp flat WP 8.1 crossed-out bell."""
    m = render_mdl2_glyph(w, h, "silent")
    if m is not None:
        return m
    y_top, y_bottom, max_h, y_center = target_vertical_band(h)
    canvas = Image.new("RGBA", (w * SS, h * SS), TRANSPARENT)
    d = ImageDraw.Draw(canvas)
    cx = (w / 2.0) * SS
    cy = y_center * SS
    s = (max_h / 16.0) * SS
    d.pieslice((cx - 4.9 * s, y_top * SS, cx + 4.9 * s, (y_top + 9.8 * (max_h / 16.0)) * SS), start=180, end=360, fill=WHITE)
    d.rectangle((cx - 4.9 * s, cy - 3.2 * s, cx + 4.9 * s, cy + 3.4 * s), fill=WHITE)
    d.rectangle((cx - 6.6 * s, cy + 3.2 * s, cx + 6.6 * s, cy + 4.8 * s), fill=WHITE)
    d.ellipse((cx - 1.7 * s, cy + 4.5 * s, cx + 1.7 * s, (y_bottom - 0.5) * SS), fill=WHITE)
    mask_erase(canvas, lambda cd: cd.line((cx - 6.6 * s, cy - 6.2 * s, cx + 6.6 * s, cy + 6.2 * s), fill=255, width=max(1, round(3.2 * s))))
    d.line((cx - 6.4 * s, cy - 6.2 * s, cx + 6.4 * s, cy + 6.2 * s), fill=WHITE, width=max(1, round(1.5 * s)))
    return canvas.resize((w, h), Image.BOX)


def make_alarm(w, h):
    """Crisp flat WP 8.1 alarm clock aligned strictly to OPTICAL_H & Y_BOTTOM."""
    m = render_mdl2_glyph(w, h, "alarm")
    if m is not None:
        return m
    y_top, y_bottom, max_h, y_center = target_vertical_band(h)
    canvas = Image.new("RGBA", (w * SS, h * SS), TRANSPARENT)
    d = ImageDraw.Draw(canvas)
    cx = (w / 2.0) * SS
    s = (max_h / 16.0) * SS
    r_out = 6.2 * s
    r_in = 4.65 * s
    cy = (y_bottom - 0.45) * SS - r_out
    d.ellipse((cx - r_out, cy - r_out, cx + r_out, cy + r_out), fill=WHITE)
    mask_erase(canvas, lambda cd: cd.ellipse((cx - r_in, cy - r_in, cx + r_in, cy + r_in), fill=255))
    sw = max(1, round(1.55 * s))
    d.line((cx - 6.6 * s, cy - 4.0 * s, cx - 3.3 * s, (y_top + 0.6) * SS), fill=WHITE, width=sw)
    d.line((cx + 3.3 * s, (y_top + 0.6) * SS, cx + 6.6 * s, cy - 4.0 * s), fill=WHITE, width=sw)
    hs = max(1, round(1.35 * s))
    d.line((cx, cy, cx, cy - 3.6 * s), fill=WHITE, width=hs)
    d.line((cx, cy, cx + 2.7 * s, cy + 1.1 * s), fill=WHITE, width=hs)
    return canvas.resize((w, h), Image.BOX)


def make_gps(w, h):
    """Crisp flat WP 8.1 GPS location pin aligned strictly to OPTICAL_H & Y_BOTTOM."""
    m = render_mdl2_glyph(w, h, "gps")
    if m is not None:
        return m
    y_top, y_bottom, max_h, y_center = target_vertical_band(h)
    canvas = Image.new("RGBA", (w * SS, h * SS), TRANSPARENT)
    d = ImageDraw.Draw(canvas)
    cx = (w / 2.0) * SS
    s = (max_h / 16.0) * SS
    top_y = (y_top + 0.1) * SS
    bot_y = (y_bottom - 0.5) * SS
    r = 5.4 * s
    d.ellipse((cx - r, top_y, cx + r, top_y + 2 * r), fill=WHITE)
    d.polygon([(cx - 4.7 * s, top_y + r * 1.38), (cx, bot_y), (cx + 4.7 * s, top_y + r * 1.38)], fill=WHITE)
    mask_erase(canvas, lambda cd: cd.ellipse((cx - 2.3 * s, top_y + r - 2.3 * s, cx + 2.3 * s, top_y + r + 2.3 * s), fill=255))
    return canvas.resize((w, h), Image.BOX)


def make_headset(w, h):
    """Crisp flat WP 8.1 headphones aligned strictly to OPTICAL_H & Y_BOTTOM."""
    m = render_mdl2_glyph(w, h, "headset")
    if m is not None:
        return m
    y_top, y_bottom, max_h, y_center = target_vertical_band(h)
    canvas = Image.new("RGBA", (w * SS, h * SS), TRANSPARENT)
    d = ImageDraw.Draw(canvas)
    cx = (w / 2.0) * SS
    s = (max_h / 16.0) * SS
    top_y = (y_top + 0.1) * SS
    bot_y = (y_bottom - 0.5) * SS
    r_out = 7.4 * s
    r_in = 5.6 * s
    d.pieslice((cx - r_out, top_y, cx + r_out, top_y + 2 * r_out), start=180, end=360, fill=WHITE)
    mask_erase(canvas, lambda cd: cd.ellipse((cx - r_in, top_y + (r_out - r_in), cx + r_in, top_y + r_out + r_in), fill=255))
    d.rectangle((cx - r_out, top_y + r_out, cx - r_out + 2.7 * s, bot_y), fill=WHITE)
    d.rectangle((cx + r_out - 2.7 * s, top_y + r_out, cx + r_out, bot_y), fill=WHITE)
    return canvas.resize((w, h), Image.BOX)


def make_sync(w, h, error=False):
    m = render_mdl2_glyph(w, h, "sync", fill=LOW_RED if error else WHITE)
    if m is not None:
        return m
    y_top, y_bottom, max_h, y_center = target_vertical_band(h)
    canvas = Image.new("RGBA", (w * SS, h * SS), TRANSPARENT)
    d = ImageDraw.Draw(canvas)
    cx = (w / 2.0) * SS
    cy = y_center * SS
    s = (max_h / 16.0) * SS
    r_out, r_in = 7.4 * s, 5.4 * s
    d.ellipse((cx - r_out, cy - r_out, cx + r_out, cy + r_out), fill=LOW_RED if error else WHITE)
    mask_erase(canvas, lambda cd: (
        cd.ellipse((cx - r_in, cy - r_in, cx + r_in, cy + r_in), fill=255),
        cd.polygon([(cx, cy), (cx + 9 * s, cy - 2 * s), (cx + 5 * s, cy - 9 * s)], fill=255),
        cd.polygon([(cx, cy), (cx - 9 * s, cy + 2 * s), (cx - 5 * s, cy + 9 * s)], fill=255),
    ))
    c_fill = LOW_RED if error else WHITE
    d.polygon([(cx + 3.4 * s, cy - 5.5 * s), (cx + 0.6 * s, cy - 8.0 * s), (cx + 2.1 * s, cy - 3.3 * s)], fill=c_fill)
    d.polygon([(cx - 3.4 * s, cy + 5.5 * s), (cx - 0.6 * s, cy + 8.0 * s), (cx - 2.1 * s, cy + 3.3 * s)], fill=c_fill)
    return canvas.resize((w, h), Image.BOX)


# ---------------------------------------------------------------------------
# Dispatcher for SystemUI, Keyguard, and framework-res
# ---------------------------------------------------------------------------

def classify_systemui(path):
    dirname = os.path.basename(os.path.dirname(path))
    fname = os.path.basename(path)
    rtl = "ldrtl" in dirname

    with Image.open(path) as orig:
        w, h = orig.size

    # 1. SystemUI Battery & Charging Plug (WP 8.1)
    m = re.fullmatch(r"stat_sys_battery_(\d+)\.png", fname)
    if m:
        return make_wp81_battery(w, h, int(m.group(1)), charging=False)
    m = re.fullmatch(r"stat_sys_battery_charge_anim(\d+)\.png", fname)
    if m:
        return make_wp81_battery(w, h, int(m.group(1)), charging=True)
    if fname == "n_status_batterycharging_done.png":
        return make_wp81_battery(w, h, 100, charging=True)

    # 2. Dual-SIM 5-bar signal + network label
    m = re.fullmatch(r"stat_sys_(r_)?signal_([0-4])(?:_fully)?_sim([12])_(3g|g|e|h|hplus|h_plus)\.png", fname)
    if m:
        roaming = bool(m.group(1))
        level = int(m.group(2))
        sim_idx = int(m.group(3))
        net = "H+" if m.group(4) in ("hplus", "h_plus") else m.group(4)
        return make_dual_sim_signal(w, h, level, sim_idx, net, roaming=roaming)

    # 3. Plain 5-bar signal
    m = re.fullmatch(r"(?:stat_sys|ic_sysbar)_signal_([0-4])(?:_fully)?\.png", fname)
    if m:
        return make_plain_signal(w, h, int(m.group(1)), rtl=rtl)

    # 4. Network-labeled single-slot 5-bar signal
    m = re.fullmatch(r"stat_sys_signal_([0-4])_(1x_only|3g_default|1x|3g|g|e|h|hplus)(?:_fully)?(_roam)?\.png", fname)
    if m:
        level = int(m.group(1))
        net_raw = m.group(2)
        roaming = bool(m.group(3))
        net = "1X" if "1x" in net_raw else ("3G" if "3g" in net_raw else ("H+" if net_raw == "hplus" else net_raw.upper()))
        return make_net_signal(w, h, level, net, roaming=roaming)

    # 5. Null / No-SIM / Offline 5-bar signal with '×'
    if fname in (
        "stat_sys_signal_null.png",
        "ic_sysbar_signal_null.png",
        "stat_sys_no_sim.png",
        "stat_sys_nosim.png",
        "status_nosim.png",
        "status_sim_offline.png",
    ):
        return make_null_signal(w, h, sim_idx=None, rtl=rtl)
    m = re.fullmatch(r"(?:stat_sys_signal_null_sim|stat_sys_no_sim)([12])(?:_new)?\.png", fname)
    if m:
        return make_null_signal(w, h, sim_idx=int(m.group(1)), rtl=rtl)

    # 6. Standalone SIM 1/2 badges
    m = re.fullmatch(r"status_sim(one|two)(_accent)?\.png", fname)
    if m:
        return make_sim_badge(w, h, 1 if m.group(1) == "one" else 2, accent=bool(m.group(2)))

    # 7. Standalone Data glyphs (G / E / 3G / H / 4G / LTE / 1X / R)
    m = re.fullmatch(r"stat_sys_data_(?:fully_)?connected_(g|e|3g|h|4g|1x|lte|roam)\.png", fname)
    if m:
        lbl = "R" if m.group(1) == "roam" else m.group(1).upper()
        return make_standalone_data(w, h, lbl, rtl=rtl)

    # 8. Concentric 4-arc WP 8.1 Wi-Fi fan
    m = re.fullmatch(r"(?:stat_sys|ic_sysbar)_wifi_signal_([0-4])(?:_fully)?\.png", fname)
    if m:
        return make_wifi_icon(w, h, int(m.group(1)))
    if fname in ("stat_sys_wifi_signal_null.png", "ic_sysbar_wifi_signal_null.png"):
        return make_wifi_icon(w, h, 0, is_null=True)
    if fname == "stat_sys_wifi_signal_no_network.png":
        return make_wifi_icon(w, h, 0, is_no_network=True)
    if fname == "stat_sys_wifi_signal_sign_in.png":
        return make_wifi_icon(w, h, 0, badge="?")

    # 9. Secondary flat white WP 8.1 status icons (uniform OPTICAL_H & Y_BOTTOM)
    if fname == "stat_sys_data_bluetooth.png":
        return make_bluetooth(w, h, connected=False)
    if fname == "stat_sys_data_bluetooth_connected.png":
        return make_bluetooth(w, h, connected=True)
    if fname == "stat_sys_signal_flightmode.png":
        return make_airplane(w, h)
    if fname == "stat_sys_ringer_vibrate.png":
        return make_vibrate(w, h)
    if fname == "stat_sys_ringer_silent.png":
        return make_silent(w, h)
    if fname == "stat_sys_alarm.png":
        return make_alarm(w, h)
    if fname == "stat_sys_gps_acquiring.png":
        return make_gps(w, h)
    if fname == "stat_sys_headset.png":
        return make_headset(w, h)
    if fname == "stat_sys_sync.png":
        return make_sync(w, h, error=False)
    if fname == "stat_sys_sync_error.png":
        return make_sync(w, h, error=True)

    return None


def sync_keyguard_battery():
    updated = []
    if not os.path.isdir(KEYGUARD_HDPI):
        return updated
    sys_levels = [0, 15, 28, 43, 57, 71, 85, 100]
    for idx, lvl in enumerate(sys_levels):
        for s_pat, d_pat in (
            (f"stat_sys_battery_{lvl}.png", f"status_battery_{idx}.png"),
            (f"stat_sys_battery_charge_anim{lvl}.png", f"status_batterycharging_{idx}.png"),
        ):
            src = os.path.join(SYSTEMUI_HDPI, s_pat)
            dst = os.path.join(KEYGUARD_HDPI, d_pat)
            if os.path.isfile(src) and os.path.isfile(dst):
                shutil.copy2(src, dst)
                updated.append(os.path.relpath(dst, ROOT))
    src_done = os.path.join(SYSTEMUI_HDPI, "stat_sys_battery_charge_anim100.png")
    dst_done = os.path.join(KEYGUARD_HDPI, "status_batterycharging_done.png")
    if os.path.isfile(src_done) and os.path.isfile(dst_done):
        shutil.copy2(src_done, dst_done)
        updated.append(os.path.relpath(dst_done, ROOT))
    return updated


def sync_framework_res():
    updated = []
    fw_pngs = sorted(glob.glob(os.path.join(FRAMEWORK_RES, "drawable-*", "*.png")))
    charge_frame_map = {1: 15, 2: 35, 3: 55, 4: 75, 5: 95}
    for p in fw_pngs:
        fname = os.path.basename(p)
        with Image.open(p) as orig:
            w, h = orig.size
        out_img = None
        m = re.fullmatch(r"stat_sys_battery_(\d+)\.png", fname)
        if m:
            out_img = make_fw_vertical_battery(w, h, int(m.group(1)), charging=False)
        elif fname == "stat_sys_battery_unknown.png":
            out_img = make_fw_vertical_battery(w, h, 0, unknown=True)
        else:
            m = re.fullmatch(r"stat_sys_battery_charge_anim(\d+)\.png", fname)
            if m:
                val = int(m.group(1))
                out_img = make_fw_vertical_battery(w, h, charge_frame_map.get(val, val), charging=True)
        if out_img is None:
            m = re.fullmatch(r"stat_sys_(r_|ra_)?signal_([0-4])_cdma\.png", fname)
            if m:
                kind, lvl = m.group(1), int(m.group(2))
                out_img = make_cdma_roam_signal(w, h, lvl, tag="A" if kind == "ra_" else "R") if kind else make_plain_signal(w, h, lvl)
        if out_img is None:
            m = re.fullmatch(r"stat_sys_signal_evdo_([0-4])\.png", fname)
            if m:
                out_img = make_plain_signal(w, h, int(m.group(1)))
        if out_img is None:
            if fname in ("stat_sys_data_wimax_signal_3_fully.png", "stat_sys_tether_wifi.png"):
                out_img = make_wifi_icon(w, h, 4)
            elif fname == "stat_sys_data_wimax_signal_disconnected.png":
                out_img = make_wifi_icon(w, h, 0, is_null=True)
            elif fname == "stat_notify_wifi_in_range.png":
                out_img = make_wifi_icon(w, h, 0, badge="?")
        if out_img is not None:
            allow_wider = any(k in fname for k in ("signal_", "no_sim", "nosim"))
            if allow_wider:
                assert out_img.size[1] == h and out_img.size[0] >= w, f"Unexpected resize {p}: {out_img.size} vs {(w, h)}"
            else:
                assert out_img.size == (w, h), f"Size mismatch {p}: {out_img.size} != {(w, h)}"
            out_img.save(p, format="PNG", optimize=True)
            updated.append(os.path.relpath(p, ROOT))
    return updated


def load_hdpi(fname):
    with Image.open(os.path.join(SYSTEMUI_HDPI, fname)) as im:
        return im.convert("RGBA").copy()


def build_preview():
    """
    Export assets/preview_status_icons.png:
    1) Full realistic WP 8.1 status bar mockup on #000000 (both 1x and 3x zoomed)
    2) 6x zoomed guide-line alignment strip proving shared Y_TOP / CENTER_Y / Y_BOTTOM
    3) Individual status icon contact sheet (4x zoom)
    """
    f_title = load_font(FONT_SEMI, 22)
    f_sub = load_font(FONT_SEMI, 15)
    f_label = load_font(FONT_REG, 13)
    f_clock = load_font(FONT_REG, 20)

    sheet_w = 1360
    sheet_h = 1120
    sheet = Image.new("RGB", (sheet_w, sheet_h), (12, 12, 12))
    d = ImageDraw.Draw(sheet)

    d.text((24, 16), "WP 8.1 Status Bar Icons — Unified OPTICAL_H (16px/26px, 22px/36px) & Shared Y_BOTTOM", font=f_title, fill=(255, 255, 255))

    # 1) Full realistic WP 8.1 Status Bar Mockup (480px wide -> rendered at 2.5x = 1200px)
    bar_w, bar_h = 480, 34
    bar = Image.new("RGBA", (bar_w, bar_h), (0, 0, 0, 255))
    bd = ImageDraw.Draw(bar)

    def paste_centered(img, x, target_cy=17):
        w, h = img.size
        if h > 27:
            # Scale 36x36 icons down to 26px display band (like SystemUI status_bar_icon_size)
            nw = round(w * 26 / h)
            im2 = img.resize((nw, 26), Image.Resampling.LANCZOS)
        else:
            im2 = img
        bar.alpha_composite(im2, (x, int(round(target_cy - im2.height / 2))))
        return x + im2.width

    # LEFT cluster: [SIM1 5-bar H] [SIM2 5-bar 3G] [Wi-Fi 4-arc]
    cx = 8
    cx = paste_centered(load_hdpi("stat_sys_signal_4_sim1_h.png"), cx) + 5
    cx = paste_centered(load_hdpi("stat_sys_signal_3_sim2_3g.png"), cx) + 7
    cx = paste_centered(load_hdpi("stat_sys_wifi_signal_4.png"), cx) + 5

    # RIGHT cluster: [BT] [Vibrate] [Alarm] [GPS] [Battery 85%] [85%] [12:30]
    rx = bar_w - 8
    clock_str = "12:30"
    cb = bd.textbbox((0, 0), clock_str, font=f_clock)
    cw = cb[2] - cb[0]
    rx -= cw
    bd.text((rx - cb[0], 17 - (cb[3] - cb[1]) / 2 - cb[1]), clock_str, font=f_clock, fill=WHITE)
    rx -= 8

    pct_str = "85%"
    f_pct = load_font(FONT_REG, 17)
    pb = bd.textbbox((0, 0), pct_str, font=f_pct)
    rx -= (pb[2] - pb[0])
    bd.text((rx - pb[0], 17 - (pb[3] - pb[1]) / 2 - pb[1]), pct_str, font=f_pct, fill=WHITE)
    rx -= 6

    for fn in [
        "stat_sys_battery_85.png",
        "stat_sys_gps_acquiring.png",
        "stat_sys_alarm.png",
        "stat_sys_ringer_vibrate.png",
        "stat_sys_data_bluetooth_connected.png",
    ]:
        im = load_hdpi(fn)
        if im.height > 27:
            im = im.resize((round(im.width * 26 / im.height), 26), Image.Resampling.LANCZOS)
        rx -= im.width
        bar.alpha_composite(im, (rx, int(round(17 - im.height / 2))))
        rx -= 6

    # Paste 1x & 2.6x mockup
    d.text((24, 62), "Full WP 8.1 Status Bar Mockup (Left: SIM1/SIM2/Data/Wi-Fi  |  Right: BT/Vibrate/Alarm/GPS/Battery/%/Clock)", font=f_sub, fill=(195, 210, 230))
    bar_up = bar.resize((1200, round(bar_h * 1200 / bar_w)), Image.NEAREST)
    d.rectangle((22, 86, 1226, 86 + bar_up.height + 4), outline=(70, 70, 70))
    sheet.paste(bar_up, (24, 88), bar_up)

    # 2) Zoomed 4x Alignment Guide Strip (fits every hero icon cleanly inside sheet_w)
    d.text((24, 200), "4x Alignment Audit — Shared Y_TOP (green), CENTER_Y (cyan), Y_BOTTOM (green)", font=f_sub, fill=(195, 210, 230))
    guide_names = [
        ("Wi-Fi 4", "stat_sys_wifi_signal_4.png"),
        ("5-Bar", "stat_sys_signal_4.png"),
        ("No SIM1", "stat_sys_no_sim1_new.png"),
        ("No SIM2", "stat_sys_no_sim2_new.png"),
        ("SIM1 H", "stat_sys_signal_4_sim1_h.png"),
        ("Batt 85%", "stat_sys_battery_85.png"),
        ("Plug 0%", "stat_sys_battery_charge_anim0.png"),
        ("Plug 71%", "stat_sys_battery_charge_anim71.png"),
        ("Plug 100%", "stat_sys_battery_charge_anim100.png"),
        ("BT", "stat_sys_data_bluetooth.png"),
        ("Plane", "stat_sys_signal_flightmode.png"),
        ("Vibrate", "stat_sys_ringer_vibrate.png"),
        ("Silent", "stat_sys_ringer_silent.png"),
    ]
    base_y = 236
    scale = 3
    x_cur = 28
    for lbl, fn in guide_names:
        im = load_hdpi(fn)
        up = im.resize((im.width * scale, im.height * scale), Image.NEAREST)
        sheet.paste(up, (x_cur, base_y), up)
        d.text((x_cur, base_y + 27 * scale + 8), lbl, font=f_label, fill=(190, 200, 215))
        x_cur += up.width + 12

    for gx in range(20, x_cur, 10):
        d.line((gx, base_y + 5 * scale, min(gx + 5, x_cur), base_y + 5 * scale), fill=(80, 210, 110), width=1)
        d.line((gx, base_y + 21 * scale - 1, min(gx + 5, x_cur), base_y + 21 * scale - 1), fill=(80, 210, 110), width=1)
    d.line((20, base_y + 13 * scale, x_cur, base_y + 13 * scale), fill=(0, 180, 255), width=1)

    # 3) Contact Sheet (4x Zoom)
    grid_items = [
        "stat_sys_signal_0.png", "stat_sys_signal_1.png", "stat_sys_signal_2.png", "stat_sys_signal_3.png", "stat_sys_signal_4.png",
        "stat_sys_no_sim1_new.png", "stat_sys_no_sim2_new.png", "stat_sys_signal_null.png", "stat_sys_signal_4_sim1_3g.png", "stat_sys_signal_4_sim2_g.png",
        "stat_sys_wifi_signal_0.png", "stat_sys_wifi_signal_1.png", "stat_sys_wifi_signal_2.png", "stat_sys_wifi_signal_3.png", "stat_sys_wifi_signal_4.png",
        "stat_sys_battery_0.png", "stat_sys_battery_15.png", "stat_sys_battery_57.png", "stat_sys_battery_100.png", "stat_sys_battery_charge_anim0.png",
        "stat_sys_battery_charge_anim57.png", "stat_sys_battery_charge_anim100.png", "stat_sys_data_bluetooth.png", "stat_sys_data_bluetooth_connected.png", "stat_sys_signal_flightmode.png",
        "stat_sys_ringer_vibrate.png", "stat_sys_ringer_silent.png", "stat_sys_alarm.png", "stat_sys_gps_acquiring.png", "stat_sys_wifi_signal_null.png",
    ]
    cols = 5
    cell_w, cell_h = 264, 110
    grid_y = 430
    d.text((24, grid_y - 28), "Individual Status Icons (3x Zoom on #000000)", font=f_sub, fill=(195, 210, 230))
    for i, fn in enumerate(grid_items):
        r, c = divmod(i, cols)
        x0 = 24 + c * cell_w
        y0 = grid_y + r * cell_h
        d.rectangle((x0, y0, x0 + cell_w - 10, y0 + cell_h - 10), fill=(0, 0, 0), outline=(42, 42, 42))
        im = load_hdpi(fn)
        sc = 3 if im.height <= 27 else 2
        up = im.resize((im.width * sc, im.height * sc), Image.NEAREST)
        sheet.paste(up, (x0 + 12, y0 + (cell_h - 28 - up.height) // 2 + 2), up)
        bb = im.getbbox()
        bh = (bb[3] - bb[1]) if bb else 0
        d.text((x0 + 8, y0 + cell_h - 28), f"{fn.replace('stat_sys_', '').replace('.png', '')} h={bh}", font=f_label, fill=(175, 185, 200))

    os.makedirs(os.path.dirname(PREVIEW_PATH), exist_ok=True)
    sheet.save(PREVIEW_PATH)


def main():
    all_sys_pngs = sorted(glob.glob(os.path.join(SYSTEMUI_RES, "drawable-*", "*.png")))
    updated = []
    for p in all_sys_pngs:
        out_img = classify_systemui(p)
        if out_img is None:
            continue
        with Image.open(p) as orig:
            orig_size = orig.size
        fname = os.path.basename(p)
        allow_wider = any(k in fname for k in ("signal_", "no_sim", "nosim", "status_sim"))
        if allow_wider:
            assert out_img.size[1] == orig_size[1] and out_img.size[0] >= orig_size[0], (
                f"Unexpected resize {p}: {out_img.size} vs {orig_size}"
            )
        else:
            assert out_img.size == orig_size, f"Size mismatch {p}: {out_img.size} != {orig_size}"
        out_img.save(p, format="PNG", optimize=True)
        updated.append(os.path.relpath(p, ROOT))

    updated.extend(sync_keyguard_battery())
    updated.extend(sync_framework_res())
    build_preview()

    print(f"TOTAL UPDATED: {len(updated)} PNGs")
    print(f"PREVIEW SAVED: {os.path.relpath(PREVIEW_PATH, ROOT)}")

    # Print exact alignment audit
    print("\n=== ALIGNMENT AUDIT ===")
    print(f"  FONT SOURCE: {'segmdl2.ttf' if HAS_SEGMDL2 else '8x supersampled WP 8.1 vectors'}")
    for fn in [
        "stat_sys_battery_100.png",
        "stat_sys_battery_charge_anim0.png",
        "stat_sys_battery_charge_anim71.png",
        "stat_sys_battery_charge_anim100.png",
        "stat_sys_wifi_signal_4.png",
        "stat_sys_signal_4.png",
        "stat_sys_signal_4_sim1_h.png",
        "stat_sys_no_sim1_new.png",
        "stat_sys_data_bluetooth.png",
        "stat_sys_signal_flightmode.png",
        "stat_sys_ringer_vibrate.png",
        "stat_sys_ringer_silent.png",
        "stat_sys_alarm.png",
        "stat_sys_gps_acquiring.png",
        "stat_sys_headset.png",
        "stat_sys_sync.png",
    ]:
        im = load_hdpi(fn)
        bb = im.getbbox()
        print(f"  {fn:36s} size={str(im.size):9s} bbox={str(bb):18s} h={bb[3]-bb[1]:2d} cy={(bb[1]+bb[3])/2:.1f}")


if __name__ == "__main__":
    main()
