"""Website icons (pkgdown/favicon) for the pkgdown site. Run from the package root:
    python tools/make_favicons.py   (needs Pillow and NumPy)
Icons from man/figures/logo.png without cropping: the hexagon logo
is taller than wide, so it is centred on a square transparent canvas (with a
small margin) before scaling. The Apple touch icon gets a white background,
since iOS shows transparent pixels as black."""
from PIL import Image
import numpy as np

SRC = "man/figures/logo.png"
OUT = "pkgdown/favicon/"

logo = Image.open(SRC).convert("RGBA")
a = np.array(logo)
ys, xs = np.where(a[..., 3] > 0)
logo = logo.crop((xs.min(), ys.min(), xs.max() + 1, ys.max() + 1))   # tight box
w, h = logo.size
side = int(round(max(w, h) * 1.04))                                   # 2 % margin
square = Image.new("RGBA", (side, side), (0, 0, 0, 0))
square.paste(logo, ((side - w) // 2, (side - h) // 2), logo)


def scaled(n, background=None):
    im = square.resize((n, n), Image.LANCZOS)
    if background is not None:
        bg = Image.new("RGBA", (n, n), background)
        bg.alpha_composite(im)
        im = bg.convert("RGB")
    return im


scaled(96).save(OUT + "favicon-96x96.png")
scaled(192).save(OUT + "web-app-manifest-192x192.png")
scaled(512).save(OUT + "web-app-manifest-512x512.png")
scaled(180, (255, 255, 255, 255)).save(OUT + "apple-touch-icon.png")
scaled(48).save(OUT + "favicon.ico", sizes=[(16, 16), (32, 32), (48, 48)])

# report: the opaque area must not touch the top or bottom edge
for f in ["favicon-96x96.png", "web-app-manifest-192x192.png", "web-app-manifest-512x512.png"]:
    b = np.array(Image.open(OUT + f).convert("RGBA"))[..., 3] > 10
    rows = np.where(b.any(1))[0]
    print(f, Image.open(OUT + f).size, "opaque rows", rows[0], "-", rows[-1])
print("logo", (w, h), "square", side)
