#!/usr/bin/env python3
"""
Generate authentic, geometrically aligned Windows Phone 8.1 status bar icons
for Nokia X2 (SystemUI, Keyguard Lockscreen, and framework-res):

- Single source of truth: measures center_y and content_bbox of
  decompiled/SystemUI/res/drawable-hdpi-v4/stat_sys_battery_100.png
- Dual-SIM & single-SIM stepped vertical signal bars (#FFFFFF active, #66FFFFFF inactive)
  with airy WP 8.1 bar widths & spacing, clean SIM 1/2 superscript digits,
  and crisp network labels (G/E/3G/H/H+) aligned to Pin's center_y & bottom baseline
- No-SIM / null signal icons with dimmed bars + crisp white '×' at top-left
- Concentric WP 8.1 Wi-Fi fan icons (dot + 3 arcs) shifted/scaled to match Pin's
  exact center_y & bottom baseline
- 100% Lockscreen sync: copies SystemUI WP 8.1 battery/charging PNGs into
  decompiled/Keyguard/res/drawable-hdpi-v4/status_battery_*.png
- Syncs framework-res status battery, CDMA/EVDO/WiMAX signal, and Wi-Fi icons
  preserving each original file's exact WxH canvas dimensions
- Never modifies SystemUI's own stat_sys_battery_*.png reference files
- Exports preview sheet assets/preview_status_icons.png with a hero side-by-side
  alignment strip: [Wi-Fi] [Dual-SIM Signal] [Battery] on a shared center_y guide
"""

import glob
import math
import os
import re
import shutil
from PIL import Image, ImageDraw, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SYSTEMUI_RES = os.path.join(ROOT, "decompiled", "SystemUI", "res")
KEYGUARD_HDPI = os.path.join(ROOT, "decompiled", "Keyguard", "res", "drawable-hdpi-v4")
FRAMEWORK_RES = os.path.join(ROOT, "decompiled", "framework-res", "res")
BATTERY_REF_PATH = os.path.join(SYSTEMUI_RES, "drawable-hdpi-v4", "stat_sys_battery_100.png")
PREVIEW_PATH = os.path.join(ROOT, "assets", "preview_status_icons.png")

FONT_SEMI = os.path.join(ROOT, "assets", "fonts", "OpenSans-SemiBold.ttf")
FONT_BOLD = os.path.join(ROOT, "assets", "fonts", "OpenSans-Bold.ttf")
FONT_REG = os.path.join(ROOT, "assets", "fonts", "OpenSans-Regular.ttf")

WHITE = (255, 255, 255, 255)
DIM = (255, 255, 255, 0x66)  # #66FFFFFF
SUBTLE_WHITE = (255, 255, 255, 235)
LOW_RED = (229, 20, 0, 255)     # WP 8.1 red accent
WP_CYAN = (27, 161, 226, 255)  # WP 8.1 cyan accent
TRANSPARENT = (0, 0, 0, 0)

SS = 8  # Supersampling scale for ultra-crisp arcs and glyphs


def load_font(path, size):
    return ImageFont.truetype(path, size)


def measure_battery_reference():
    """Measure the exact geometry of SystemUI's stat_sys_battery_100.png."""
    with Image.open(BATTERY_REF_PATH) as orig:
        im = orig.convert("RGBA")
        cw, ch = im.size
        bbox = im.getbbox()
    if bbox is None:
        raise RuntimeError(f"Battery reference image is empty: {BATTERY_REF_PATH}")
    top, bottom = bbox[1], bbox[3]
    content_h = bottom - top
    center_y = (top + bottom) / 2.0
    return {
        "canvas_w": cw,
        "canvas_h": ch,
        "bbox": bbox,
        "top": top,
        "bottom": bottom,
        "content_h": content_h,
        "center_y": center_y,
        "center_y_ratio": center_y / ch,
        "content_h_ratio": content_h / ch,
    }


def target_vertical_band(canvas_h, ref):
    """
    Compute integer (y_top, y_bottom, max_h, center_y) aligned to the battery reference.
    - Phone status bar canvases (26px and 27px) share Pin's exact pixel band (top=5, bottom=21, h=16, cy=13.0).
    - Smaller/larger canvases (13px, 36px, 38px) scale proportionally from Pin's ratios.
    """
    if canvas_h in (ref["canvas_h"], ref["canvas_h"] + 1):
        y_top = ref["top"]
        y_bottom = ref["bottom"]
        max_h = y_bottom - y_top
        return y_top, y_bottom, max_h, (y_top + y_bottom) / 2.0

    scaled_h = max(6, round(canvas_h * ref["content_h_ratio"]))
    # Prefer matching parity with canvas_h so center_y hits an exact half-step
    if canvas_h % 2 == 0 and scaled_h % 2 != 0:
        scaled_h += 1
    elif canvas_h % 2 == 1 and scaled_h % 2 == 0:
        scaled_h += 1
    scaled_cy = canvas_h * ref["center_y_ratio"]
    y_top = round(scaled_cy - scaled_h / 2.0)
    y_bottom = y_top + scaled_h
    return y_top, y_bottom, scaled_h, (y_top + y_bottom) / 2.0


def draw_text_centered(draw, text, font, cx, cy, fill):
    bbox = draw.textbbox((0, 0), text, font=font)
    tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
    x = cx - tw / 2 - bbox[0]
    y = cy - th / 2 - bbox[1]
    draw.text((x, y), text, font=font, fill=fill)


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


