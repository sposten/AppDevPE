#!/usr/bin/env python3
"""Rebuild every SVG figure in "The Pro Enough Guide to App Development".

Run from the repo root:
  uv run --no-project --with matplotlib python figures/make_figures.py
Blue, orange, ink and gray only, always with a label, hatch or line style too.
"""
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Circle, FancyBboxPatch, Rectangle

HERE = Path(__file__).resolve().parent
BLUE, ORANGE, INK, GRAY = "#2563eb", "#ea580c", "#0f172a", "#64748b"
LBLUE, LORANGE, LGRAY = "#dbeafe", "#ffedd5", "#f1f5f9"
plt.rcParams.update({
    "svg.fonttype": "path", "font.size": 10.5, "text.color": INK,
    "axes.edgecolor": INK, "axes.labelcolor": INK, "xtick.color": INK,
    "ytick.color": INK, "axes.spines.top": False, "axes.spines.right": False,
    "figure.facecolor": "white", "hatch.linewidth": 0.7,
})


def save(fig, name):
    fig.savefig(HERE / f"{name}.svg", bbox_inches="tight", pad_inches=0.06)
    plt.close(fig)


def canvas(w, h, xmax, ymax):
    fig, ax = plt.subplots(figsize=(w, h))
    ax.set_xlim(0, xmax); ax.set_ylim(ymax, 0)
    ax.set_aspect("equal"); ax.axis("off")
    return fig, ax


def box(ax, x, y, w, h, fc="white", ec=INK, r=6, lw=1.2, **kw):
    ax.add_patch(FancyBboxPatch((x + r, y + r), w - 2*r, h - 2*r,
                                boxstyle=f"round,pad={r}", fc=fc, ec=ec, lw=lw, **kw))


def anatomy():
    fig, ax = canvas(6.5, 5.6, 520, 450)
    x, y, w, h = 160, 8, 200, 434
    box(ax, x, y, w, h, r=24, lw=2)
    ax.add_patch(Rectangle((x+3, y+24), w-6, 26, fc=LGRAY, ec="none", hatch="////", alpha=.9))
    ax.add_patch(Rectangle((x+3, y+h-40), w-6, 17, fc=LGRAY, ec="none", hatch="////", alpha=.9))
    ax.plot([x+2, x+w-2], [y+50]*2, "--", color=BLUE, lw=1.6)
    ax.plot([x+2, x+w-2], [y+h-41]*2, "--", color=BLUE, lw=1.6)
    ax.add_patch(Circle((x+w-26, y+72), 14, fc=LBLUE, ec=BLUE, lw=1.6))
    ax.text(x+w-26, y+72, "+", ha="center", va="center", fontsize=14)
    ax.text(x+16, y+74, "Screen title", va="center", fontsize=12.5, weight="bold")
    for i in range(4):
        yy = y + 102 + i*52
        box(ax, x+12, yy, w-24, 44, fc=LGRAY, ec=GRAY, r=5)
        ax.text(x+22, yy+15, f"Row {i+1}", va="center", fontsize=10, weight="bold")
        ax.text(x+22, yy+31, "supporting text", va="center", fontsize=8.5)
        ax.text(x+w-24, yy+22, "›", va="center", ha="center", fontsize=14)
    box(ax, x+20, y+332, w-40, 40, fc=BLUE, ec=BLUE, r=8)
    ax.text(x+w/2, y+352, "Main action", ha="center", va="center", color="white", weight="bold")

    def note(tx, ty, s, px, py, ha):
        ax.annotate(s, xy=(px, py), xytext=(tx, ty), ha=ha, va="center", fontsize=9.5,
                    arrowprops=dict(arrowstyle="-", color=GRAY, lw=1))
    note(146, 45, "Clock and camera\nlive here: keep out", x+20, y+37, "right")
    note(146, 175, "Rows at least\n44 pt tall", x+12, y+176, "right")
    note(146, 412, "Home gesture area:\nno buttons", x+20, y+h-31, "right")
    note(374, 52, "Safe area edge\n(dashed)", x+w-2, y+50, "left")
    note(374, 118, "Symbol button: needs a\nspoken label, 44 x 44 pt\ntap area", x+w-13, y+76, "left")
    note(374, 360, "One main action,\nin thumb reach", x+w-20, y+352, "left")
    save(fig, "screen_anatomy")


def lum(h):
    v = [int(h[i:i+2], 16)/255 for i in (1, 3, 5)]
    v = [c/12.92 if c <= .04045 else ((c+.055)/1.055)**2.4 for c in v]
    return .2126*v[0] + .7152*v[1] + .0722*v[2]


def ratio(a, b):
    hi, lo = sorted((lum(a), lum(b)), reverse=True)
    return (hi+.05)/(lo+.05)


