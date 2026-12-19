#!/usr/bin/env python3
"""
Generate authentic Windows Phone 8.1 style status bar icons for Nokia X2 SystemUI:
- Dual-SIM & single-SIM stepped vertical signal bars (#FFFFFF active, #66FFFFFF inactive)
- Clean SIM 1 / 2 superscript indicators (no boxy SIM frame)
- No-SIM / null states with dimmed bars + crisp white '×' at top-left
- Crisp concentric WP 8.1 Wi-Fi fan icons (dot + 3 arcs, 0..4 levels)
- Preserves ALL battery icons untouched.
- Outputs exact WxH RGBA PNGs directly into decompiled/SystemUI/res/drawable-*/
- Exports 4x zoomed preview sheet to assets/preview_status_icons.png
"""

import glob
import math
import os
import re
from PIL import Image, ImageDraw, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RES_DIR = os.path.join(ROOT, "decompiled", "SystemUI", "res")
PREVIEW_PATH = os.path.join(ROOT, "assets", "preview_status_icons.png")
FONT_SEMI = os.path.join(ROOT, "assets", "fonts", "OpenSans-SemiBold.ttf")
FONT_BOLD = os.path.join(ROOT, "assets", "fonts", "OpenSans-Bold.ttf")
FONT_REG = os.path.join(ROOT, "assets", "fonts", "OpenSans-Regular.ttf")

WHITE = (255, 255, 255, 255)
DIM = (255, 255, 255, 0x66)  # #66FFFFFF
SUBTLE_WHITE = (255, 255, 255, 235)
TRANSPARENT = (0, 0, 0, 0)

SS = 8  # Supersampling scale for ultra-crisp arcs and glyphs


def load_font(path, size):
    return ImageFont.truetype(path, size)


def draw_text_centered(draw, text, font, cx, cy, fill):
    bbox = draw.textbbox((0, 0), text, font=font)
    tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
    x = cx - tw / 2 - bbox[0]
    y = cy - th / 2 - bbox[1]
    draw.text((x, y), text, font=font, fill=fill)


def draw_text_left_bottom(draw, text, font, x, y_bottom, fill):
    bbox = draw.textbbox((0, 0), text, font=font)
    draw.text((x - bbox[0], y_bottom - bbox[3]), text, font=font, fill=fill)


def draw_text_right_top(draw, text, font, x_right, y_top, fill):
    bbox = draw.textbbox((0, 0), text, font=font)
    draw.text((x_right - bbox[2], y_top - bbox[1]), text, font=font, fill=fill)


def draw_text_left_top(draw, text, font, x_left, y_top, fill):
    bbox = draw.textbbox((0, 0), text, font=font)
    draw.text((x_left - bbox[0], y_top - bbox[1]), text, font=font, fill=fill)


def bar_geometry(x_right, y_bottom, max_h, bar_w, gap, n_bars=4):
    """Compute pixel-snapped bar rectangles (x0, y0, x1, y1) from shortest to tallest."""
    bars = []
    ratios = [0.30, 0.52, 0.76, 1.00] if n_bars == 4 else [(i + 1) / n_bars for i in range(n_bars)]
    total_w = n_bars * bar_w + (n_bars - 1) * gap
    x_start = x_right - total_w
    for i in range(n_bars):
        h = max(2, round(max_h * ratios[i]))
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
        # Pillow rectangle end coords are inclusive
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
    # Round caps
    r = sw / 2
    for px, py in (
        (scx - sa, scy - sa),
        (scx + sa, scy + sa),
        (scx - sa, scy + sa),
        (scx + sa, scy - sa),
    ):
        d.ellipse((px - r, py - r, px + r, py + r), fill=fill)
    return layer.resize((w, h), Image.LANCZOS)


def draw_text_layer(w, h, draw_fn):
    layer = Image.new("RGBA", (w * SS, h * SS), TRANSPARENT)
    d = ImageDraw.Draw(layer)
    draw_fn(d)
    return layer.resize((w, h), Image.LANCZOS)


def make_plain_signal(w, h, level, rtl=False):
    img = Image.new("RGBA", (w, h), TRANSPARENT)
    if h >= 32:
        bar_w, gap, pad_r, pad_b, max_h = 5, 2, 4, 5, 24
    else:
        bar_w, gap, pad_r, pad_b, max_h = 4, 2, 2, 3, 20
    bars = bar_geometry(w - pad_r, h - pad_b, max_h, bar_w, gap, 4)
    draw_bars_pixel_crisp(img, bars, level)
    if rtl:
        img = img.transpose(Image.FLIP_LEFT_RIGHT)
    return img