def bar_geometry(x_right, y_bottom, max_h, bar_w, gap, n_bars=4):
    """Compute integer pixel-snapped bar rectangles (x0, y0, x1, y1) from shortest to tallest."""
    bars = []
    if n_bars == 4 and max_h == 16:
        # Exact +4px linear staircase matching authentic WP 8.1 geometry
        heights = [4, 8, 12, 16]
    elif n_bars == 4:
        ratios = [0.26, 0.50, 0.75, 1.00]
        heights = [max(2, round(max_h * r)) for r in ratios]
    else:
        heights = [max(2, round(max_h * (i + 1) / n_bars)) for i in range(n_bars)]

    total_w = n_bars * bar_w + (n_bars - 1) * gap
    x_start = x_right - total_w
    for i in range(n_bars):
        h = heights[i]
        x0 = x_start + i * (bar_w + gap)
        x1 = x0 + bar_w
        y1 = y_bottom
        y0 = y1 - h
        bars.append((x0, y0, x1, y1))
    return bars


def draw_bars_pixel_crisp(img, bars, level, dim_all=False, active_color=WHITE, inactive_color=DIM):
    """Draw strictly integer pixel-aligned stepped bars directly on 1x RGBA canvas."""
    draw = ImageDraw.Draw(img)
    for i, (x0, y0, x1, y1) in enumerate(bars):
        is_active = (not dim_all) and (i < level)
        color = active_color if is_active else inactive_color
        draw.rectangle((x0, y0, x1 - 1, y1 - 1), fill=color)


def draw_x_overlay(w, h, cx, cy, arm, stroke, fill=WHITE):
    """Draw crisp supersampled '×' mark as an RGBA layer."""
    layer = Image.new("RGBA", (w * SS, h * SS), TRANSPARENT)
    d = ImageDraw.Draw(layer)
    scx, scy = cx * SS, cy * SS
    sa = arm * SS
    sw = max(1, round(stroke * SS))
    d.line((scx - sa, scy - sa, scx + sa, scy + sa), fill=fill, width=sw)
    d.line((scx - sa, scy + sa, scx + sa, scy - sa), fill=fill, width=sw)
    r = sw / 2
    for px, py in (
        (scx - sa, scy - sa),
        (scx + sa, scy + sa),
        (scx - sa, scy + sa),
        (scx + sa, scy - sa),
    ):
        d.ellipse((px - r, py - r, px + r, py + r), fill=fill)
    return layer.resize((w, h), Image.BOX)


def draw_text_layer(w, h, draw_fn):
    layer = Image.new("RGBA", (w * SS, h * SS), TRANSPARENT)
    d = ImageDraw.Draw(layer)
    draw_fn(d)
    return layer.resize((w, h), Image.BOX)


