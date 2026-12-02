"""Draws the Sakina logo: gold 8-point star on deep green.

Outputs (in the project):
  assets/logo/app_icon.png            1024x1024, full background (iOS, web, Android legacy)
  assets/logo/app_icon_foreground.png 1024x1024, transparent (Android adaptive)
  assets/logo/logo_mark.svg           the star alone, used inside the app
"""
import math
import sys
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parent.parent
OUT = ROOT / "assets" / "logo"
OUT.mkdir(parents=True, exist_ok=True)

GREEN = (14, 59, 51)       # brand  #0E3B33
GOLD = (184, 137, 59)      # accent #B8893B
GOLD_LIGHT = (232, 201, 140)


def star_points(cx, cy, outer):
    """8-point star = square + diamond. 16 points: outer, inner, outer…"""
    inner = outer * math.cos(math.pi / 4) / math.cos(math.pi / 8)
    pts = []
    for i in range(16):
        r = outer if i % 2 == 0 else inner
        a = -math.pi / 2 + i * math.pi / 8
        pts.append((cx + r * math.cos(a), cy + r * math.sin(a)))
    return pts


def draw_mark(draw, cx, cy, size):
    """Star + green circle + gold ring + small gold dot."""
    outer = size / 2
    draw.polygon(star_points(cx, cy, outer), fill=GOLD)
    # thin inner star line for detail
    # thin light line = light star with a slightly smaller gold star on top
    draw.polygon(star_points(cx, cy, outer * 0.87), fill=GOLD_LIGHT)
    draw.polygon(star_points(cx, cy, outer * 0.85), fill=GOLD)
    r1 = outer * 0.52
    draw.ellipse((cx - r1, cy - r1, cx + r1, cy + r1), fill=GREEN)
    r2 = outer * 0.40
    w = max(2, int(size * 0.018))
    draw.ellipse((cx - r2, cy - r2, cx + r2, cy + r2), outline=GOLD_LIGHT, width=w)
    # crescent: gold disc minus offset green disc
    r3 = outer * 0.22
    draw.ellipse((cx - r3, cy - r3, cx + r3, cy + r3), fill=GOLD_LIGHT)
    off = r3 * 0.45
    draw.ellipse((cx - r3 + off, cy - r3 - off * 0.3, cx + r3 + off, cy + r3 - off * 0.3), fill=GREEN)


def render(path, background, mark_ratio):
    scale = 4  # draw big, then shrink = smooth edges
    s = 1024 * scale
    img = Image.new("RGBA", (s, s), GREEN + (255,) if background else (0, 0, 0, 0))
    draw_mark(ImageDraw.Draw(img), s / 2, s / 2, s * mark_ratio)
    img.resize((1024, 1024), Image.LANCZOS).save(path)


render(OUT / "app_icon.png", background=True, mark_ratio=0.72)
# Android adaptive icons crop the outside: keep the star in the middle 60%.
render(OUT / "app_icon_foreground.png", background=False, mark_ratio=0.56)

# SVG for the app (same geometry, 100x100).
pts = " ".join(f"{x:.2f},{y:.2f}" for x, y in star_points(50, 50, 50))
pts2 = " ".join(f"{x:.2f},{y:.2f}" for x, y in star_points(50, 50, 43))
svg = f"""<svg width="100" height="100" viewBox="0 0 100 100" xmlns="http://www.w3.org/2000/svg">
<polygon points="{pts}" fill="#B8893B"/>
<polygon points="{pts2}" fill="none" stroke="#E8C98C" stroke-width="1.2"/>
<circle cx="50" cy="50" r="26" fill="#0E3B33"/>
<circle cx="50" cy="50" r="20" fill="none" stroke="#E8C98C" stroke-width="1.8"/>
<circle cx="50" cy="50" r="11" fill="#E8C98C"/>
<circle cx="54.95" cy="48.52" r="11" fill="#0E3B33"/>
</svg>
"""
(OUT / "logo_mark.svg").write_text(svg, encoding="utf-8")
print("ok")
