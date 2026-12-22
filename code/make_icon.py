#!/usr/bin/env python3
"""Draw Lendling's 1024 px app icon in code: an arrow that goes out and comes back.

Run from code/:  uv run --no-project --with pillow python make_icon.py
"""
import math
from pathlib import Path
from PIL import Image, ImageDraw

S = 4096  # draw big, shrink later for smooth edges
img = Image.new("RGB", (S, S), "#1d4ed8")
d = ImageDraw.Draw(img)
cx = cy = S // 2
r, w = int(S * .28), int(S * .085)
start, end = -50, 230  # degrees, clockwise from 3 o'clock
d.arc([cx - r, cy - r, cx + r, cy + r], start, end, fill="white", width=w)
mid = r - w / 2
a = math.radians(start)
d.ellipse([cx + mid*math.cos(a) - w/2, cy + mid*math.sin(a) - w/2,
           cx + mid*math.cos(a) + w/2, cy + mid*math.sin(a) + w/2], fill="white")
a = math.radians(end)
px, py = cx + mid*math.cos(a), cy + mid*math.sin(a)
tx, ty = -math.sin(a), math.cos(a)      # direction of travel
nx, ny = math.cos(a), math.sin(a)
h = w * 1.35
d.polygon([(px + nx*h, py + ny*h), (px - nx*h, py - ny*h),
           (px + tx*h*1.7, py + ty*h*1.7)], fill="white")
b = int(S * .075)
d.rounded_rectangle([cx - b, cy - b, cx + b, cy + b], b // 3, fill="#fdba74")
out = Path(__file__).parent / "Lendling/Lendling/Assets.xcassets/AppIcon.appiconset/icon.png"
img.resize((1024, 1024), Image.LANCZOS).save(out)
print(out.name, "written")