def make_null_signal(w, h, sim_idx=None, rtl=False):
    """Dimmed stepped WP 8.1 bars + crisp white '×' at top-left (optional tiny SIM digit)."""
    img = Image.new("RGBA", (w, h), TRANSPARENT)
    if h >= 32:
        bar_w, gap, pad_r, pad_b, max_h = 5, 2, 4, 5, 24
        x_cx, x_cy, x_arm, x_stroke = 11.5, 11.5, 4.2, 2.2
    elif w <= 20:
        # Very narrow icon (18x27 or 20x26)
        bar_w, gap, pad_r, pad_b, max_h = 3, 1, 1, 3, 19
        x_cx, x_cy, x_arm, x_stroke = 4.6, 8.6, 3.0, 1.8
    elif w <= 26:
        # Dual-SIM null/no-sim icons (26x27)
        bar_w, gap, pad_r, pad_b, max_h = 4, 1, 1, 3, 20
        x_cx, x_cy, x_arm, x_stroke = 4.6, 8.0, 2.5, 1.65
    elif w <= 29:
        bar_w, gap, pad_r, pad_b, max_h = 4, 2, 2, 3, 20
        x_cx, x_cy, x_arm, x_stroke = 5.8, 8.2, 3.2, 1.8
    else:
        # Wide null/nosim icons (36x26, 38x27)
        bar_w, gap, pad_r, pad_b, max_h = 4, 2, 2, 3, 20
        x_cx, x_cy, x_arm, x_stroke = 9.0, 8.2, 3.6, 2.0

    bars = bar_geometry(w - pad_r, h - pad_b, max_h, bar_w, gap, 4)
    draw_bars_pixel_crisp(img, bars, 0, dim_all=True)

    x_layer = draw_x_overlay(w, h, x_cx, x_cy, x_arm, x_stroke, WHITE)
    img = Image.alpha_composite(img, x_layer)

    if sim_idx is not None:
        # Subtle crisp '1' or '2' placed cleanly at top-middle-left above the shortest bar
        f_sim = load_font(FONT_BOLD, round(8.2 * SS))
        def _draw_sim(d):
            if w <= 26:
                draw_text_left_top(d, str(sim_idx), f_sim, 9.8 * SS, 2.8 * SS, SUBTLE_WHITE)
            else:
                draw_text_left_top(d, str(sim_idx), f_sim, 15.0 * SS, 3.0 * SS, SUBTLE_WHITE)
        img = Image.alpha_composite(img, draw_text_layer(w, h, _draw_sim))

    if rtl:
        img = img.transpose(Image.FLIP_LEFT_RIGHT)
    return img


def make_dual_sim_signal(w, h, level, sim_idx, net_label, roaming=False):
    """
    WP 8.1 combined Dual-SIM signal + network label (3G/H/G) + clean SIM digit (1/2) at top-left of bars.
    Canvas: 77x27 (3G) or 59x27 (H/G).
    """
    img = Image.new("RGBA", (w, h), TRANSPARENT)
    bar_w, gap, pad_r, pad_b, max_h = 4, 2, 2, 3, 20
    bars = bar_geometry(w - pad_r, h - pad_b, max_h, bar_w, gap, 4)
    draw_bars_pixel_crisp(img, bars, level)

    bars_x0 = bars[0][0]
    label_text = net_label.upper()
    sim_text = f"{sim_idx}R" if roaming else str(sim_idx)

    def _draw_labels(d):
        # Clean small SIM digit at top-left of the signal bars (no bulky frame)
        sim_font_sz = 9.0 if not roaming else 8.0
        f_sim = load_font(FONT_BOLD, round(sim_font_sz * SS))
        # Position just above the shortest bars (bars 0 & 1)
        sim_right = (bars_x0 + 8.5) * SS if not roaming else (bars_x0 + 10.5) * SS
        draw_text_right_top(d, sim_text, f_sim, sim_right, 2.8 * SS, WHITE)

        # Clean network type label (3G / H / G) on the left side
        if label_text == "3G":
            f_net = load_font(FONT_SEMI, round(15.5 * SS))
            net_right = (bars_x0 - 12.0) * SS if roaming else (bars_x0 - 9.0) * SS
        else:
            f_net = load_font(FONT_SEMI, round(16.0 * SS))
            net_right = (bars_x0 - 10.0) * SS if roaming else (bars_x0 - 8.0) * SS
        # Align cleanly centered vertically with the signal bars
        bbox = d.textbbox((0, 0), label_text, font=f_net)
        th = bbox[3] - bbox[1]
        y_center = (h - pad_b - max_h / 2) * SS
        d.text((net_right - bbox[2], y_center - th / 2 - bbox[1]), label_text, font=f_net, fill=WHITE)

    img = Image.alpha_composite(img, draw_text_layer(w, h, _draw_labels))
    return img


