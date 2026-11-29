"""Builds Stormbound's Maelstrom Weapon art from the Blender renders (maelstrom.py).

  blender -b -P maelstrom.py -- <workdir> stills   -> <workdir>/layers/hammer.png, arc1..5.png
  blender -b -P maelstrom.py -- <workdir> loop     -> <workdir>/frames/f_0000..0095.png (arcs only)
  python3 post.py <workdir> [Media dir]            -> Maelstrom1..4.tga, MaelstromLoop.tga

(hammer.png, next to these scripts, is the maintainer's painting; copy it into <workdir> first.)
The colours follow the maintainer's reference: a white-hot core (rendered), a cyan edge, a blue
glow and a deep blue haze (added here). Stage N = the hammer with the first N arcs, still (shown
at exactly N stacks); the loop = the hammer with every arc moving and a flashing halo (shown at 5),
96 frames of
128 px in a 16 x 8 grid (2048 x 1024, rows 7-8 empty: textures must be a power of two).
"""
import math
import os
import sys

from PIL import Image, ImageChops, ImageFilter

FRAME, LOOP_FRAMES, COLS, ROWS = 128, 96, 16, 8
PULSE = 24  # frames per flash of the halo around the hammer at five (1 s; 96 / 24 = 4: loops)
GLOW = [((20, 78, 178), 11, 1.5), ((18, 135, 222), 5, 1.9), ((75, 227, 236), 2, 2.4)]


def tinted(mask, rgb, blur, gain):
    a = mask.filter(ImageFilter.GaussianBlur(blur)).point(lambda v: min(255, int(v * gain)))
    return Image.merge("RGBA", (*[Image.new("L", mask.size, c) for c in rgb], a))


def bolt(arcs, ham_a=None):
    # only the bright core counts: the faint dark edge the holdout leaves along the hammer is dropped
    lum = arcs.convert("L").point(lambda v: 255 if v > 140 else 0)
    m = ImageChops.multiply(lum, arcs.split()[3])
    # motion-blur trails are faint: keep them faint (no veil over the hammer) and let only the solid
    # core glow
    trail = m.point(lambda v: v if v > 110 else int(v * 0.6))
    solid = m.point(lambda v: v if v > 110 else 0)
    arcs = Image.merge("RGBA", (*arcs.split()[:3], trail))
    out = Image.new("RGBA", arcs.size, (0, 0, 0, 0))
    # over the hammer the glow is kept low, so the painting stays sharp under the bolts
    keep = ham_a.point(lambda v: 255 - int(v * 0.75)) if ham_a else None
    for rgb, blur, gain in GLOW:
        g = tinted(solid, rgb, blur, gain)
        if keep:
            g.putalpha(ImageChops.multiply(g.split()[3], keep))
        out.alpha_composite(g)
    out.alpha_composite(arcs)
    return out


def small(img):
    return img.resize((FRAME, FRAME), Image.LANCZOS)


def main():
    work = sys.argv[1]
    media = sys.argv[2] if len(sys.argv) > 2 else os.path.join(os.path.dirname(__file__), "..", "..", "Media")
    ham = Image.open(os.path.join(work, "layers", "hammer.png")).convert("RGBA")
    ham_a = ham.split()[3]
    arcs = [bolt(Image.open(os.path.join(work, "layers", "arc%d.png" % k)).convert("RGBA"), ham_a) for k in range(1, 6)]
    for n in range(1, 5):
        f = ham.copy()
        for a in arcs[:n]:
            f.alpha_composite(a)
        small(f).save(os.path.join(media, "Maelstrom%d.tga" % n))
    # at five: a halo around the hammer that flashes (fast up, slow down), so five reads at a glance
    halo_wide = tinted(ham_a, (40, 140, 255), 8, 1.8)
    halo_tight = tinted(ham_a, (140, 235, 255), 2, 1.4)
    sheet = Image.new("RGBA", (FRAME * COLS, FRAME * ROWS), (0, 0, 0, 0))
    for i in range(LOOP_FRAMES):
        t = (i % PULSE) / PULSE
        k = math.exp(-5 * t)  # a flash: bright at the start of each beat, fading
        f = Image.new("RGBA", ham.size, (0, 0, 0, 0))
        for halo in (halo_wide, halo_tight):
            h = halo.copy()
            h.putalpha(halo.split()[3].point(lambda v: int(v * (0.05 + 0.95 * k))))
            f.alpha_composite(h)
        f.alpha_composite(ham)
        f.alpha_composite(bolt(Image.open(os.path.join(work, "frames", "f_%04d.png" % i)).convert("RGBA"), ham_a))
        sheet.paste(small(f), ((i % COLS) * FRAME, (i // COLS) * FRAME))
    sheet.save(os.path.join(media, "MaelstromLoop.tga"))
    print("wrote Maelstrom1-4.tga and MaelstromLoop.tga to", os.path.abspath(media))


if __name__ == "__main__":
    main()