def contrast():
    pairs = [("#aaaaaa", "#ffffff"), ("#ea580c", "#ffffff"), ("#64748b", "#ffffff"),
             ("#1d4ed8", "#ffffff"), ("#9a3412", "#ffffff"), ("#fdba74", "#1c1c1e")]
    fig, axes = plt.subplots(2, 3, figsize=(6.5, 2.9))
    for ax, (fg, bg) in zip(axes.flat, pairs):
        r = ratio(fg, bg)
        verdict = "passes for all text" if r >= 4.5 else "large text only" if r >= 3 else "fails"
        mark = "✓" if r >= 4.5 else "◐" if r >= 3 else "✕"
        ax.set_facecolor(bg); ax.set_xticks([]); ax.set_yticks([])
        for s in ax.spines.values(): s.set_visible(True); s.set_color(GRAY)
        ax.text(.5, .5, "Due tomorrow", color=fg, ha="center", va="center", fontsize=13,
                transform=ax.transAxes)
        ax.set_xlabel(f"{fg} on {bg}\n{r:.2f}:1  {mark} {verdict}", fontsize=8.8)
        print(fg, bg, round(r, 2))
    fig.tight_layout(h_pad=1.2)
    save(fig, "contrast")


def adaptive():
    fig, ax = canvas(6.5, 2.75, 560, 236)

    def rows(x, y, w, n, sel=None):
        for i in range(n):
            box(ax, x, y+i*30, w, 24, fc=LBLUE if i == sel else LGRAY,
                ec=BLUE if i == sel else GRAY, r=4, lw=1.6 if i == sel else .8)
    box(ax, 10, 12, 92, 180, r=10, lw=2); rows(20, 46, 72, 4)
    ax.text(56, 32, "List", ha="center", weight="bold")
    ax.annotate("", (128, 100), (106, 100), arrowprops=dict(arrowstyle="->", color=INK))
    ax.text(117, 88, "tap", ha="center", fontsize=9)
    box(ax, 132, 12, 92, 180, r=10, lw=2)
    ax.text(178, 32, "Detail", ha="center", weight="bold")
    box(ax, 142, 46, 72, 100, fc=LBLUE, ec=BLUE, r=4)
    ax.text(117, 214, "Compact width: one at a time\n(phones, a closed fold)", ha="center", va="center", fontsize=9.5)
    box(ax, 266, 12, 284, 180, r=10, lw=2)
    ax.plot([366, 366], [14, 190], color=GRAY, lw=1)
    ax.text(316, 32, "List", ha="center", weight="bold"); rows(276, 46, 80, 4, sel=1)
    ax.text(458, 32, "Detail", ha="center", weight="bold")
    box(ax, 378, 46, 160, 110, fc=LBLUE, ec=BLUE, r=4)
    ax.text(408, 214, "Regular width: both at once\n(iPad, an open fold)", ha="center", va="center", fontsize=9.5)
    save(fig, "adaptive_layout")


def timezone():
    fig, ax = plt.subplots(figsize=(6.5, 2.3))
    ax.axis("off"); ax.set_xlim(-15, 40); ax.set_ylim(-.95, 2.1)
    # hours from midnight Dec 24 in New York; Tokyo runs 14 hours ahead in December
    for y, name, shift, c, ls in ((1.2, "New York", 0, BLUE, "-"), (0, "Tokyo", -14, ORANGE, "--")):
        for d in range(23, 27):
            a, b = (d-24)*24+shift, (d-23)*24+shift
            a2, b2 = max(a, -6), min(b, 40)
            if a2 >= b2: continue
            ax.add_patch(Rectangle((a2, y), b2-a2, .6, fc="white", ec=c, lw=1.8, ls=ls))
            if b2-a2 > 6: ax.text((a2+b2)/2 + (5 if (name, d) == ("Tokyo", 25) else 0), y+.3, f"Dec {d}", ha="center", va="center")
        ax.text(-6.6, y+.3, name, ha="right", va="center", weight="bold")
    ax.plot([20, 20], [-.25, 2.0], color=INK, lw=2)
    ax.text(20, -.38, "one instant: 8 p.m. December 24 in New York,\n10 a.m. December 25 in Tokyo",
            ha="center", va="top", fontsize=9.5)
    save(fig, "timezones")