def make_net_signal(w, h, level, net_label, roaming=False):
    """
    Single-slot signal icons with network label (3G / 1X / G) in WP 8.1 style.
    Supports full height (36x26, 40x27) and half-height (40x13).
    """
    img = Image.new("RGBA", (w, h), TRANSPARENT)
    label_text = net_label.upper()

    if h <= 14:
        # Compact 40x13 split icon
        bar_w, gap, pad_r, pad_b, max_h = 3, 1, 1, 1, 10
        bars = bar_geometry(w - pad_r, h - pad_b, max_h, bar_w, gap, 4)
        draw_bars_pixel_crisp(img, bars, level)
        bars_x0 = bars[0][0]

        def _draw_compact(d):
            f_net = load_font(FONT_BOLD, round(10.0 * SS))
            text = f"{label_text}R" if roaming else label_text
            if roaming:
                f_net = load_font(FONT_BOLD, round(8.5 * SS))
            bbox = d.textbbox((0, 0), text, font=f_net)
            th = bbox[3] - bbox[1]
            yc = (h / 2) * SS
            d.text(((bars_x0 - 2.5) * SS - bbox[2], yc - th / 2 - bbox[1]), text, font=f_net, fill=WHITE)

        img = Image.alpha_composite(img, draw_text_layer(w, h, _draw_compact))
        return img

    # Full height (36x26 or 40x27)
    bar_w, gap, pad_r, pad_b, max_h = 4, 2, 2, 3, 20
    bars = bar_geometry(w - pad_r, h - pad_b, max_h, bar_w, gap, 4)
    draw_bars_pixel_crisp(img, bars, level)
    bars_x0 = bars[0][0]

    def _draw_full(d):
        if w >= 40:
            f_sz = 9.2 if len(label_text) >= 2 else 11.5
            f_net = load_font(FONT_BOLD, round(f_sz * SS))
            draw_text_left_top(d, label_text, f_net, 1.0 * SS, 2.5 * SS, WHITE)
            if roaming:
                f_r = load_font(FONT_BOLD, round(7.6 * SS))
                draw_text_left_top(d, "R", f_r, 14.0 * SS if len(label_text) >= 2 else 10.5 * SS, 2.8 * SS, WHITE)
        else:
            f_sz = 8.8 if len(label_text) >= 2 else 11.0
            f_net = load_font(FONT_BOLD, round(f_sz * SS))
            draw_text_left_top(d, label_text, f_net, 0.8 * SS, 2.5 * SS, WHITE)

    img = Image.alpha_composite(img, draw_text_layer(w, h, _draw_full))
    return img


def make_sim_badge(w, h, sim_idx, accent=False):
    """Minimal WP 8.1 SIM digit badge (no boxy SIM card outline)."""
    # Accent variant kept subtly brighter/clean cyan? Prompt prefers crisp #FFFFFF status icons.
    color = (27, 161, 226, 255) if accent else WHITE
    def _draw(d):
        f = load_font(FONT_SEMI, round(17.5 * SS))
        draw_text_centered(d, str(sim_idx), f, (w / 2) * SS, (h / 2) * SS, color)
    return draw_text_layer(w, h, _draw)


