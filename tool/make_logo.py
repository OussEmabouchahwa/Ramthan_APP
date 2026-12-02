"""Draws the Sakina logo: a gold mihrab arch holding a crescent and a star.

The logo is written as SVG (sharp at every size), then turned into PNGs
with headless Chromium (Playwright):

  assets/logo/logo_mark.svg           the mark alone (used inside the app)
  assets/logo/app_icon.svg            mark on the green background
  assets/logo/app_icon.png            1024x1024, full background (iOS, web, Android legacy)
  assets/logo/app_icon_foreground.png 1024x1024, transparent (Android adaptive icon)

Run:  python tool/make_logo.py   then   dart run flutter_launcher_icons
"""
import math
import sys
from pathlib import Path

ROOT = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parent.parent
OUT = ROOT / "assets" / "logo"
OUT.mkdir(parents=True, exist_ok=True)

GREEN_LIGHT = "#17604F"
GREEN = "#0E3B33"  # brand
GREEN_DARK = "#08251F"
GOLD_LIGHT = "#F1D9A4"
GOLD = "#D4A853"
GOLD_DARK = "#A87A2E"  # close to accent #B8893B


def crescent_path(cx, cy, r, dx, dy, r2):
    """Crescent = circle (cx,cy,r) minus circle (cx+dx, cy+dy, r2)."""
    x2, y2 = cx + dx, cy + dy
    d = math.hypot(dx, dy)
    a = (r * r - r2 * r2 + d * d) / (2 * d)
    h = math.sqrt(r * r - a * a)
    mx, my = cx + a * dx / d, cy + a * dy / d
    p1 = (mx + h * dy / d, my - h * dx / d)
    p2 = (mx - h * dy / d, my + h * dx / d)
    return (
        f"M{p1[0]:.2f},{p1[1]:.2f} "
        f"A{r},{r} 0 1 0 {p2[0]:.2f},{p2[1]:.2f} "
        f"A{r2},{r2} 0 0 1 {p1[0]:.2f},{p1[1]:.2f} Z"
    )


def sparkle_path(cx, cy, r):
    """4-point star with curved sides."""
    k = r * 0.18
    return (
        f"M{cx},{cy - r} Q{cx + k},{cy - k} {cx + r},{cy} "
        f"Q{cx + k},{cy + k} {cx},{cy + r} "
        f"Q{cx - k},{cy + k} {cx - r},{cy} "
        f"Q{cx - k},{cy - k} {cx},{cy - r} Z"
    )


# Mark geometry in a 100x100 box.
ARCH = "M27,82 V48 C27,33 39,24 50,13 C61,24 73,33 73,48 V82"
INNER_ARCH = "M33.5,82 V49 C33.5,37 42,30 50,21.5 C58,30 66.5,37 66.5,49 V82"
CRESCENT = crescent_path(48, 55, 12.5, 5.2, -3.6, 10.6)
STAR = sparkle_path(57.5, 47.5, 4.2)


def mark(gid="g"):
    """The mark's SVG elements (gold gradient id = gid)."""
    return f"""
  <defs>
    <linearGradient id="{gid}" gradientUnits="userSpaceOnUse" x1="0" y1="12" x2="0" y2="85">
      <stop offset="0" stop-color="{GOLD_LIGHT}"/>
      <stop offset="0.55" stop-color="{GOLD}"/>
      <stop offset="1" stop-color="{GOLD_DARK}"/>
    </linearGradient>
  </defs>
  <path d="{ARCH}" fill="none" stroke="url(#{gid})" stroke-width="5" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="{INNER_ARCH}" fill="none" stroke="url(#{gid})" stroke-width="1.2" stroke-linecap="round" opacity="0.55"/>
  <path d="M19,82 H81" stroke="url(#{gid})" stroke-width="5" stroke-linecap="round"/>
  <path d="{CRESCENT}" fill="url(#{gid})"/>
  <path d="{STAR}" fill="{GOLD_LIGHT}"/>"""


def mark_svg():
    return f'<svg width="100" height="100" viewBox="0 0 100 100" xmlns="http://www.w3.org/2000/svg">{mark()}\n</svg>\n'


def icon_svg(mark_ratio, background):
    """Full icon (or transparent foreground) in a 1024 box."""
    size = 1024 * mark_ratio
    off = (1024 - size) / 2
    bg = ""
    if background:
        bg = f"""
  <defs>
    <radialGradient id="bg" cx="0.5" cy="0.38" r="0.75">
      <stop offset="0" stop-color="{GREEN_LIGHT}"/>
      <stop offset="0.6" stop-color="{GREEN}"/>
      <stop offset="1" stop-color="{GREEN_DARK}"/>
    </radialGradient>
  </defs>
  <rect width="1024" height="1024" fill="url(#bg)"/>"""
    return (
        '<svg width="1024" height="1024" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">'
        f"{bg}\n  <g transform=\"translate({off:.1f},{off:.1f}) scale({size / 100:.3f})\">{mark()}\n  </g>\n</svg>\n"
    )


def to_png(svg_text, path):
    from playwright.sync_api import sync_playwright

    html = f"<html><body style='margin:0;background:transparent'>{svg_text}</body></html>"
    with sync_playwright() as p:
        browser = p.chromium.launch()
        page = browser.new_page(viewport={"width": 1024, "height": 1024})
        page.set_content(html)
        page.locator("svg").screenshot(path=str(path), omit_background=True)
        browser.close()


(OUT / "logo_mark.svg").write_text(mark_svg(), encoding="utf-8")
full = icon_svg(0.70, background=True)
(OUT / "app_icon.svg").write_text(full, encoding="utf-8")
to_png(full, OUT / "app_icon.png")
# Android adaptive icons crop the outside: keep the mark in the middle ~60%.
to_png(icon_svg(0.56, background=False), OUT / "app_icon_foreground.png")
print("ok")
