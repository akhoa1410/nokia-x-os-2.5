#!/usr/bin/env python3
"""
Generate authentic Windows Phone 8.1 flat white RGBA system app icons.

Draws each icon cleanly at 512x512 (or 256x256+) with crisp geometric shapes
and downsamples with LANCZOS to 144x144 RGBA into:
  native_apps/WP81Launcher/app/src/main/res/drawable-hdpi/ic_wp81_*.png
"""

import math
import os
from PIL import Image, ImageDraw, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT_DIR = os.path.join(
    ROOT,
    "native_apps",
    "WP81Launcher",
    "app",
    "src",
    "main",
    "res",
    "drawable-hdpi",
)
SEGMDL2_PATH = os.path.join(ROOT, "assets", "wp81_official_icons", "segmdl2.ttf")
HAS_SEGMDL2 = os.path.isfile(SEGMDL2_PATH)
PREVIEW_PATH = os.path.join(ROOT, "assets", "preview_app_icons.png")

# Official Microsoft Segoe MDL2 Assets Unicode codepoints
MDL2_MAP = {
    "phone": "\uE717",
    "messaging": "\uE8BD",
    "people": "\uE716",
    "camera": "\uE722",
    "photos": "\uEB9F",
    "music": "\uE8D6",
    "fm_radio": "\uEC0A",
    "settings": "\uE713",
    "clock": "\uE823",
    "calculator": "\uE8EF",
    "calendar": "\uE787",
    "email": "\uE715",
    "browser": "\uE774",
    "maps": "\uE707",
    "store": "\uE719",
    "files": "\uE8B7",
    "notes": "\uE70F",
    "recorder": "\uE720",
    "video": "\uE714",
    "downloads": "\uE896",
    "folder": "\uE838",
    "search": "\uE721",
    "bluetooth": "\uE702",
    "update": "\uE895",
    "backup": "\uE753",
    "sync": "\uE895",
    "account": "\uE77B",
    "keyboard": "\uE765",
    "tv": "\uE7F4",
    "games": "\uE7FC",
    "office": "\uE8A5",
    "app_default": "\uE838",
}

# Draw vector coordinates in 576x576 space -> recenter cleanly into 512x512 -> LANCZOS 144x144 RGBA
DRAW_SS = 576
SS = 576
OUT_512 = 512
TARGET = 144
WHITE = (255, 255, 255, 255)
TRANSPARENT = (0, 0, 0, 0)


def render_mdl2_icon(name):
    """Render official Microsoft Segoe MDL2 glyph at 512x512 pure white on transparent."""
    if not HAS_SEGMDL2 or name not in MDL2_MAP:
        return None
    glyph = MDL2_MAP[name]
    probe = Image.new("RGBA", (SS * 2, SS * 2), TRANSPARENT)
    pd = ImageDraw.Draw(probe)
    font_sz = 380
    font = ImageFont.truetype(SEGMDL2_PATH, font_sz)
    bb = pd.textbbox((0, 0), glyph, font=font)
    gw, gh = max(1, bb[2] - bb[0]), max(1, bb[3] - bb[1])
    target_box = 376.0
    scale = target_box / float(max(gw, gh))
    font = ImageFont.truetype(SEGMDL2_PATH, max(32, int(round(font_sz * scale))))
    canvas, d = new_canvas()
    bb = d.textbbox((0, 0), glyph, font=font)
    tw, th = bb[2] - bb[0], bb[3] - bb[1]
    d.text(((SS - tw) / 2.0 - bb[0], (SS - th) / 2.0 - bb[1]), glyph, font=font, fill=WHITE)
    return canvas