def wireframes():
    fig, ax = canvas(6.5, 3.95, 560, 340)

    def phone(x, title, left="", right=""):
        box(ax, x, 8, 164, 290, r=14, lw=2)
        ax.text(x+82, 39, title, ha="center", va="center", weight="bold", fontsize=9.5)
        ax.text(x+12, 22, left, va="center", fontsize=8.5, color=BLUE)
        ax.text(x+152, 22, right, va="center", ha="right", fontsize=8.5, color=BLUE)
    phone(8, "Lendling", "About", "+")
    rows = [("Cordless drill", "Jordan", "▲ Overdue by 4 days", True),
            ("Camping stove", "Priya", "◷ Due tomorrow", False),
            ("Rain jacket", "Alex", "▦ Due in 12 days", False),
            ("Board game", "Morgan", "↗ Out", False)]
    for i, (a, b, c, u) in enumerate(rows):
        y = 50 + i*50
        box(ax, 18, y, 144, 45, fc=LORANGE if u else LGRAY, ec=ORANGE if u else GRAY, r=4, lw=1.6 if u else .8)
        ax.text(26, y+10, a, va="center", fontsize=8.8, weight="bold")
        ax.text(26, y+22.5, b, va="center", fontsize=8)
        ax.text(26, y+35, c, va="center", fontsize=7.4, weight="bold" if u else "normal")
    box(ax, 18, 262, 144, 24, r=8, ec=GRAY); ax.text(28, 274, "Search", va="center", fontsize=8.5, color=GRAY)
    phone(198, "Cordless drill", "‹", "Edit")
    for i, (a, b) in enumerate((("Who has it", "Jordan"), ("Lent", "Dec 1"), ("Due back", "Dec 18"))):
        y = 62 + i*28
        ax.text(210, y, a, va="center", fontsize=8.8); ax.text(350, y, b, va="center", ha="right", fontsize=8.8)
        ax.plot([210, 350], [y+14]*2, color=GRAY, lw=.6)
    ax.text(210, 148, "▲ Overdue by 4 days", va="center", fontsize=7.8, weight="bold")
    box(ax, 208, 176, 144, 30, fc=BLUE, ec=BLUE, r=7)
    ax.text(280, 191, "Mark as returned", ha="center", va="center", color="white", fontsize=8.2, weight="bold")
    box(ax, 208, 216, 144, 30, r=7); ax.text(280, 231, "Delete loan…", ha="center", va="center", fontsize=9)
    phone(388, "New loan", "Cancel", "Save")
    for i, t in enumerate(("Item", "Who has it", "Lent on", "Return date?", "Due back", "Remind me", "Note")):
        y = 50 + i*32
        box(ax, 398, y, 144, 26, fc=LGRAY, ec=GRAY, r=4, lw=.8); ax.text(406, y+13, t, va="center", fontsize=8.6)
        if i in (3, 5):
            box(ax, 512, y+6, 24, 14, fc=BLUE, ec=BLUE, r=6); ax.add_patch(Circle((529, y+13), 5, fc="white"))
    for x, t in ((90, "1. What's out?"), (280, "2. One loan"), (470, "3. Add or edit")):
        ax.text(x, 318, t, ha="center", va="center", fontsize=10)
    save(fig, "lendling_wireframes")


def commission():
    price = 4.99
    data = [("30%: Apple standard rate", .30), ("15%: Apple small business rate", .15),
            ("15%: Play US, first \\$1M a year\n(10% + 5%)", .15),
            ("25%: Play US above that,\nnew install (20% + 5%)", .25)]
    fig, ax = plt.subplots(figsize=(6.5, 2.6))
    for i, (n, r) in enumerate(data):
        keep = round(price*(1-r), 2)
        ax.barh(i, keep, color=BLUE, height=.6)
        ax.barh(i, price-keep, left=keep, color=LORANGE, edgecolor=ORANGE, hatch="////", height=.6)
        ax.text(keep/2, i, f"you: ${keep:.2f}", color="white", ha="center", va="center", weight="bold")
        ax.text(price+.08, i, f"store: ${price-keep:.2f}", va="center")
        print(n.replace("\n", " "), keep)
    ax.set_yticks(range(4), [d[0] for d in data], fontsize=9.5); ax.invert_yaxis()
    ax.set_xlim(0, 6.2); ax.set_xticks([]); ax.spines["bottom"].set_visible(False)
    save(fig, "commission")


def phased():
    pct = [1, 2, 5, 10, 20, 50, 100]
    fig, ax = plt.subplots(figsize=(6.5, 2.5))
    ax.bar(range(1, 8), pct, color=LBLUE, edgecolor=BLUE, lw=1.4)
    for d, p in enumerate(pct, 1): ax.text(d, p+2, f"{p}%", ha="center")
    ax.set_xlabel("Day of the phased release"); ax.set_ylabel("Share of automatic\nupdates allowed")
    ax.set_ylim(0, 112); ax.set_yticks([0, 50, 100], ["0%", "50%", "100%"])
    save(fig, "phased_release")


for f in (anatomy, contrast, adaptive, timezone, wireframes, commission, phased): f()
