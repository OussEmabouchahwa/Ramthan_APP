"""Draws the Sakina logo: a gold rosette (8 dots around one) on indigo.

Flat colors only (Kairouan design: gold is the only accent, no gradient).
The logo is written as SVG, then turned into PNGs with headless Chromium
(Playwright):

  assets/logo/logo_mark.svg           the rosette alone
  assets/logo/app_icon.svg            rosette on the indigo background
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

INDIGO = "#10163F"  # dark ground
GOLD = "#D6AE55"


def mark():
    """Rosette in a 100x100 box: one dot in the middle, 8 on a ring."""
    dots = [f'<circle cx="50" cy="50" r="10" fill="{GOLD}"/>']
    for k in range(8):
        a = k * math.pi / 4
        x, y = 50 + 36 * math.cos(a), 50 + 36 * math.sin(a)
        dots.append(f'<circle cx="{x:.2f}" cy="{y:.2f}" r="7.5" fill="{GOLD}"/>')
    return "\n  " + "\n  ".join(dots)


def mark_svg():
    return f'<svg width="100" height="100" viewBox="0 0 100 100" xmlns="http://www.w3.org/2000/svg">{mark()}\n</svg>\n'


def icon_svg(mark_ratio, background):
    """Full icon (or transparent foreground) in a 1024 box."""
    size = 1024 * mark_ratio
    off = (1024 - size) / 2
    bg = f'\n  <rect width="1024" height="1024" fill="{INDIGO}"/>' if background else ""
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
full = icon_svg(0.56, background=True)
(OUT / "app_icon.svg").write_text(full, encoding="utf-8")
to_png(full, OUT / "app_icon.png")
# Android adaptive icons crop the outside: keep the mark in the middle ~45%.
to_png(icon_svg(0.44, background=False), OUT / "app_icon_foreground.png")
print("ok")
