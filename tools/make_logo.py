"""Draw the RPySCF hex-sticker logo.

Run from the package root:  python tools/make_logo.py
Writes man/figures/logo.svg and man/figures/logo.png (517 x 598 px).
Design: two crossed orbits in blue and yellow (an echo of the PySCF logo)
around an "R" nucleus, on a dark-blue hexagon with a yellow border.
Needs matplotlib; the text is drawn with "Avenir Next" when available.
"""
import os
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Polygon, Ellipse, Circle
from matplotlib import font_manager as fm

NAVY, YELLOW, ORBIT_BLUE, LIGHT = "#10233A", "#F7C600", "#6FA3DB", "#E3E6EA"
fonts = {f.name for f in fm.fontManager.ttflist}
FONT = next(f for f in ["Avenir Next", "Ubuntu", "Helvetica Neue", "DejaVu Sans"]
            if f in fonts)
plt.rcParams["svg.fonttype"] = "path"
plt.rcParams["svg.hashsalt"] = "rpyscf-logo"


def hexagon(r):
    a = np.deg2rad(np.arange(90, 450, 60))
    return np.c_[r * np.cos(a), r * np.sin(a)]


def point_on_ellipse(c, w, h, angle, t):
    x, y, a = w / 2 * np.cos(t), h / 2 * np.sin(t), np.deg2rad(angle)
    return c[0] + x * np.cos(a) - y * np.sin(a), c[1] + x * np.sin(a) + y * np.cos(a)


def draw():
    fig = plt.figure(figsize=(1.73 * 2.2, 2 * 2.2))
    ax = fig.add_axes([0, 0, 1, 1])
    ax.set_xlim(-0.87, 0.87); ax.set_ylim(-1.0, 1.0)
    ax.set_aspect("equal"); ax.axis("off")
    ax.add_patch(Polygon(hexagon(0.985), closed=True, fc=NAVY, ec=YELLOW,
                         lw=9, joinstyle="round"))
    c, w, h = (0, 0.18), 1.25, 0.48
    for angle, col, t in [(35, ORBIT_BLUE, 2.4), (-35, YELLOW, 5.3)]:
        ax.add_patch(Ellipse(c, w, h, angle=angle, fill=False, ec=col, lw=7, zorder=2))
        ax.add_patch(Circle(point_on_ellipse(c, w, h, angle, t), 0.045,
                            fc=col, ec="none", zorder=5))
    ax.text(0, 0.16, "R", fontsize=58, fontweight="bold", color="white",
            ha="center", va="center", family=FONT, zorder=6)
    ax.text(0, -0.5, "rpyscf", fontsize=36, color=LIGHT,
            ha="center", va="center", family=FONT)
    return fig


if __name__ == "__main__":
    os.makedirs(os.path.join("man", "figures"), exist_ok=True)
    fig = draw()
    fig.savefig(os.path.join("man", "figures", "logo.svg"), transparent=True,
                metadata={"Date": None, "Creator": None})
    fig.savefig(os.path.join("man", "figures", "logo.png"), dpi=136, transparent=True)