def recenter_square(img, target_span=392):
    """Keep every vector icon uniformly weighted and dead-centered on 512x512."""
    bb = img.getbbox()
    if not bb:
        return img.resize((OUT_512, OUT_512), Image.Resampling.LANCZOS)
    crop = img.crop(bb)
    cw, ch = crop.size
    scale = target_span / float(max(cw, ch))
    nw = max(1, int(round(cw * scale)))
    nh = max(1, int(round(ch * scale)))
    crop = crop.resize((nw, nh), Image.Resampling.LANCZOS)
    out = Image.new("RGBA", (OUT_512, OUT_512), TRANSPARENT)
    out.alpha_composite(crop, ((OUT_512 - nw) // 2, (OUT_512 - nh) // 2))
    return out


def new_canvas():
    img = Image.new("RGBA", (DRAW_SS, DRAW_SS), TRANSPARENT)
    return img, ImageDraw.Draw(img)


def save_icon(img, name):
    os.makedirs(OUT_DIR, exist_ok=True)
    out = img.resize((TARGET, TARGET), Image.Resampling.LANCZOS)
    path = os.path.join(OUT_DIR, f"ic_wp81_{name}.png")
    out.save(path, "PNG", optimize=True)
    return path


def load_font(size):
    candidates = [
        "/home/ankhoa/nokia-x-os-2.5/assets/fonts/OpenSans-Bold.ttf",
        "/home/ankhoa/nokia-x-os-2.5/assets/fonts/OpenSans-SemiBold.ttf",
        "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf",
    ]
    for p in candidates:
        if os.path.exists(p):
            return ImageFont.truetype(p, size)
    return ImageFont.load_default()


def mask_erase(img, draw_fn):
    """Carve transparent holes cleanly out of a solid white icon shape."""
    cut = Image.new("L", img.size, 0)
    cd = ImageDraw.Draw(cut)
    draw_fn(cd)
    r, g, b, a = img.split()
    inv = cut.point(lambda v: 255 - v)
    from PIL import ImageChops
    new_a = ImageChops.multiply(a, inv)
    img.putalpha(new_a)


def rot_pts(pts, cx, cy, deg):
    rad = math.radians(deg)
    ca, sa = math.cos(rad), math.sin(rad)
    return [
        (cx + (x - cx) * ca - (y - cy) * sa, cy + (x - cx) * sa + (y - cy) * ca)
        for x, y in pts
    ]


# ---------------------------------------------------------------------------
# Icon Drawers (Pure flat white #FFFFFF WP 8.1 geometry)
# ---------------------------------------------------------------------------

def draw_phone():
    """Classic WP 8.1 tilted handset receiver."""
    img, d = new_canvas()
    # Build smooth upright receiver on local coords, then rotate ~ -40 deg
    # Spine curve + two earpieces
    layer = Image.new("RGBA", (SS, SS), TRANSPARENT)
    ld = ImageDraw.Draw(layer)
    cx, cy = SS * 0.50, SS * 0.50
    # Draw thick vertical-ish arc on left, caps on top & bottom
    ld.pieslice([195, 110, 445, 466], start=112, end=248, fill=WHITE)
    mask_erase(layer, lambda cd: cd.ellipse([255, 165, 480, 411], fill=255))
    # Top earpiece block
    ld.rounded_rectangle([240, 106, 338, 224], radius=24, fill=WHITE)
    # Bottom mouthpiece block
    ld.rounded_rectangle([240, 352, 338, 470], radius=24, fill=WHITE)
    # Carve subtle flat separation notches like Lumia WP 8.1 handset
    mask_erase(layer, lambda cd: (
        cd.rectangle([232, 212, 344, 222], fill=255),
        cd.rectangle([232, 354, 344, 364], fill=255),
    ))
    # Scale up slightly (~12%) so handset visual weight matches camera/messaging/settings
    rotated = layer.rotate(42, resample=Image.Resampling.BICUBIC, center=(cx, cy))
    bbox = rotated.getbbox()
    if bbox:
        crop = rotated.crop(bbox)
        target_max = 396
        cw, ch = crop.size
        scale = target_max / float(max(cw, ch))
        crop = crop.resize((int(round(cw * scale)), int(round(ch * scale))), Image.Resampling.LANCZOS)
        img.alpha_composite(crop, ((SS - crop.width) // 2, (SS - crop.height) // 2))
    else:
        img.alpha_composite(rotated)
    return img


def draw_messaging():
    """Classic WP 8.1 speech bubble with friendly flat smile."""
    img, d = new_canvas()
    # Main rectangular bubble (sharp WP 8.1 corners with tiny crisp radius)
    d.rounded_rectangle([92, 126, 484, 386], radius=18, fill=WHITE)
    # Classic bottom-left tail
    d.polygon([(148, 380), (148, 466), (242, 380)], fill=WHITE)
    # Carve WP 8.1 smiling face (two crisp oval eyes + curved smile)
    def carve(cd):
        cd.ellipse([204, 198, 244, 248], fill=255)
        cd.ellipse([332, 198, 372, 248], fill=255)
        # Smile arc
        cd.arc([196, 200, 380, 336], start=20, end=160, fill=255, width=26)
    mask_erase(img, carve)
    return img


def draw_people():
    """WP 8.1 People Hub: two overlapping flat silhouettes."""
    img, d = new_canvas()
    # Back person (right, slightly smaller & higher)
    d.ellipse([322, 142, 434, 254], fill=WHITE)
    d.pieslice([264, 266, 492, 502], start=180, end=360, fill=WHITE)
    d.rectangle([264, 384, 492, 438], fill=WHITE)
    # Gap halo around front person
    mask_erase(img, lambda cd: (
        cd.ellipse([130, 148, 290, 308], fill=255),
        cd.pieslice([62, 308, 358, 598], start=180, end=360, fill=255),
        cd.rectangle([62, 452, 358, 474], fill=255),
    ))
    # Front person (left, larger)
    d.ellipse([148, 166, 272, 290], fill=WHITE)
    d.pieslice([82, 326, 338, 578], start=180, end=360, fill=WHITE)
    d.rectangle([82, 444, 338, 468], fill=WHITE)
    return img


def draw_camera():
    """Flat WP 8.1 camera body with lens ring and viewfinder bump."""
    img, d = new_canvas()
    # Main body
    d.rounded_rectangle([78, 178, 498, 442], radius=16, fill=WHITE)
    # Top prism / shutter bump
    d.polygon([(192, 178), (222, 128), (354, 128), (384, 178)], fill=WHITE)
    # Small shutter button on left-top
    d.rectangle([118, 152, 166, 178], fill=WHITE)
    # Carve lens ring + flash dot
    def carve(cd):
        cd.ellipse([196, 218, 380, 402], fill=255)
        cd.rounded_rectangle([418, 210, 464, 240], radius=6, fill=255)
    mask_erase(img, carve)
    # Inner solid lens disc
    d.ellipse([226, 248, 350, 372], fill=WHITE)
    mask_erase(img, lambda cd: cd.ellipse([256, 278, 320, 342], fill=255))
    return img


def draw_photos():
    """Flat WP 8.1 Photos/Gallery: crisp frame + twin mountains + sun."""
    img, d = new_canvas()
    # Outer frame
    d.rectangle([84, 126, 492, 450], fill=WHITE)
    mask_erase(img, lambda cd: cd.rectangle([116, 158, 460, 418], fill=255))
    # Mountains inside frame
    d.polygon([(128, 404), (232, 260), (326, 404)], fill=WHITE)
    d.polygon([(256, 404), (356, 286), (448, 404)], fill=WHITE)
    # Sun circle
    d.ellipse([338, 186, 418, 266], fill=WHITE)
    return img


def draw_photo_editor():
    """WP 8.1 Photo editor: clean crop/magic frame with sparkle."""
    img, d = new_canvas()
    # Crop marks
    t = 34
    d.rectangle([140, 102, 140 + t, 424], fill=WHITE)
    d.rectangle([140, 390, 468, 390 + t], fill=WHITE)
    d.rectangle([96, 150, 424, 150 + t], fill=WHITE)
    d.rectangle([390, 150, 390 + t, 474], fill=WHITE)
    # Inner sparkle diamond
    cx, cy = 282, 286
    d.polygon([
        (cx, cy - 58), (cx + 18, cy - 18), (cx + 58, cy), (cx + 18, cy + 18),
        (cx, cy + 58), (cx - 18, cy + 18), (cx - 58, cy), (cx - 18, cy - 18),
    ], fill=WHITE)
    return img


def draw_music():
    """Classic WP 8.1 Music Hub: flat clean headphones."""
    img, d = new_canvas()
    # Headband outer arc
    d.pieslice([104, 104, 472, 472], start=180, end=360, fill=WHITE)
    mask_erase(img, lambda cd: cd.ellipse([156, 156, 420, 420], fill=255))
    # Side headband vertical connectors
    d.rectangle([104, 288, 156, 368], fill=WHITE)
    d.rectangle([420, 288, 472, 368], fill=WHITE)
    # Earcups
    d.rounded_rectangle([92, 304, 184, 458], radius=24, fill=WHITE)
    d.rounded_rectangle([392, 304, 484, 458], radius=24, fill=WHITE)
    # Inner earcup bevel gap
    mask_erase(img, lambda cd: (
        cd.rectangle([156, 304, 166, 458], fill=255),
        cd.rectangle([410, 304, 420, 458], fill=255),
    ))
    return img


def draw_fm_radio():
    """Flat WP 8.1 FM Radio: angled antenna + rectangular radio + speaker & dial."""
    img, d = new_canvas()
    # Antenna
    d.line([(178, 198), (402, 106)], fill=WHITE, width=28)
    d.ellipse([388, 92, 422, 126], fill=WHITE)
    # Main body
    d.rounded_rectangle([84, 198, 492, 452], radius=16, fill=WHITE)
    def carve(cd):
        # Tuning band window
        cd.rectangle([126, 238, 450, 294], fill=255)
        # Dial knob
        cd.ellipse([336, 326, 434, 424], fill=255)
        # Speaker grille slots
        for yy in (334, 368, 402):
            cd.rectangle([126, yy, 292, yy + 18], fill=255)
    mask_erase(img, carve)
    # Tuning needle + knob center
    d.rectangle([282, 240, 302, 292], fill=WHITE)
    d.ellipse([362, 352, 408, 398], fill=WHITE)
    return img


def draw_settings():
    """Authentic WP 8.1 Settings cogwheel (8 crisp tapered teeth)."""
    img, d = new_canvas()
    cx, cy = SS * 0.50, SS * 0.50
    num_teeth = 8
    outer_r = 212
    inner_r = 158
    pts = []
    for i in range(num_teeth):
        a0 = i * (360.0 / num_teeth)
        for da, rad in [(-15, inner_r), (-10, outer_r), (10, outer_r), (15, inner_r)]:
            ang = math.radians(a0 + da)
            pts.append((cx + rad * math.cos(ang), cy + rad * math.sin(ang)))
    d.polygon(pts, fill=WHITE)
    d.ellipse([cx - 160, cy - 160, cx + 160, cy + 160], fill=WHITE)
    mask_erase(img, lambda cd: cd.ellipse([cx - 72, cy - 72, cx + 72, cy + 72], fill=255))
    return img


def _draw_gear(cx, cy, outer_r, inner_r, hole_r, num_teeth, angle_offset_deg=0.0):
    """Render a crisp flat white WP 8.1 gear centered at (cx, cy)."""
    layer = Image.new("RGBA", (SS, SS), TRANSPARENT)
    ld = ImageDraw.Draw(layer)
    pts = []
    half_base = 180.0 / num_teeth * 0.50
    half_tip = 180.0 / num_teeth * 0.30
    for i in range(num_teeth):
        a0 = angle_offset_deg + i * (360.0 / num_teeth)
        for da, rad in [
            (-half_base, inner_r),
            (-half_tip, outer_r),
            (half_tip, outer_r),
            (half_base, inner_r),
        ]:
            ang = math.radians(a0 + da)
            pts.append((cx + rad * math.cos(ang), cy + rad * math.sin(ang)))
    ld.polygon(pts, fill=WHITE)
    ld.ellipse([cx - inner_r, cy - inner_r, cx + inner_r, cy + inner_r], fill=WHITE)
    mask_erase(layer, lambda cd: cd.ellipse([cx - hole_r, cy - hole_r, cx + hole_r, cy + hole_r], fill=255))
    return layer


def draw_android_settings():
    """Flat white WP 8.1 dual interlocking gears to distinguish Android Settings from WP81Settings."""
    img = Image.new("RGBA", (SS, SS), TRANSPARENT)
    # Larger bottom-left gear (8 teeth)
    big_cx, big_cy = 232.0, 336.0
    big_gear = _draw_gear(big_cx, big_cy, outer_r=148.0, inner_r=112.0, hole_r=50.0, num_teeth=8, angle_offset_deg=0.0)
    img.alpha_composite(big_gear)

    # Smaller upper-right interlocking gear (7 teeth) with clean cutout halo
    sm_cx, sm_cy = 392.0, 184.0
    halo_r = 108.0
    mask_erase(img, lambda cd: cd.ellipse([sm_cx - halo_r, sm_cy - halo_r, sm_cx + halo_r, sm_cy + halo_r], fill=255))
    small_gear = _draw_gear(sm_cx, sm_cy, outer_r=96.0, inner_r=70.0, hole_r=30.0, num_teeth=7, angle_offset_deg=18.0)
    img.alpha_composite(small_gear)
    return img


def draw_clock():
    """Classic WP 8.1 Alarm Clock with twin bells and clean hands."""
    img, d = new_canvas()
    cx, cy = SS * 0.50, SS * 0.54
    # Twin bells at top-left & top-right
    for sign in (-1, 1):
        bx = cx + sign * 126
        by = cy - 142
        bell = Image.new("RGBA", (SS, SS), TRANSPARENT)
        bd = ImageDraw.Draw(bell)
        bd.pieslice([bx - 66, by - 58, bx + 66, by + 74], start=180, end=360, fill=WHITE)
        bell_rot = bell.rotate(-sign * 34, resample=Image.Resampling.BICUBIC, center=(bx, by))
        img.alpha_composite(bell_rot)
    # Bottom legs
    d.line([(cx - 98, cy + 128), (cx - 134, cy + 172)], fill=WHITE, width=28)
    d.line([(cx + 98, cy + 128), (cx + 134, cy + 172)], fill=WHITE, width=28)
    # Outer clock ring
    r_out = 160
    r_in = 128
    d.ellipse([cx - r_out, cy - r_out, cx + r_out, cy + r_out], fill=WHITE)
    mask_erase(img, lambda cd: cd.ellipse([cx - r_in, cy - r_in, cx + r_in, cy + r_in], fill=255))
    # Clock hands (pointing ~10:10)
    d.line([(cx, cy), (cx, cy - 88)], fill=WHITE, width=26)
    d.line([(cx, cy), (cx + 68, cy + 28)], fill=WHITE, width=24)
    d.ellipse([cx - 18, cy - 18, cx + 18, cy + 18], fill=WHITE)
    return img


def draw_calculator():
    """WP 8.1 Calculator: 2x2 crisp flat grid with + - × ÷ cutouts."""
    img, d = new_canvas()
    gap = 20
    left, top, right, bottom = 104, 104, 472, 472
    mid_x = (left + right) // 2
    mid_y = (top + bottom) // 2
    # 4 flat squares
    d.rectangle([left, top, mid_x - gap // 2, mid_y - gap // 2], fill=WHITE)
    d.rectangle([mid_x + gap // 2, top, right, mid_y - gap // 2], fill=WHITE)
    d.rectangle([left, mid_y + gap // 2, mid_x - gap // 2, bottom], fill=WHITE)
    d.rectangle([mid_x + gap // 2, mid_y + gap // 2, right, bottom], fill=WHITE)

    def carve(cd):
        t = 22
        arm = 42
        # Top-left: +
        cx1, cy1 = (left + mid_x - gap // 2) // 2, (top + mid_y - gap // 2) // 2
        cd.rectangle([cx1 - arm, cy1 - t // 2, cx1 + arm, cy1 + t // 2], fill=255)
        cd.rectangle([cx1 - t // 2, cy1 - arm, cx1 + t // 2, cy1 + arm], fill=255)
        # Top-right: −
        cx2, cy2 = (mid_x + gap // 2 + right) // 2, cy1
        cd.rectangle([cx2 - arm, cy2 - t // 2, cx2 + arm, cy2 + t // 2], fill=255)
        # Bottom-left: ×
        cx3, cy3 = cx1, (mid_y + gap // 2 + bottom) // 2
        cd.line([(cx3 - 33, cy3 - 33), (cx3 + 33, cy3 + 33)], fill=255, width=t)
        cd.line([(cx3 + 33, cy3 - 33), (cx3 - 33, cy3 + 33)], fill=255, width=t)
        # Bottom-right: ÷
        cx4, cy4 = cx2, cy3
        cd.rectangle([cx4 - arm, cy4 - t // 2, cx4 + arm, cy4 + t // 2], fill=255)
        cd.ellipse([cx4 - 14, cy4 - 44, cx4 + 14, cy4 - 16], fill=255)
        cd.ellipse([cx4 - 14, cy4 + 16, cx4 + 14, cy4 + 44], fill=255)

    mask_erase(img, carve)
    return img


def draw_calendar():
    """WP 8.1 Calendar sheet with crisp top binding tabs & grid."""
    img, d = new_canvas()
    # Body
    d.rectangle([96, 134, 480, 466], fill=WHITE)
    # Two top ring tabs
    d.rectangle([168, 92, 206, 152], fill=WHITE)
    d.rectangle([370, 92, 408, 152], fill=WHITE)
    def carve(cd):
        # Inner body area leaving thick top header bar
        cd.rectangle([128, 214, 448, 434], fill=255)
        # Subtle holes around binding tabs
        cd.rectangle([156, 134, 168, 168], fill=255)
        cd.rectangle([206, 134, 218, 168], fill=255)
        cd.rectangle([358, 134, 370, 168], fill=255)
        cd.rectangle([408, 134, 420, 168], fill=255)
    mask_erase(img, carve)
    # Crisp 3x2 day squares inside calendar
    sq = 56
    gx0, gy0 = 166, 250
    step_x, step_y = 94, 86
    for r in range(2):
        for c in range(3):
            x = gx0 + c * step_x
            y = gy0 + r * step_y
            d.rectangle([x, y, x + sq, y + sq], fill=WHITE)
    return img


def draw_email():
    """WP 8.1 flat envelope with crisp V-flap cut."""
    img, d = new_canvas()
    d.rectangle([78, 154, 498, 426], fill=WHITE)
    def carve(cd):
        # V-fold flap lines
        cd.line([(68, 146), (288, 306), (508, 146)], fill=255, width=28)
        # Bottom diagonal corner seams (subtle Metro detail)
        cd.line([(72, 432), (206, 286)], fill=255, width=18)
        cd.line([(504, 432), (370, 286)], fill=255, width=18)
    mask_erase(img, carve)
    return img


def draw_browser():
    """Authentic Windows Phone 8.1 Internet Explorer 'e' logo with sweeping orbital swoosh."""
    img, d = new_canvas()
    # Render crisp bold geometric lowercase 'e' on 512x512
    font = load_font(390)
    bb = d.textbbox((0, 0), "e", font=font)
    tw, th = bb[2] - bb[0], bb[3] - bb[1]
    tx = (SS - tw) / 2.0 - bb[0]
    ty = (SS - th) / 2.0 - bb[1] + 6
    d.text((tx, ty), "e", font=font, fill=WHITE)

    # Diagonal transparent cutout band separating the iconic IE orbital ring
    orbit_cut = Image.new("L", (SS, SS), 0)
    od = ImageDraw.Draw(orbit_cut)
    od.arc([34, 152, 478, 368], start=142, end=330, fill=255, width=48)
    cut_rot = orbit_cut.rotate(-22, resample=Image.Resampling.BICUBIC, center=(SS / 2.0, SS / 2.0))
    from PIL import ImageChops
    img.putalpha(ImageChops.multiply(img.split()[3], cut_rot.point(lambda v: 255 - v)))

    # Crisp flat white sweeping orbital arc wrapping around the 'e'
    orbit = Image.new("RGBA", (SS, SS), TRANSPARENT)
    ord_d = ImageDraw.Draw(orbit)
    ord_d.arc([34, 152, 478, 368], start=132, end=338, fill=WHITE, width=26)
    orbit_rot = orbit.rotate(-22, resample=Image.Resampling.BICUBIC, center=(SS / 2.0, SS / 2.0))
    img.alpha_composite(orbit_rot)
    return img


def draw_games():
    """Authentic flat white WP 8.1 Games / Xbox gamepad controller."""
    img, d = new_canvas()
    cx, cy = SS * 0.50, SS * 0.48
    # Top body bar + smooth side grips (centered on 576x576)
    d.rounded_rectangle([128, 178, 448, 334], radius=78, fill=WHITE)
    d.ellipse([98, 226, 258, 414], fill=WHITE)
    d.ellipse([318, 226, 478, 414], fill=WHITE)
    # Center concave bridge cutout
    mask_erase(img, lambda cd: (
        cd.pieslice([210, 304, 366, 462], start=180, end=360, fill=255),
        # Left D-pad cross cutout
        cd.rectangle([188, 234, 212, 302], fill=255),
        cd.rectangle([166, 256, 234, 280], fill=255),
        # Right ABXY 4-button diamond cutout
        cd.ellipse([366, 226, 390, 250], fill=255),
        cd.ellipse([366, 282, 390, 306], fill=255),
        cd.ellipse([338, 254, 362, 278], fill=255),
        cd.ellipse([394, 254, 418, 278], fill=255),
        # Top center Xbox/guide dot cutout
        cd.ellipse([272, 202, 304, 234], fill=255),
    ))
    return img


def draw_office():
    """Authentic flat white WP 8.1 Microsoft Office ribbon-hexagon icon."""
    img, d = new_canvas()
    # Classic folded Office ribbon shape (centered on 576x576)
    pts = [
        (146, 188),
        (346, 110),
        (446, 142),
        (446, 436),
        (346, 470),
        (146, 408),
        (326, 428),
        (326, 200),
        (214, 230),
        (214, 358),
        (146, 386),
    ]
    d.polygon(pts, fill=WHITE)
    return img


def draw_maps():
    """WP 8.1 / HERE Maps flat location pin."""
    img, d = new_canvas()
    cx = SS * 0.50
    # Top circle + sharp teardrop tip
    d.ellipse([cx - 134, 92, cx + 134, 360], fill=WHITE)
    d.polygon([(cx - 118, 282), (cx, 488), (cx + 118, 282)], fill=WHITE)
    mask_erase(img, lambda cd: cd.ellipse([cx - 60, 166, cx + 60, 286], fill=255))
    return img


def draw_store():
    """Authentic Windows Phone 8.1 Store shopping bag with 4-pane window."""
    img, d = new_canvas()
    # Bag handle arch
    d.pieslice([204, 86, 372, 260], start=180, end=360, fill=WHITE)
    mask_erase(img, lambda cd: cd.ellipse([236, 118, 340, 240], fill=255))
    d.rectangle([204, 168, 236, 206], fill=WHITE)
    d.rectangle([340, 168, 372, 206], fill=WHITE)
    # Bag body
    d.rectangle([108, 194, 468, 474], fill=WHITE)
    # Carve classic 4-pane Windows logo inside bag
    def carve(cd):
        # Perspective-clean straight 4-pane (super crisp at small sizes)
        cx, cy = 288, 336
        s = 58
        g = 18
        cd.rectangle([cx - s - g // 2, cy - s - g // 2, cx - g // 2, cy - g // 2], fill=255)
        cd.rectangle([cx + g // 2, cy - s - g // 2, cx + s + g // 2, cy - g // 2], fill=255)
        cd.rectangle([cx - s - g // 2, cy + g // 2, cx - g // 2, cy + s + g // 2], fill=255)
        cd.rectangle([cx + g // 2, cy + g // 2, cx + s + g // 2, cy + s + g // 2], fill=255)
    mask_erase(img, carve)
    return img


def draw_files():
    """Flat WP 8.1 File Manager folder."""
    img, d = new_canvas()
    # Folder tab + body
    d.polygon([(82, 134), (242, 134), (282, 178), (494, 178), (494, 444), (82, 444)], fill=WHITE)
    # Crisp horizontal inner fold line
    mask_erase(img, lambda cd: cd.rectangle([82, 208, 494, 226], fill=255))
    return img


def draw_notes():
    """WP 8.1 Notes / OneNote flat page with ruled lines."""
    img, d = new_canvas()
    d.rounded_rectangle([120, 96, 456, 478], radius=12, fill=WHITE)
    def carve(cd):
        # Header stripe
        cd.rectangle([168, 152, 408, 180], fill=255)
        # Ruled lines
        for yy in (232, 290, 348, 406):
            cd.rectangle([168, yy, 408 if yy < 406 else 318, yy + 22], fill=255)
    mask_erase(img, carve)
    return img


def draw_recorder():
    """WP 8.1 flat Sound Recorder microphone."""
    img, d = new_canvas()
    cx = SS * 0.50
    # Capsule
    d.rounded_rectangle([cx - 64, 96, cx + 64, 314], radius=64, fill=WHITE)
    # U-cradle arc
    d.pieslice([cx - 114, 168, cx + 114, 384], start=0, end=180, fill=WHITE)
    mask_erase(img, lambda cd: cd.ellipse([cx - 86, 196, cx + 86, 356], fill=255))
    # Cradle top vertical tips (flat clean)
    d.rectangle([cx - 114, 232, cx - 86, 280], fill=WHITE)
    d.rectangle([cx + 86, 232, cx + 114, 280], fill=WHITE)
    # Clean transparent gap halo between capsule and U-cradle
    mask_erase(img, lambda cd: cd.rounded_rectangle([cx - 82, 80, cx + 82, 332], radius=82, fill=255))
    d.rounded_rectangle([cx - 64, 96, cx + 64, 314], radius=64, fill=WHITE)
    # Stand stem + base
    d.rectangle([cx - 16, 376, cx + 16, 446], fill=WHITE)
    d.rectangle([cx - 88, 442, cx + 88, 474], fill=WHITE)
    return img


def draw_video():
    """WP 8.1 flat Video clapper/film frame with play triangle."""
    img, d = new_canvas()
    d.rounded_rectangle([84, 134, 492, 442], radius=14, fill=WHITE)
    def carve(cd):
        # Play triangle centered
        cd.polygon([(246, 224), (246, 354), (362, 289)], fill=255)
        # Film sprocket holes on left & right
        for yy in (162, 232, 302, 372):
            cd.rectangle([108, yy, 146, yy + 38], fill=255)
            cd.rectangle([430, yy, 468, yy + 38], fill=255)
    mask_erase(img, carve)
    return img


def draw_downloads():
    """WP 8.1 flat Downloads arrow down to tray."""
    img, d = new_canvas()
    cx = SS * 0.50
    # Down arrow shaft + head
    d.rectangle([cx - 44, 102, cx + 44, 272], fill=WHITE)
    d.polygon([(cx - 118, 256), (cx + 118, 256), (cx, 386)], fill=WHITE)
    # Bottom tray
    d.rectangle([108, 422, 468, 466], fill=WHITE)
    d.rectangle([108, 378, 146, 466], fill=WHITE)
    d.rectangle([430, 378, 468, 466], fill=WHITE)
    return img


def draw_stk():
    """Flat WP 8.1 SIM Toolkit card with notched corner and chip."""
    img, d = new_canvas()
    # Classic notched SIM card
    d.polygon([
        (142, 98), (358, 98), (434, 174), (434, 474), (142, 474)
    ], fill=WHITE)
    def carve(cd):
        # Chip outer outline
        cd.rounded_rectangle([196, 246, 380, 412], radius=22, fill=255)
    mask_erase(img, carve)
    # Chip inner flat pads
    d.rounded_rectangle([222, 272, 354, 386], radius=12, fill=WHITE)
    mask_erase(img, lambda cd: (
        cd.rectangle([280, 268, 296, 390], fill=255),
        cd.rectangle([218, 322, 358, 336], fill=255),
    ))
    return img


def draw_sim_contacts():
    """SIM card with crisp person silhouette for SIM Contacts."""
    img, d = new_canvas()
    d.polygon([(142, 98), (358, 98), (434, 174), (434, 474), (142, 474)], fill=WHITE)
    mask_erase(img, lambda cd: (
        cd.ellipse([236, 210, 340, 314], fill=255),
        cd.pieslice([194, 326, 382, 504], start=180, end=360, fill=255),
    ))
    return img


def draw_care():
    """Nokia Care flat medical/support heart or lifebuoy cross."""
    img, d = new_canvas()
    cx, cy = SS * 0.50, SS * 0.50
    # Clean circle with cross cutout
    d.ellipse([104, 104, 472, 472], fill=WHITE)
    mask_erase(img, lambda cd: (
        cd.rectangle([cx - 38, 186, cx + 38, 390], fill=255),
        cd.rectangle([186, cy - 38, 390, cy + 38], fill=255),
    ))
    return img


def draw_backup():
    """Flat WP 8.1 cloud upload icon for Backup."""
    img, d = new_canvas()
    d.ellipse([102, 240, 268, 404], fill=WHITE)
    d.ellipse([184, 148, 376, 340], fill=WHITE)
    d.ellipse([306, 224, 474, 392], fill=WHITE)
    d.rectangle([184, 286, 394, 404], fill=WHITE)
    mask_erase(img, lambda cd: (
        cd.polygon([(288, 228), (224, 306), (352, 306)], fill=255),
        cd.rectangle([264, 298, 312, 376], fill=255),
    ))
    return img


def draw_tv():
    """Flat WP 8.1 Digital TV with rabbit-ear antennas."""
    img, d = new_canvas()
    d.line([(244, 180), (174, 102)], fill=WHITE, width=24)
    d.line([(332, 180), (402, 102)], fill=WHITE, width=24)
    d.rounded_rectangle([84, 178, 492, 434], radius=16, fill=WHITE)
    mask_erase(img, lambda cd: cd.rounded_rectangle([120, 214, 456, 398], radius=6, fill=255))
    d.rectangle([210, 444, 366, 472], fill=WHITE)
    return img


def draw_search():
    """Flat WP 8.1 magnifying glass."""
    img, d = new_canvas()
    d.ellipse([114, 114, 384, 384], fill=WHITE)
    mask_erase(img, lambda cd: cd.ellipse([156, 156, 342, 342], fill=255))
    d.line([(342, 342), (464, 464)], fill=WHITE, width=46)
    return img


def draw_update():
    """Flat WP 8.1 Phone Update circular sync arrows with crisp tangent heads."""
    img, d = new_canvas()
    cx, cy = SS * 0.50, SS * 0.50
    r_out, r_in = 176, 132
    r_mid = (r_out + r_in) * 0.5
    d.ellipse([cx - r_out, cy - r_out, cx + r_out, cy + r_out], fill=WHITE)
    mask_erase(img, lambda cd: (
        cd.ellipse([cx - r_in, cy - r_in, cx + r_in, cy + r_in], fill=255),
        # Clean top-right and bottom-left arc breaks
        cd.polygon([(cx, cy), (cx + 220, cy - 20), (cx + 120, cy - 220)], fill=255),
        cd.polygon([(cx, cy), (cx - 220, cy + 20), (cx - 120, cy + 220)], fill=255),
    ))
    # Top-right arrowhead pointing clockwise down-right
    d.polygon([
        (cx + r_mid * 0.54, cy - r_mid * 0.84),
        (cx + r_mid * 0.08, cy - r_mid * 1.12),
        (cx + r_mid * 0.24, cy - r_mid * 0.48),
    ], fill=WHITE)
    # Bottom-left arrowhead pointing clockwise up-left
    d.polygon([
        (cx - r_mid * 0.54, cy + r_mid * 0.84),
        (cx - r_mid * 0.08, cy + r_mid * 1.12),
        (cx - r_mid * 0.24, cy + r_mid * 0.48),
    ], fill=WHITE)
    return img


def draw_bluetooth():
    """Clean flat WP 8.1 Bluetooth glyph."""
    img, d = new_canvas()
    cx = SS * 0.50
    pts = [
        (cx - 110, 198),
        (cx + 98, 376),
        (cx, 468),
        (cx, 108),
        (cx + 98, 200),
        (cx - 110, 378),
    ]
    d.line(pts, fill=WHITE, width=36, joint="curve")
    return img


def draw_account():
    """Flat WP 8.1 account badge (person in clean ring)."""
    img, d = new_canvas()
    cx, cy = SS * 0.50, SS * 0.50
    d.ellipse([102, 102, 474, 474], fill=WHITE)
    mask_erase(img, lambda cd: cd.ellipse([134, 134, 442, 442], fill=255))
    d.ellipse([cx - 56, 174, cx + 56, 286], fill=WHITE)
    d.pieslice([cx - 110, 302, cx + 110, 486], start=180, end=360, fill=WHITE)
    # Clip bottom cleanly to inner circle
    clip = Image.new("L", (SS, SS), 0)
    ImageDraw.Draw(clip).ellipse([130, 130, 446, 446], fill=255)
    outer_ring = Image.new("L", (SS, SS), 0)
    od = ImageDraw.Draw(outer_ring)
    od.ellipse([102, 102, 474, 474], fill=255)
    od.ellipse([134, 134, 442, 442], fill=0)
    from PIL import ImageChops
    final_a = ImageChops.lighter(outer_ring, ImageChops.multiply(img.split()[3], clip))
    img.putalpha(final_a)
    return img


def draw_keyboard():
    """Flat WP 8.1 keyboard grid."""
    img, d = new_canvas()
    d.rounded_rectangle([72, 166, 504, 412], radius=14, fill=WHITE)
    def carve(cd):
        # Row 1 keys (5)
        for i in range(5):
            x = 104 + i * 78
            cd.rectangle([x, 200, x + 56, 250], fill=255)
        # Row 2 keys (5)
        for i in range(5):
            x = 104 + i * 78
            cd.rectangle([x, 268, x + 56, 318], fill=255)
        # Space bar row
        cd.rectangle([104, 336, 160, 382], fill=255)
        cd.rectangle([182, 336, 394, 382], fill=255)
        cd.rectangle([416, 336, 472, 382], fill=255)
    mask_erase(img, carve)
    return img


def draw_broadcast():
    """Flat WP 8.1 broadcast tower / signal waves."""
    img, d = new_canvas()
    cx, cy = SS * 0.50, 260
    d.ellipse([cx - 32, cy - 32, cx + 32, cy + 32], fill=WHITE)
    d.line([(cx, cy + 20), (cx - 72, 456)], fill=WHITE, width=26)
    d.line([(cx, cy + 20), (cx + 72, 456)], fill=WHITE, width=26)
    d.line([(cx - 46, 390), (cx + 46, 390)], fill=WHITE, width=22)
    for rad in (92, 152):
        d.arc([cx - rad, cy - rad, cx + rad, cy + rad], start=135, end=225, fill=WHITE, width=24)
        d.arc([cx - rad, cy - rad, cx + rad, cy + rad], start=315, end=45, fill=WHITE, width=24)
    return img


def draw_feedback():
    """Flat WP 8.1 feedback bubble with exclamation mark."""
    img, d = new_canvas()
    d.rounded_rectangle([92, 126, 484, 386], radius=18, fill=WHITE)
    d.polygon([(334, 380), (428, 466), (428, 380)], fill=WHITE)
    mask_erase(img, lambda cd: (
        cd.rectangle([268, 174, 308, 286], fill=255),
        cd.ellipse([266, 308, 310, 352], fill=255),
    ))
    return img


def draw_modes():
    """Flat WP 8.1 Smart Mode / toggle sliders."""
    img, d = new_canvas()
    for y, kx in [(176, 350), (288, 224), (400, 376)]:
        d.rectangle([104, y - 16, 472, y + 16], fill=WHITE)
        mask_erase(img, lambda cd, yy=y, xx=kx: cd.rectangle([xx - 48, yy - 54, xx + 48, yy + 54], fill=255))
        d.rectangle([kx - 30, y - 42, kx + 30, y + 42], fill=WHITE)
    return img


def draw_wallpaper():
    """Flat WP 8.1 Wallpaper / screensaver diamond tiles."""
    img, d = new_canvas()
    cx, cy = SS * 0.50, SS * 0.50
    for dx, dy in [(-82, 0), (82, 0), (0, -82), (0, 82)]:
        px, py = cx + dx, cy + dy
        d.polygon([(px, py - 66), (px + 66, py), (px, py + 66), (px - 66, py)], fill=WHITE)
    return img


def draw_sync():
    """Flat WP 8.1 cloud / sync symbol."""
    img, d = new_canvas()
    cx, cy = SS * 0.50, SS * 0.50
    d.ellipse([104, 244, 266, 404], fill=WHITE)
    d.ellipse([184, 146, 384, 346], fill=WHITE)
    d.ellipse([306, 226, 474, 394], fill=WHITE)
    d.rectangle([184, 290, 394, 404], fill=WHITE)
    return img


def draw_app_default():
    """Clean 4-square WP 8.1 Metro grid fallback icon."""
    img, d = new_canvas()
    left, top, right, bottom = 122, 122, 454, 454
    gap = 26
    mid_x = (left + right) // 2
    mid_y = (top + bottom) // 2
    d.rectangle([left, top, mid_x - gap // 2, mid_y - gap // 2], fill=WHITE)
    d.rectangle([mid_x + gap // 2, top, right, mid_y - gap // 2], fill=WHITE)
    d.rectangle([left, mid_y + gap // 2, mid_x - gap // 2, bottom], fill=WHITE)
    d.rectangle([mid_x + gap // 2, mid_y + gap // 2, right, bottom], fill=WHITE)
    return img


ICONS = {
    "phone": draw_phone,
    "messaging": draw_messaging,
    "people": draw_people,
    "sim_contacts": draw_sim_contacts,
    "camera": draw_camera,
    "photos": draw_photos,
    "photo_editor": draw_photo_editor,
    "music": draw_music,
    "fm_radio": draw_fm_radio,
    "settings": draw_settings,
    "android_settings": draw_android_settings,
    "clock": draw_clock,
    "calculator": draw_calculator,
    "calendar": draw_calendar,
    "email": draw_email,
    "browser": draw_browser,
    "maps": draw_maps,
    "store": draw_store,
    "files": draw_files,
    "notes": draw_notes,
    "recorder": draw_recorder,
    "video": draw_video,
    "downloads": draw_downloads,
    "stk": draw_stk,
    "care": draw_care,
    "backup": draw_backup,
    "tv": draw_tv,
    "search": draw_search,
    "update": draw_update,
    "bluetooth": draw_bluetooth,
    "account": draw_account,
    "keyboard": draw_keyboard,
    "broadcast": draw_broadcast,
    "feedback": draw_feedback,
    "modes": draw_modes,
    "wallpaper": draw_wallpaper,
    "sync": draw_sync,
    "games": draw_games,
    "office": draw_office,
    "app_default": draw_app_default,
}


def build_preview(saved_names):
    cols = 8
    cell = 112
    rows = math.ceil(len(saved_names) / float(cols))
    pad = 16
    header_h = 44
    sheet = Image.new("RGB", (pad * 2 + cols * cell, header_h + rows * cell + pad), (12, 12, 12))
    d = ImageDraw.Draw(sheet)
    f_title = load_font(20)
    f_lbl = load_font(12)
    src_note = "segmdl2.ttf (official)" if HAS_SEGMDL2 else "WP 8.1 vectors (512->144 LANCZOS)"
    d.text((pad, 12), f"WP 8.1 App Icons — {src_note}", font=f_title, fill=(255, 255, 255))
    for i, name in enumerate(saved_names):
        r, c = divmod(i, cols)
        x0 = pad + c * cell
        y0 = header_h + r * cell
        d.rectangle((x0 + 4, y0 + 4, x0 + cell - 4, y0 + cell - 24), fill=(0, 120, 215))
        with Image.open(os.path.join(OUT_DIR, f"ic_wp81_{name}.png")) as im:
            thumb = im.convert("RGBA").resize((60, 60), Image.Resampling.LANCZOS)
            sheet.paste(thumb, (x0 + (cell - 60) // 2, y0 + 16), thumb)
        d.text((x0 + 8, y0 + cell - 20), name[:14], font=f_lbl, fill=(210, 215, 225))
    os.makedirs(os.path.dirname(PREVIEW_PATH), exist_ok=True)
    sheet.save(PREVIEW_PATH)


def main():
    saved = []
    names = list(ICONS.keys())
    for name in names:
        img = render_mdl2_icon(name)
        if img is None:
            img = recenter_square(ICONS[name](), target_span=392)
        saved.append(save_icon(img, name))
    build_preview(names)
    src_note = "segmdl2.ttf" if HAS_SEGMDL2 else "512x512 WP 8.1 vectors"
    print(f"Generated {len(saved)} WP 8.1 icons ({TARGET}x{TARGET} RGBA, source={src_note}) into {OUT_DIR}")
    print(f"Preview saved: {PREVIEW_PATH}")


if __name__ == "__main__":
    main()
