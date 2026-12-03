"""Draw the Mind30 icon PNGs (needs Pillow). Usage: python3 scripts/make_icons.py"""
import os
from PIL import Image, ImageDraw
ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
def icon(size):
    S = 4 * size; k = S / 64; im = Image.new("RGBA", (S, S), (0, 0, 0, 0)); d = ImageDraw.Draw(im)
    d.rounded_rectangle([0, 0, S - 1, S - 1], radius=14 * k, fill="#0d0b14")
    v, t = "#b794f6", "#5eead4"; w = int(3.6 * k)
    d.ellipse([15 * k, 13 * k, 49 * k, 47 * k], outline=v, width=int(4 * k))
    d.line([32 * k, 15 * k, 32 * k, 45 * k], fill=t, width=w)
    for box, a0, a1 in (([18, 20, 30, 32], 300, 60), ([34, 20, 46, 32], 120, 240)):
        d.arc([x * k for x in box], a0, a1, fill=t, width=w)
    d.arc([22 * k, 28 * k, 42 * k, 40 * k], 20, 160, fill=t, width=w)
    d.line([26 * k, 49 * k, 32 * k, 55 * k, 38 * k, 49 * k], fill=v, width=int(4 * k), joint="curve")
    return im.resize((size, size), Image.LANCZOS)
for s in (192, 512): icon(s).save(os.path.join(ROOT, "web", f"icon-{s}.png"))
icon(192).save(os.path.join(ROOT, "android", "res", "mipmap", "ic_launcher.png"))