def make_plain_signal(w, h, level, ref, rtl=False):
    """Single-SIM / plain stepped WP 8.1 signal bars aligned to Pin's center_y."""
    img = Image.new("RGBA", (w, h), TRANSPARENT)
    y_top, y_bottom, max_h, _ = target_vertical_band(h, ref)

    if h >= 32:
        bar_w = 5 if w >= 34 else 4
        gap = 3
        total_w = 4 * bar_w + 3 * gap
        x_right = w - max(1, (w - total_w) // 2)
    else:
        # 29x26 -> bar_w=4, gap=3 (25px wide, 2px left/right margins)
        bar_w, gap = 4, 3
        total_w = 4 * bar_w + 3 * gap
        x_right = w - max(1, (w - total_w) // 2)

    bars = bar_geometry(x_right, y_bottom, max_h, bar_w, gap, 4)
    draw_bars_pixel_crisp(img, bars, level)
    if rtl:
        img = img.transpose(Image.FLIP_LEFT_RIGHT)
    return img


def make_cdma_roam_signal(w, h, level, ref, tag="R"):
    """Framework CDMA roaming / active-roaming signal icons (28x38)."""
    img = Image.new("RGBA", (w, h), TRANSPARENT)
    y_top, y_bottom, max_h, _ = target_vertical_band(h, ref)
    bar_w, gap = 4, 3
    total_w = 4 * bar_w + 3 * gap
    x_right = w - max(1, (w - total_w) // 2)
    bars = bar_geometry(x_right, y_bottom, max_h, bar_w, gap, 4)
    draw_bars_pixel_crisp(img, bars, level)

    def _draw_tag(d):
        f = load_font(FONT_BOLD, round(9.5 * SS))
        draw_text_left_top(d, tag, f, (bars[0][0]) * SS, y_top * SS, WHITE)

    img = Image.alpha_composite(img, draw_text_layer(w, h, _draw_tag))
    return img


def make_null_signal(w, h, ref, sim_idx=None, rtl=False):
    """Dimmed stepped WP 8.1 bars + crisp white '×' at top-left (optional SIM digit)."""
    img = Image.new("RGBA", (w, h), TRANSPARENT)
    y_top, y_bottom, max_h, _ = target_vertical_band(h, ref)

    if h >= 32:
        bar_w, gap, pad_r = 5, 3, 4
        x_cx, x_cy, x_arm, x_stroke = 10.0, y_top + 5.5, 3.6, 2.0
    elif w <= 18:
        # 18x27 narrow no_sim icon
        bar_w, gap, pad_r = 3, 1, 1
        x_cx, x_cy, x_arm, x_stroke = 4.6, y_top + 3.8, 2.4, 1.5
    elif w <= 20:
        # 20x26 status_nosim
        bar_w, gap, pad_r = 3, 2, 1
        x_cx, x_cy, x_arm, x_stroke = 4.5, y_top + 3.8, 2.4, 1.5
    elif w <= 26:
        # 26x27 Dual-SIM null/no-sim icons — airy bars with non-overlapping '×' and '1'/'2'
        bar_w, gap, pad_r = 3, 2, 1
        x_cx, x_cy, x_arm, x_stroke = 4.4, y_top + 3.6, 2.3, 1.45
    elif w <= 29:
        # 28x26 / 29x26 offline / RTL null
        bar_w, gap, pad_r = (4, 2, 2) if w == 28 else (4, 3, 2)
        x_cx, x_cy, x_arm, x_stroke = 5.8, y_top + 3.8, 2.6, 1.6
    else:
        # Wide null/nosim icons (36x26, 38x27)
        bar_w, gap, pad_r = 4, 3, 2
        x_cx = 6.2 if w <= 36 else 7.2
        x_cy, x_arm, x_stroke = y_top + 3.8, 2.8, 1.7

    bars = bar_geometry(w - pad_r, y_bottom, max_h, bar_w, gap, 4)
    draw_bars_pixel_crisp(img, bars, 0, dim_all=True)

    x_layer = draw_x_overlay(w, h, x_cx, x_cy, x_arm, x_stroke, WHITE)
    img = Image.alpha_composite(img, x_layer)

    if sim_idx is not None:
        # Place crisp small SIM digit cleanly between '×' and bar 2, above bar 1
        f_sim = load_font(FONT_BOLD, round(7.6 * SS))

        def _draw_sim(d):
            if w <= 26:
                draw_text_left_top(d, str(sim_idx), f_sim, 10.6 * SS, (y_top + 0.2) * SS, SUBTLE_WHITE)
            else:
                draw_text_left_top(d, str(sim_idx), f_sim, 14.2 * SS, (y_top + 0.2) * SS, SUBTLE_WHITE)

        img = Image.alpha_composite(img, draw_text_layer(w, h, _draw_sim))

    if rtl:
        img = img.transpose(Image.FLIP_LEFT_RIGHT)
    return img


def make_dual_sim_signal(w, h, level, sim_idx, net_label, ref, roaming=False):
    """
    Airy WP 8.1 combined Dual-SIM signal + network label (G/E/3G/H/H+) + clean SIM digit (1/2).
    Canvas: 77x27 (3G) or 59x27 (H/G/E/H+), vertically aligned to Pin's exact band (y=5..21, cy=13.0).
    """
    img = Image.new("RGBA", (w, h), TRANSPARENT)
    y_top, y_bottom, max_h, y_center = target_vertical_band(h, ref)

    # Spacious WP 8.1 bar width & gap (4px wide, 3px gap -> 25px total)
    bar_w, gap, pad_r = 4, 3, 2
    bars = bar_geometry(w - pad_r, y_bottom, max_h, bar_w, gap, 4)
    draw_bars_pixel_crisp(img, bars, level)

    bars_x0 = bars[0][0]
    label_text = net_label.upper()
    sim_text = f"{sim_idx}R" if roaming else str(sim_idx)

    def _draw_labels(d):
        # Clean superscript SIM digit sitting comfortably in the staircase pocket above bars 0 & 1
        sim_font_sz = 8.4 if not roaming else 7.6
        f_sim = load_font(FONT_BOLD, round(sim_font_sz * SS))
        sim_right = (bars_x0 + 10.2) * SS if not roaming else (bars_x0 + 11.4) * SS
        draw_text_right_top(d, sim_text, f_sim, sim_right, y_top * SS, WHITE)

        # Clean WP 8.1 network label centered vertically on Pin's center_y with generous gap before bars
        if label_text in ("3G", "H+"):
            f_net = load_font(FONT_SEMI, round(15.0 * SS))
            net_right = (bars_x0 - 7.5) * SS
        else:
            f_net = load_font(FONT_SEMI, round(15.5 * SS))
            net_right = (bars_x0 - 7.5) * SS
        draw_text_right_center(d, label_text, f_net, net_right, y_center * SS, WHITE)

    img = Image.alpha_composite(img, draw_text_layer(w, h, _draw_labels))
    return img


def make_net_signal(w, h, level, net_label, ref, roaming=False):
    """
    Single-slot signal icons with network label (3G / 1X / G / E / H / H+) in WP 8.1 style.
    Supports full height (36x26, 40x27) and compact split height (40x13).
    """
    img = Image.new("RGBA", (w, h), TRANSPARENT)
    y_top, y_bottom, max_h, y_center = target_vertical_band(h, ref)
    label_text = net_label.upper()

    if h <= 14:
        # Compact 40x13 split icon — still airy with 2px gap
        bar_w, gap, pad_r = 3, 2, 1
        bars = bar_geometry(w - pad_r, y_bottom, max_h, bar_w, gap, 4)
        draw_bars_pixel_crisp(img, bars, level)
        bars_x0 = bars[0][0]

        def _draw_compact(d):
            text = f"{label_text}R" if roaming else label_text
            f_sz = 8.2 if roaming else 9.6
            f_net = load_font(FONT_BOLD, round(f_sz * SS))
            draw_text_right_center(d, text, f_net, (bars_x0 - 2.8) * SS, y_center * SS, WHITE)

        img = Image.alpha_composite(img, draw_text_layer(w, h, _draw_compact))
        return img

    # Full height (36x26 or 40x27) — leave clean room for label on the left
    if w >= 40:
        bar_w, gap, pad_r = 4, 2, 2
    else:
        bar_w, gap, pad_r = 3, 2, 2
    bars = bar_geometry(w - pad_r, y_bottom, max_h, bar_w, gap, 4)
    draw_bars_pixel_crisp(img, bars, level)
    bars_x0 = bars[0][0]

    def _draw_full(d):
        if w >= 40:
            f_sz = 8.8 if len(label_text) >= 2 else 11.2
            f_net = load_font(FONT_BOLD, round(f_sz * SS))
            draw_text_left_top(d, label_text, f_net, 1.0 * SS, y_top * SS, WHITE)
            if roaming:
                f_r = load_font(FONT_BOLD, round(7.4 * SS))
                rx = (13.6 if len(label_text) >= 2 else 10.2) * SS
                draw_text_left_top(d, "R", f_r, rx, (y_top + 0.3) * SS, WHITE)
        else:
            f_sz = 8.4 if len(label_text) >= 2 else 10.6
            f_net = load_font(FONT_BOLD, round(f_sz * SS))
            draw_text_left_top(d, label_text, f_net, 1.0 * SS, y_top * SS, WHITE)

    img = Image.alpha_composite(img, draw_text_layer(w, h, _draw_full))
    return img


def make_sim_badge(w, h, sim_idx, ref, accent=False):
    """Minimal WP 8.1 SIM digit badge centered vertically on Pin's center_y."""
    _, _, _, y_center = target_vertical_band(h, ref)
    color = WP_CYAN if accent else WHITE

    def _draw(d):
        f = load_font(FONT_SEMI, round(16.5 * SS))
        draw_text_centered(d, str(sim_idx), f, (w / 2.0) * SS, y_center * SS, color)

    return draw_text_layer(w, h, _draw)


def make_wifi_icon(w, h, level, ref, is_null=False, is_no_network=False, badge=None):
    """
    Authentic Windows Phone 8.1 concentric Wi-Fi fan icon:
    - Solid dot at bottom + 3 smooth concentric arcs
    - Strictly aligned so top outer edge, bottom dot edge, and center_y match
      Pin and Signal bars (e.g. y_top=5, y_bottom=21, height=16, center_y=13.0 on 30x26).
    """
    y_top, y_bottom, max_h, _ = target_vertical_band(h, ref)
    canvas = Image.new("RGBA", (w * SS, h * SS), TRANSPARENT)
    d = ImageDraw.Draw(canvas)

    # Scale fan geometry cleanly from the target height so top & bottom hit exact baseline
    scale = max_h / 16.0
    cx = (w / 2.0) * SS
    # Keep exact vertical band (avoid fractional bleed into row y_bottom)
    dot_r = 1.85 * scale * SS
    thick = 1.95 * scale * SS
    cy = (y_bottom - 1.9 * scale) * SS
    ring_radii = [5.05 * scale * SS, 8.95 * scale * SS, 12.85 * scale * SS]
    arc_half_deg = 50.0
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
        cap_r = thickness / 2.0 * 0.98
        for deg in (start_deg, end_deg):
            a = math.radians(deg)
            px = cx + r_center * math.cos(a)
            py = cy + r_center * math.sin(a)
            d.ellipse((px - cap_r, py - cap_r, px + cap_r, py + cap_r), fill=color)

    all_dim = is_null or is_no_network or (badge == "?")
    dot_active = (not all_dim) and (level >= 1)
    d.ellipse((cx - dot_r, cy - dot_r, cx + dot_r, cy + dot_r), fill=WHITE if dot_active else DIM)

    for idx, r_c in enumerate(ring_radii):
        arc_active = (not all_dim) and (level >= idx + 2)
        draw_arc_band(r_c, thick, WHITE if arc_active else DIM)

    img = canvas.resize((w, h), Image.BOX)

    if is_null:
        x_cx = 5.4 * (w / 30.0)
        x_cy = y_top + 3.2 * scale
        x_layer = draw_x_overlay(w, h, x_cx, x_cy, 2.3 * scale, 1.5 * scale, WHITE)
        img = Image.alpha_composite(img, x_layer)
    elif badge == "?":
        def _draw_q(dq):
            f_q = load_font(FONT_BOLD, round(13.5 * scale * SS))
            draw_text_centered(dq, "?", f_q, (w / 2.0) * SS, ((y_top + y_bottom) / 2.0) * SS, WHITE)
        img = Image.alpha_composite(img, draw_text_layer(w, h, _draw_q))

    return img


def make_fw_vertical_battery(w, h, level, charging=False, unknown=False):
    """
    Clean flat WP 8.1 vertical battery icon for framework-res (preserving exact 15x32 or 22x38 WxH).
    """
    img = Image.new("RGBA", (w, h), TRANSPARENT)
    d = ImageDraw.Draw(img)

    margin_x = 2 if w <= 16 else 3
    margin_y = 2
    cap_h = 2 if h <= 32 else 3
    cap_w = max(5, w - 2 * margin_x - 6)
    body_x0 = margin_x
    body_x1 = w - margin_x - 1
    body_y0 = margin_y + cap_h
    body_y1 = h - margin_y - 1

    # Top battery terminal cap
    cap_x0 = (w - cap_w) // 2
    cap_x1 = cap_x0 + cap_w - 1
    outline_color = LOW_RED if (not unknown and not charging and level == 0) else WHITE
    d.rectangle((cap_x0, margin_y, cap_x1, body_y0 - 1), fill=outline_color)

    # Crisp 2px flat rectangular outline
    stroke = 2
    d.rectangle((body_x0, body_y0, body_x1, body_y1), outline=outline_color, width=stroke)

    inner_x0 = body_x0 + stroke + 1
    inner_x1 = body_x1 - stroke - 1
    inner_y0 = body_y0 + stroke + 1
    inner_y1 = body_y1 - stroke - 1
    inner_h = inner_y1 - inner_y0 + 1

    if unknown:
        def _draw_q(dq):
            f = load_font(FONT_BOLD, round((w * 0.65) * SS))
            draw_text_centered(dq, "?", f, (w / 2.0) * SS, ((body_y0 + body_y1 + 1) / 2.0) * SS, WHITE)
        img = Image.alpha_composite(img, draw_text_layer(w, h, _draw_q))
        return img

    if level > 0:
        fill_color = LOW_RED if (not charging and level <= 15) else WHITE
        fill_h = max(2, round(inner_h * min(100, level) / 100.0))
        d.rectangle((inner_x0, inner_y1 - fill_h + 1, inner_x1, inner_y1), fill=fill_color)

    if charging:
        # Crisp WP 8.1 cyan lightning bolt centered inside the body
        bolt_layer = Image.new("RGBA", (w * SS, h * SS), TRANSPARENT)
        bd = ImageDraw.Draw(bolt_layer)
        cx = (w / 2.0) * SS
        cy = ((body_y0 + body_y1 + 1) / 2.0) * SS
        bw = (body_x1 - body_x0) * 0.36 * SS
        bh = (body_y1 - body_y0) * 0.40 * SS
        pts = [
            (cx + bw * 0.25, cy - bh),
            (cx - bw * 0.85, cy + bh * 0.08),
            (cx - bw * 0.05, cy + bh * 0.08),
            (cx - bw * 0.25, cy + bh),
            (cx + bw * 0.85, cy - bh * 0.08),
            (cx + bw * 0.05, cy - bh * 0.08),
        ]
        bd.polygon(pts, fill=WP_CYAN, outline=(0, 0, 0, 220))
        img = Image.alpha_composite(img, bolt_layer.resize((w, h), Image.BOX))

    return img


def classify_systemui(path, ref):
    """Return rendered PIL.Image for a matched SystemUI status icon path, or None."""
    dirname = os.path.basename(os.path.dirname(path))
    fname = os.path.basename(path)
    rtl = "ldrtl" in dirname

    # Never touch SystemUI battery icons (they are our single source of truth!)
    if "battery" in fname or "batt" in fname:
        return None

    with Image.open(path) as orig:
        w, h = orig.size

    # 1. Dual-SIM combined signal + network icons (supports G/E/3G/H/H+)
    m = re.fullmatch(r"stat_sys_(r_)?signal_([0-4])(?:_fully)?_sim([12])_(3g|g|e|h|hplus|h_plus)\.png", fname)
    if m:
        roaming = bool(m.group(1))
        level = int(m.group(2))
        sim_idx = int(m.group(3))
        net_raw = m.group(4)
        net = "H+" if net_raw in ("hplus", "h_plus") else net_raw
        return make_dual_sim_signal(w, h, level, sim_idx, net, ref, roaming=roaming)

    # 2. Plain signal bars
    m = re.fullmatch(r"(?:stat_sys|ic_sysbar)_signal_([0-4])(?:_fully)?\.png", fname)
    if m:
        return make_plain_signal(w, h, int(m.group(1)), ref, rtl=rtl)

    # 3. Network-labeled single-slot signal bars
    m = re.fullmatch(r"stat_sys_signal_([0-4])_(1x_only|3g_default|1x|3g|g|e|h|hplus)(?:_fully)?(_roam)?\.png", fname)
    if m:
        level = int(m.group(1))
        net_raw = m.group(2)
        roaming = bool(m.group(3))
        if "1x" in net_raw:
            net = "1X"
        elif "3g" in net_raw:
            net = "3G"
        elif net_raw == "hplus":
            net = "H+"
        else:
            net = net_raw.upper()
        return make_net_signal(w, h, level, net, ref, roaming=roaming)

    # 4. Null / No-SIM / Offline signal icons
    if fname in (
        "stat_sys_signal_null.png",
        "ic_sysbar_signal_null.png",
        "stat_sys_no_sim.png",
        "stat_sys_nosim.png",
        "status_nosim.png",
        "status_sim_offline.png",
    ):
        return make_null_signal(w, h, ref, sim_idx=None, rtl=rtl)

    m = re.fullmatch(r"(?:stat_sys_signal_null_sim|stat_sys_no_sim)([12])(?:_new)?\.png", fname)
    if m:
        return make_null_signal(w, h, ref, sim_idx=int(m.group(1)), rtl=rtl)

    # 5. Standalone SIM 1 / SIM 2 status badges
    m = re.fullmatch(r"status_sim(one|two)(_accent)?\.png", fname)
    if m:
        sim_idx = 1 if m.group(1) == "one" else 2
        return make_sim_badge(w, h, sim_idx, ref, accent=bool(m.group(2)))

    # 6. Wi-Fi signal icons
    m = re.fullmatch(r"(?:stat_sys|ic_sysbar)_wifi_signal_([0-4])(?:_fully)?\.png", fname)
    if m:
        return make_wifi_icon(w, h, int(m.group(1)), ref)

    if fname in ("stat_sys_wifi_signal_null.png", "ic_sysbar_wifi_signal_null.png"):
        return make_wifi_icon(w, h, 0, ref, is_null=True)

    if fname == "stat_sys_wifi_signal_no_network.png":
        return make_wifi_icon(w, h, 0, ref, is_no_network=True)

    if fname == "stat_sys_wifi_signal_sign_in.png":
        return make_wifi_icon(w, h, 0, ref, badge="?")

    return None


def sync_keyguard_battery():
    """Copy SystemUI's WP 8.1 battery & charging icons directly into Keyguard Lockscreen."""
    updated = []
    if not os.path.isdir(KEYGUARD_HDPI):
        return updated

    sys_levels = [0, 15, 28, 43, 57, 71, 85, 100]
    src_dir = os.path.join(SYSTEMUI_RES, "drawable-hdpi-v4")
    for idx, lvl in enumerate(sys_levels):
        src = os.path.join(src_dir, f"stat_sys_battery_{lvl}.png")
        dst = os.path.join(KEYGUARD_HDPI, f"status_battery_{idx}.png")
        if os.path.isfile(src) and os.path.isfile(dst):
            shutil.copy2(src, dst)
            updated.append(os.path.relpath(dst, ROOT))

        src_c = os.path.join(src_dir, f"stat_sys_battery_charge_anim{lvl}.png")
        dst_c = os.path.join(KEYGUARD_HDPI, f"status_batterycharging_{idx}.png")
        if os.path.isfile(src_c) and os.path.isfile(dst_c):
            shutil.copy2(src_c, dst_c)
            updated.append(os.path.relpath(dst_c, ROOT))

    src_done = os.path.join(src_dir, "stat_sys_battery_charge_anim100.png")
    dst_done = os.path.join(KEYGUARD_HDPI, "status_batterycharging_done.png")
    if os.path.isfile(src_done) and os.path.isfile(dst_done):
        shutil.copy2(src_done, dst_done)
        updated.append(os.path.relpath(dst_done, ROOT))

    return updated


def sync_framework_res(ref):
    """Update framework-res battery, CDMA/EVDO/WiMAX signal, and Wi-Fi icons preserving exact WxH."""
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
                lvl = charge_frame_map.get(val, val)
                out_img = make_fw_vertical_battery(w, h, lvl, charging=True)

        if out_img is None:
            m = re.fullmatch(r"stat_sys_(r_|ra_)?signal_([0-4])_cdma\.png", fname)
            if m:
                kind = m.group(1)
                lvl = int(m.group(2))
                if kind == "ra_":
                    out_img = make_cdma_roam_signal(w, h, lvl, ref, tag="A")
                elif kind == "r_":
                    out_img = make_cdma_roam_signal(w, h, lvl, ref, tag="R")
                else:
                    out_img = make_plain_signal(w, h, lvl, ref)

        if out_img is None:
            m = re.fullmatch(r"stat_sys_signal_evdo_([0-4])\.png", fname)
            if m:
                out_img = make_plain_signal(w, h, int(m.group(1)), ref)

        if out_img is None:
            if fname == "stat_sys_data_wimax_signal_3_fully.png":
                out_img = make_wifi_icon(w, h, 4, ref)
            elif fname == "stat_sys_data_wimax_signal_disconnected.png":
                out_img = make_wifi_icon(w, h, 0, ref, is_null=True)
            elif fname == "stat_notify_wifi_in_range.png":
                out_img = make_wifi_icon(w, h, 0, ref, badge="?")
            elif fname == "stat_sys_tether_wifi.png":
                out_img = make_wifi_icon(w, h, 4, ref)

        if out_img is not None:
            assert out_img.size == (w, h), f"Size mismatch for {p}: {out_img.size} != {(w, h)}"
            out_img.save(p, format="PNG", optimize=True)
            updated.append(os.path.relpath(p, ROOT))

    return updated


def build_preview(preview_map, ref):
    """
    Export assets/preview_status_icons.png:
    - Top Hero Section: [Wi-Fi] [Dual-SIM Signal] [Battery] side-by-side horizontally
      with both clean view and shared center_y / top / bottom guide-line overlay.
    - Lower Section: 4x zoomed contact sheet of representative status icons.
    """
    with Image.open(BATTERY_REF_PATH) as bim:
        batt_100 = bim.convert("RGBA").copy()
    chg_path = os.path.join(SYSTEMUI_RES, "drawable-hdpi-v4", "stat_sys_battery_charge_anim100.png")
    with Image.open(chg_path) as cim:
        batt_chg = cim.convert("RGBA").copy()

    hero_scale = 6
    hero_rows = [
        (
            "Clean: [Wi-Fi] [Dual-SIM H] [Battery] (6x)",
            False,
            [
                preview_map["drawable-hdpi-v4/stat_sys_wifi_signal_4.png"],
                preview_map["drawable-hdpi-v4/stat_sys_signal_4_sim1_h.png"],
                batt_100,
            ],
        ),
        (
            "Guides: [Wi-Fi] [Dual-SIM 3G] [No SIM1] [Battery] — top/center/bottom aligned",
            True,
            [
                preview_map["drawable-hdpi-v4/stat_sys_wifi_signal_4.png"],
                preview_map["drawable-hdpi-v4/stat_sys_signal_3_sim1_3g.png"],
                preview_map["drawable-hdpi-v4/stat_sys_no_sim1_new.png"],
                batt_100,
            ],
        ),
        (
            "Guides: [Wi-Fi Null] [Dual-SIM G] [Battery Charging] (6x)",
            True,
            [
                preview_map["drawable-hdpi-v4/stat_sys_wifi_signal_null.png"],
                preview_map["drawable-hdpi-v4/stat_sys_signal_2_sim2_g.png"],
                batt_chg,
            ],
        ),
    ]

    wanted = [
        "drawable-hdpi-v4/stat_sys_signal_0.png",
        "drawable-hdpi-v4/stat_sys_signal_1.png",
        "drawable-hdpi-v4/stat_sys_signal_2.png",
        "drawable-hdpi-v4/stat_sys_signal_3.png",
        "drawable-hdpi-v4/stat_sys_signal_4.png",
        "drawable-hdpi-v4/stat_sys_signal_null.png",
        "drawable-hdpi-v4/stat_sys_no_sim1_new.png",
        "drawable-hdpi-v4/stat_sys_no_sim2_new.png",
        "drawable-hdpi-v4/stat_sys_signal_null_sim1.png",
        "drawable-hdpi-v4/stat_sys_signal_null_sim2.png",
        "drawable-hdpi-v4/stat_sys_no_sim.png",
        "drawable-hdpi-v4/stat_sys_nosim.png",
        "drawable-hdpi-v4/status_nosim.png",
        "drawable-hdpi-v4/status_sim_offline.png",
        "drawable-hdpi-v4/status_simone.png",
        "drawable-hdpi-v4/status_simtwo.png",
        "drawable-hdpi-v4/stat_sys_signal_0_sim1_3g.png",
        "drawable-hdpi-v4/stat_sys_signal_3_sim1_3g.png",
        "drawable-hdpi-v4/stat_sys_signal_4_sim1_h.png",
        "drawable-hdpi-v4/stat_sys_signal_2_sim2_g.png",
        "drawable-hdpi-v4/stat_sys_r_signal_3_sim1_3g.png",
        "drawable-hdpi-v4/stat_sys_r_signal_4_sim2_h.png",
        "drawable-hdpi-v4/stat_sys_signal_3_3g_default.png",
        "drawable-hdpi-v4/stat_sys_signal_4_1x_only.png",
        "drawable-hdpi-v4/stat_sys_signal_3_g.png",
        "drawable-hdpi-v4/stat_sys_signal_3_3g.png",
        "drawable-hdpi-v4/stat_sys_signal_2_1x.png",
        "drawable-hdpi-v4/stat_sys_signal_4_3g_default_roam.png",
        "drawable-hdpi-v4/stat_sys_wifi_signal_0.png",
        "drawable-hdpi-v4/stat_sys_wifi_signal_1.png",
        "drawable-hdpi-v4/stat_sys_wifi_signal_2.png",
        "drawable-hdpi-v4/stat_sys_wifi_signal_3.png",
        "drawable-hdpi-v4/stat_sys_wifi_signal_4.png",
        "drawable-hdpi-v4/stat_sys_wifi_signal_4_fully.png",
        "drawable-hdpi-v4/stat_sys_wifi_signal_no_network.png",
        "drawable-hdpi-v4/stat_sys_wifi_signal_null.png",
        "drawable-ldrtl-hdpi-v4/stat_sys_signal_3.png",
        "drawable-ldrtl-hdpi-v4/stat_sys_signal_null.png",
        "drawable-sw720dp-hdpi-v13/ic_sysbar_signal_3.png",
        "drawable-sw720dp-hdpi-v13/ic_sysbar_wifi_signal_4.png",
    ]
    preview_items = [
        (os.path.basename(k) if "ldrtl" not in k else "ldrtl/" + os.path.basename(k), preview_map[k])
        for k in wanted
        if k in preview_map
    ]

    scale = 4
    cols = 4
    cell_w = 340
    cell_h = 180
    sheet_w = cols * cell_w
    hero_top = 56
    hero_row_h = 240
    grid_top = hero_top + len(hero_rows) * hero_row_h + 24
    rows = (len(preview_items) + cols - 1) // cols
    sheet_h = grid_top + rows * cell_h + 24

    sheet = Image.new("RGB", (sheet_w, sheet_h), (0, 0, 0))
    d = ImageDraw.Draw(sheet)

    f_title = load_font(FONT_SEMI, 22)
    f_sub = load_font(FONT_SEMI, 15)
    f_label = load_font(FONT_REG, 13)

    d.text(
        (20, 14),
        f"WP 8.1 Status Icons — Aligned to Pin ref {ref['canvas_w']}x{ref['canvas_h']} "
        f"bbox={ref['bbox']} center_y={ref['center_y']:.1f}",
        font=f_title,
        fill=(255, 255, 255),
    )

    for ridx, (caption, draw_guides, imgs) in enumerate(hero_rows):
        ry = hero_top + ridx * hero_row_h
        d.rectangle((16, ry, sheet_w - 16, ry + hero_row_h - 14), outline=(45, 50, 62), fill=(0, 0, 0))
        d.text((28, ry + 10), caption, font=f_sub, fill=(195, 210, 230))

        # Place icons horizontally adjacent on shared pixel row y=0 baseline (since all share center_y=13.0)
        base_y = ry + 36
        max_ih = max(im.size[1] for im in imgs)
        gap_px = 36
        x_cur = 36
        for im in imgs:
            iw, ih = im.size
            up = im.resize((iw * hero_scale, ih * hero_scale), Image.NEAREST)
            iy = base_y + (max_ih - ih) // 2 * 0  # shared top=0 -> exact center_y=13.0
            if draw_guides:
                d.rectangle((x_cur - 1, iy - 1, x_cur + iw * hero_scale, iy + ih * hero_scale), outline=(55, 62, 76))
            sheet.paste(up, (x_cur, iy), up)
            bb = im.convert("RGBA").getbbox()
            cy = (bb[1] + bb[3]) / 2.0 if bb else -1
            d.text((x_cur, base_y + max_ih * hero_scale + 10), f"{iw}x{ih} cy={cy:.1f}", font=f_label, fill=(175, 190, 210))
            x_cur += iw * hero_scale + gap_px

        if draw_guides:
            line_x0 = 24
            line_x1 = max(x_cur, 700)
            y_top_g = base_y + round(ref["top"] * hero_scale)
            y_cy_g = base_y + round(ref["center_y"] * hero_scale)
            y_bot_g = base_y + round(ref["bottom"] * hero_scale) - 1
            # Subtle dashed guides for top/bottom and bright cyan center_y guide
            for x in range(line_x0, line_x1, 12):
                d.line((x, y_top_g, min(x + 6, line_x1), y_top_g), fill=(110, 195, 110), width=1)
                d.line((x, y_bot_g, min(x + 6, line_x1), y_bot_g), fill=(110, 195, 110), width=1)
            d.line((line_x0, y_cy_g, line_x1, y_cy_g), fill=(27, 161, 226), width=1)
            d.text((line_x1 + 8, y_top_g - 7), f"top={ref['top']}", font=f_label, fill=(110, 195, 110))
            d.text((line_x1 + 8, y_cy_g - 7), f"center_y={ref['center_y']:.1f}", font=f_label, fill=(27, 161, 226))
            d.text((line_x1 + 8, y_bot_g - 7), f"bottom={ref['bottom']}", font=f_label, fill=(110, 195, 110))

    d.text((20, grid_top - 22), "Individual Status Icons (4x Zoom on #000000)", font=f_sub, fill=(195, 210, 230))
    for i, (label, im) in enumerate(preview_items):
        r, c = divmod(i, cols)
        x0 = c * cell_w + 20
        y0 = grid_top + r * cell_h + 10
        w, h = im.size
        up = im.resize((w * scale, h * scale), Image.NEAREST)
        d.rectangle((x0 - 1, y0 - 1, x0 + w * scale, y0 + h * scale), outline=(45, 50, 60), fill=(0, 0, 0))
        sheet.paste(up, (x0, y0), up)
        bb = im.convert("RGBA").getbbox()
        cy = (bb[1] + bb[3]) / 2.0 if bb else -1
        d.text((x0, y0 + h * scale + 8), f"{label} ({w}x{h}) cy={cy:.1f}", font=f_label, fill=(190, 200, 215))

    os.makedirs(os.path.dirname(PREVIEW_PATH), exist_ok=True)
    sheet.save(PREVIEW_PATH)


def main():
    ref = measure_battery_reference()
    print(
        f"=== BATTERY REFERENCE ===\n"
        f"  {os.path.relpath(BATTERY_REF_PATH, ROOT)}: "
        f"size=({ref['canvas_w']}, {ref['canvas_h']}), "
        f"content_bbox={ref['bbox']}, content_h={ref['content_h']}, "
        f"center_y={ref['center_y']:.2f}"
    )

    all_sys_pngs = sorted(glob.glob(os.path.join(SYSTEMUI_RES, "drawable-*", "*.png")))
    updated = []
    preview_map = {}

    for p in all_sys_pngs:
        out_img = classify_systemui(p, ref)
        if out_img is None:
            continue
        with Image.open(p) as orig:
            orig_size = orig.size
        assert out_img.size == orig_size, f"Size mismatch for {p}: {out_img.size} != {orig_size}"
        out_img.save(p, format="PNG", optimize=True)
        updated.append(os.path.relpath(p, ROOT))
        key = os.path.basename(os.path.dirname(p)) + "/" + os.path.basename(p)
        preview_map[key] = out_img

    kg_updated = sync_keyguard_battery()
    fw_updated = sync_framework_res(ref)
    updated.extend(kg_updated)
    updated.extend(fw_updated)

    build_preview(preview_map, ref)

    by_dir = {}
    for rel in updated:
        d = os.path.dirname(rel)
        by_dir[d] = by_dir.get(d, 0) + 1
    print("\n=== UPDATED STATUS ICONS BY DIRECTORY ===")
    for d in sorted(by_dir):
        print(f"  {d}: {by_dir[d]} PNGs")
    print(f"TOTAL UPDATED: {len(updated)} PNGs")
    print(f"PREVIEW SAVED: {os.path.relpath(PREVIEW_PATH, ROOT)}")

    # Print exact alignment audit of hero icons
    print("\n=== ALIGNMENT VERIFICATION (TARGET center_y = {:.2f}) ===".format(ref["center_y"]))
    check_files = [
        ("Battery 100%", BATTERY_REF_PATH),
        ("Battery Charge 100%", os.path.join(SYSTEMUI_RES, "drawable-hdpi-v4", "stat_sys_battery_charge_anim100.png")),
        ("Keyguard Batt 7", os.path.join(KEYGUARD_HDPI, "status_battery_7.png")),
        ("Keyguard Charge 7", os.path.join(KEYGUARD_HDPI, "status_batterycharging_7.png")),
        ("Wi-Fi 4", os.path.join(SYSTEMUI_RES, "drawable-hdpi-v4", "stat_sys_wifi_signal_4.png")),
        ("Wi-Fi Null", os.path.join(SYSTEMUI_RES, "drawable-hdpi-v4", "stat_sys_wifi_signal_null.png")),
        ("Plain Signal 4", os.path.join(SYSTEMUI_RES, "drawable-hdpi-v4", "stat_sys_signal_4.png")),
        ("Dual-SIM 1 H 4", os.path.join(SYSTEMUI_RES, "drawable-hdpi-v4", "stat_sys_signal_4_sim1_h.png")),
        ("Dual-SIM 1 3G 4", os.path.join(SYSTEMUI_RES, "drawable-hdpi-v4", "stat_sys_signal_4_sim1_3g.png")),
        ("Dual-SIM 2 G 4", os.path.join(SYSTEMUI_RES, "drawable-hdpi-v4", "stat_sys_signal_4_sim2_g.png")),
        ("No SIM1 New", os.path.join(SYSTEMUI_RES, "drawable-hdpi-v4", "stat_sys_no_sim1_new.png")),
        ("No SIM2 New", os.path.join(SYSTEMUI_RES, "drawable-hdpi-v4", "stat_sys_no_sim2_new.png")),
    ]
    for label, fp in check_files:
        with Image.open(fp) as im:
            im = im.convert("RGBA")
            bb = im.getbbox()
            cy = (bb[1] + bb[3]) / 2.0 if bb else -1
            print(f"  {label:22s}: size={im.size}, bbox={bb}, h={bb[3]-bb[1]}, center_y={cy:.2f}")


if __name__ == "__main__":
    main()