def make_wifi_icon(w, h, level, is_null=False, is_no_network=False):
    """
    Authentic Windows Phone 8.1 Wi-Fi fan icon:
    - Solid rounded dot at bottom + 3 smooth concentric arcs with crisp flat-radial/slight-rounded ends.
    - 0 = all dimmed (#66FFFFFF)
    - 1 = dot lit
    - 2 = dot + arc1 lit
    - 3 = dot + arc1 + arc2 lit
    - 4 = dot + arc1 + arc2 + arc3 lit (#FFFFFF)
    - null / no_network = all dimmed (#66FFFFFF) (null adds small crisp white '×' at bottom-right? top-left? WP style clean dimmed + small '×' on null!)
    """
    canvas = Image.new("RGBA", (w * SS, h * SS), TRANSPARENT)
    d = ImageDraw.Draw(canvas)

    # Geometry proportional to canvas height (tuned for 30x26 and 39x36)
    cx = (w / 2.0) * SS
    if h >= 32:
        # 39x36 tablet sysbar
        cy = 28.5 * SS
        dot_r = 2.6 * SS
        ring_specs = [
            (7.6 * SS, 3.0 * SS),
            (13.2 * SS, 3.0 * SS),
            (18.8 * SS, 3.0 * SS),
        ]
        arc_half_deg = 44.0
    else:
        # 30x26 phone status bar
        cy = 21.6 * SS
        dot_r = 2.05 * SS
        ring_specs = [
            (5.7 * SS, 2.35 * SS),
            (9.9 * SS, 2.35 * SS),
            (14.1 * SS, 2.35 * SS),
        ]
        arc_half_deg = 45.0

    start_deg = 270.0 - arc_half_deg
    end_deg = 270.0 + arc_half_deg

    # Helper to draw crisp clean radial arc with rounded stroke using thick annulus polygon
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
        # Subtle round end-caps matching WP 8.1 smooth crisp geometry
        cap_r = thickness / 2.0 * 0.98
        for deg in (start_deg, end_deg):
            a = math.radians(deg)
            px = cx + r_center * math.cos(a)
            py = cy + r_center * math.sin(a)
            d.ellipse((px - cap_r, py - cap_r, px + cap_r, py + cap_r), fill=color)

    # Bottom dot (level >= 1)
    dot_active = (not is_null) and (not is_no_network) and (level >= 1)
    d.ellipse((cx - dot_r, cy - dot_r, cx + dot_r, cy + dot_r), fill=WHITE if dot_active else DIM)

    # 3 concentric arcs (level >= 2, 3, 4)
    for idx, (r_c, thick) in enumerate(ring_specs):
        arc_active = (not is_null) and (not is_no_network) and (level >= idx + 2)
        draw_arc_band(r_c, thick, WHITE if arc_active else DIM)

    img = canvas.resize((w, h), Image.LANCZOS)

    if is_null:
        if h >= 32:
            x_layer = draw_x_overlay(w, h, 7.6, 8.2, 3.2, 1.9, WHITE)
        else:
            x_layer = draw_x_overlay(w, h, 5.4, 6.2, 2.5, 1.6, WHITE)
        img = Image.alpha_composite(img, x_layer)

    return img


def classify_and_generate(path):
    """Return rendered PIL.Image for a matched status icon path, or None if not in scope."""
    dirname = os.path.basename(os.path.dirname(path))
    fname = os.path.basename(path)
    rtl = "ldrtl" in dirname

    # Never touch battery icons
    if "battery" in fname or "batt" in fname:
        return None

    with Image.open(path) as orig:
        w, h = orig.size

    # 1. Dual-SIM combined signal + network icons:
    #    stat_sys_[r_]signal_{0..4}[_fully]_sim{1,2}_{3g,g,h}.png
    m = re.fullmatch(r"stat_sys_(r_)?signal_([0-4])(?:_fully)?_sim([12])_(3g|g|h)\.png", fname)
    if m:
        roaming = bool(m.group(1))
        level = int(m.group(2))
        sim_idx = int(m.group(3))
        net = m.group(4)
        return make_dual_sim_signal(w, h, level, sim_idx, net, roaming=roaming)

    # 2. Plain signal bars:
    #    stat_sys_signal_{0..4}[_fully].png, ic_sysbar_signal_{0..4}[_fully].png
    m = re.fullmatch(r"(?:stat_sys|ic_sysbar)_signal_([0-4])(?:_fully)?\.png", fname)
    if m:
        level = int(m.group(1))
        return make_plain_signal(w, h, level, rtl=rtl)

    # 3. Network-labeled signal bars:
    #    stat_sys_signal_{0..4}_{1x|3g|1x_only|3g_default|g}[_fully][_roam].png
    m = re.fullmatch(r"stat_sys_signal_([0-4])_(1x_only|3g_default|1x|3g|g)(?:_fully)?(_roam)?\.png", fname)
    if m:
        level = int(m.group(1))
        net_raw = m.group(2)
        roaming = bool(m.group(3))
        net = "1X" if "1x" in net_raw else ("3G" if "3g" in net_raw else "G")
        return make_net_signal(w, h, level, net, roaming=roaming)

    # 4. Null / No-SIM / Offline signal icons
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

    # 5. Standalone SIM 1 / SIM 2 status badges (clean digit without card frame)
    m = re.fullmatch(r"status_sim(one|two)(_accent)?\.png", fname)
    if m:
        sim_idx = 1 if m.group(1) == "one" else 2
        return make_sim_badge(w, h, sim_idx, accent=bool(m.group(2)))

    # 6. Wi-Fi signal icons:
    #    stat_sys_wifi_signal_{0..4}[_fully].png, ic_sysbar_wifi_signal_{0..4}[_fully].png
    m = re.fullmatch(r"(?:stat_sys|ic_sysbar)_wifi_signal_([0-4])(?:_fully)?\.png", fname)
    if m:
        level = int(m.group(1))
        return make_wifi_icon(w, h, level)

    if fname in ("stat_sys_wifi_signal_null.png", "ic_sysbar_wifi_signal_null.png"):
        return make_wifi_icon(w, h, 0, is_null=True)

    if fname == "stat_sys_wifi_signal_no_network.png":
        return make_wifi_icon(w, h, 0, is_no_network=True)

    return None


def build_preview(preview_items):
    """Build 4x zoomed preview contact sheet on pure black background."""
    scale = 4
    cols = 4
    cell_w = 340
    cell_h = 190
    pad_top = 50
    rows = (len(preview_items) + cols - 1) // cols
    sheet = Image.new("RGB", (cols * cell_w, pad_top + rows * cell_h + 16), (0, 0, 0))
    d = ImageDraw.Draw(sheet)

    f_title = load_font(FONT_SEMI, 20)
    f_label = load_font(FONT_REG, 13)
    d.text((16, 12), "WP 8.1 Status Bar Icons Preview (4x Zoom on #000000)", font=f_title, fill=(255, 255, 255))

    for i, (label, im) in enumerate(preview_items):
        r, c = divmod(i, cols)
        x0 = c * cell_w + 16
        y0 = pad_top + r * cell_h + 10
        w, h = im.size
        up = im.resize((w * scale, h * scale), Image.NEAREST)
        # Subtle dark border so exact canvas bounds are visible
        d.rectangle((x0 - 1, y0 - 1, x0 + w * scale, y0 + h * scale), outline=(45, 50, 60), fill=(0, 0, 0))
        sheet.paste(up, (x0, y0), up)
        d.text((x0, y0 + h * scale + 8), f"{label} ({w}x{h})", font=f_label, fill=(190, 200, 215))

    os.makedirs(os.path.dirname(PREVIEW_PATH), exist_ok=True)
    sheet.save(PREVIEW_PATH)


def main():
    all_pngs = sorted(glob.glob(os.path.join(RES_DIR, "drawable-*", "*.png")))
    updated = []
    preview_map = {}

    for p in all_pngs:
        out_img = classify_and_generate(p)
        if out_img is None:
            continue
        out_img.save(p, format="PNG", optimize=True)
        rel = os.path.relpath(p, ROOT)
        updated.append(rel)
        key = os.path.basename(os.path.dirname(p)) + "/" + os.path.basename(p)
        preview_map[key] = out_img

    # Curated representative set for 4x preview sheet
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
    preview_items = [(os.path.basename(k) if "ldrtl" not in k else "ldrtl/" + os.path.basename(k), preview_map[k]) for k in wanted if k in preview_map]
    build_preview(preview_items)

    # Summary by folder
    by_dir = {}
    for rel in updated:
        d = os.path.dirname(rel)
        by_dir[d] = by_dir.get(d, 0) + 1
    print("=== UPDATED STATUS ICONS ===")
    for d in sorted(by_dir):
        print(f"  {d}: {by_dir[d]} PNGs")
    print(f"TOTAL UPDATED: {len(updated)} PNGs")
    print(f"PREVIEW SAVED: {os.path.relpath(PREVIEW_PATH, ROOT)}")


if __name__ == "__main__":
    main()
