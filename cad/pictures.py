"""Makes the pictures in docs/img from the model. Run: .venv/bin/python cad/pictures.py [name ...]"""
import os
import sys
from concurrent.futures import ProcessPoolExecutor

import numpy as np
from build123d import Location, Pos, Rot

import assembly as A
import hardware as H
import params as P
import parts
import render
from render import drawn, shot

OUT = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "docs", "img")
BLUE, GOLD, RED, GREEN = (A.COLOURS[k] for k in ("base", "block", "die_bar", "lever"))
STEEL, GREY = A.COLOURS["pin"], A.COLOURS["leg"]


def head(path):
    shot(drawn(A.head(with_paper=True)), path, view=(0.62, -1.1, 0.75), size=(1500, 1000))


def bench(path):
    shot(drawn(A.head(dots=(1, 4), legs=(3, 6), with_paper=True)), path, view=(-0.55, 1.0, 0.62), size=(1400, 950))


def inside(path):
    """Cut through dots 2 and 5: one lever at rest, one at its stop."""
    items = drawn(A.head(theta={2: P.SWING, 5: 0.0}, with_paper=False), hide=("screw", "nut", "locator"))
    lab = [((-40, 0, -42), "solenoid"), ((-13, 0, -31), "lever, at rest"), ((15, 0, -31), "lever, at its stop"),
           ((-10.5, 0, -5), "block"), ((-1, 0, 5.2), "die bar"), ((-24.5, 0, -14.2), "axle"), ((8.5, 0, -14.6), "finger"),
           ((3.2, 0, -8.5), "pin"), ((-36, 0, -27), "base")]
    shot(items, path, view=(0, -1, 0), cut=((0, 1, 0), (0, 0, 0)), size=(1500, 900), focus=(0, 0, -24), scale=40, labels=lab,
         lines=[((-20.4, -1, -15.6), (-15.0, -1, -18.6))])


def exploded(path):
    lift = {"die_bar": 34, "block": 14, "pin": 24, "locator": 24}

    def shift(i):
        if i.name.startswith("clampscrew"):
            return (0, 0, 44)
        if i.name.startswith("clampnut"):
            return (0, 14 * np.sign(matrix_y(i)), 0)
        if i.kind in lift:
            return (0, 0, lift[i.kind])
        if i.kind in ("lever", "finger", "axle"):
            return (0, 0, -52)
        if i.kind in ("frame", "coil", "plunger", "rod", "clip", "rubber", "acorn"):
            a = np.radians(P.DOTS[i.dot][2])
            return (26 * np.cos(a), 26 * np.sin(a), -44)
        if i.kind == "screw":
            return (0, 0, 9)
        return (0, 0, 0)

    items = drawn(A.head(dots=(1, 4, 2, 5)), shift=shift)
    shot(items, path, view=(0.45, -1.1, 0.42), size=(1300, 1300),
         labels=[((-10, -26, 62), "two M3 x 20"), ((12, 33, 40), "die bar"), ((8, 14, 24), "six pins, two locators"), ((14, 0, 9), "block"),
                 ((0, -46, -9), "nut"), ((46, 0, -30), "base"), ((20, 0, -85), "lever, finger, axle"), ((80, 0, -90), "solenoid"),
                 ((-50, -4, -17), "M3 x 6")])


def matrix_y(i):
    return i.loc.position.Y


def coupon(path):
    c = parts.coupon()
    lab = [((-20, -4, 9), "smallest at the cut corner"), ((14.8, 0, 3.2), "finger"), ((15.0, 9.2, 9), "bore"), ((15.0, 12.4, 9), "grip"),
           ((15.0, 17, 9), "notch"), ((13, 23, 9), "nut slot"), ((22, 13, 9), "axle gauge")]
    shot([(c, BLUE)], path, view=(0.2, -1, 1.15), size=(1300, 850), labels=lab, zoom=0.86)


def nuts(path):
    """The post cut open: a nut on its way in, and one in place."""
    y, z = P.CLAMP_Y, -P.TAB_T - P.NUT_ROOF - P.NUT_T / 2 - 0.2
    nut = H.nut(corner=6.2)
    items = [(render.mesh_of(parts.base()), BLUE)] + [(render.mesh_of(nut, Location((0, q, z))), A.COLOURS["nut"]) for q in (y, y + 14)]
    shot(items, path, view=(0.25, 1, 1.3), cut=((0, 0, -1), (0, 0, -P.TAB_T - P.NUT_ROOF - P.SLOT_H + 1.0)), size=(1200, 850),
         focus=(0, 32, z - 3), scale=16, labels=[((2.5, y + 15, z + 2), "push it in"), ((2.5, y + 1, z + 2), "clicked in")], font=24)


def lever(path):
    move = {"finger": (-22, 0, 0), "axle": (0, 20, 0), "lever": (0, 0, 0)}
    items = drawn(A.lever_items(0, Location()), shift=lambda i: move[i.kind])
    items += [(m.translate((52, 0, 0)), c, o) for m, c, o in drawn(A.lever_items(0, Location()))]
    s, z = P.ARM, P.AXLE_Z
    shot(items, path, view=(-0.55, 1.0, 0.45), size=(1300, 850), zoom=0.92,
         lines=[((-8, 0, P.FINGER_AXIS), (2, 0, P.FINGER_AXIS)), ((s, 12, z), (s, 2, z))],
         labels=[((-6, 0, P.FINGER_AXIS + 6), "finger, flat end first"), ((s + 6, 28, z - 3), "axle"),
                 ((s + 44, 7, z - 6), "5 mm out on each side")])


def lever_in(path):
    """The base cut open at station 5: where a lever goes on its way in."""
    st = parts.station(5)
    s = P.CHANNEL - P.ARM
    items = drawn([A.Item("base", "base", parts.base(), Location())])
    for (ds, dz), op in (((s, -36), 1.0), ((0, 0), 1.0)):
        items += [(m, c, op) for m, c, o in drawn(A.lever_items(5, Pos(ds, 0, dz) * st * A.lever_turn(P.SWING)))]
    x, q, z = P.DOTS[5][0] + P.ARM, -10.0, P.AXLE_Z
    up = z + P.SILL + 0.6
    shot(items, path, view=(0.18, -1, 0.1), cut=((0, 1, 0), (0, -7.2, 0)), size=(1100, 1000), focus=(x + 6, 0, -46), scale=42,
         lines=[((x + s, q, z - 34), (x + s, q, up)), ((x + s, q, up), (x, q, up)), ((x, q, up), (x, q, z + 1))],
         labels=[((x + s + 8, q, z - 20), "1  up the slot"), ((x + s + 1, q, up + 4), "2  over the low wall"), ((x - 19, q, z - 2), "3  into the seat")])


def solenoid_in(path):
    """A solenoid on its way up, plunger pushed half way in, and one in place."""
    st = parts.station(5)
    air = 3.0
    crown = P.FRONT - (P.CROWN - air)
    theta = P.SWING / 2 + np.degrees(np.arctan((crown - 0.25 - P.ARM) / P.ROD_ARM))
    items = drawn(A.frame_items() + A.lever_items(5, st * A.lever_turn(theta)) + A.station_items(2, P.SWING), hide=("locator",))
    items += drawn(A.solenoid_items(5, Pos(0, 0, -30) * st * A.SOLENOID_AT, air))
    x = P.DOTS[5][0] + P.FRONT
    shot(items, path, view=(0, -1, 0), cut=((0, 1, 0), (0, P.ROD_W, 0)), size=(1500, 950), focus=(11, 0, -40), scale=52,
         lines=[((x - 5, -3, P.ROD_Z - 26), (x - 5, -3, P.ROD_Z - 7))],
         labels=[((x + 22, 0, P.ROD_Z - 12), "push the plunger half way in"), ((x + 1, 0, P.ROD_Z + 2), "this lip goes behind the rubber washer"),
                 ((x - 12, 0, P.ROD_Z - 38), "rubber washer")])


def printed(path):
    """Every printed part of the full head, as it lies on the bed."""
    row, x = [], 0
    for name, colour in (("base", BLUE), ("block", GOLD), ("die_bar", RED), ("lever", GREEN), ("leg", GREY), ("coupon", BLUE)):
        p = parts.for_print(name, getattr(parts, name)())
        b = p.bounding_box().size
        row.append((Pos(x + b.X / 2, 0, 0) * p, colour, (x + b.X / 2 - 8, -b.Y / 2 - 4, 0), name.replace("_", " ")))
        x += b.X + 12
    shot([(p, c) for p, c, *_ in row], path, view=(0, -1, 1.1), size=(1700, 620), labels=[(q, n) for *_, q, n in row], zoom=0.97)


# --------------------------------------------------------------------------------- strike animation
def _sheet(tip, best, x_half=30.0, t=0.22):
    """The paper as the pins push it: it lifts to the die, then a dome forms over each struck pin."""
    import pyvista as pv
    xs = np.unique(np.concatenate([np.linspace(-x_half, x_half, 121), np.linspace(-4, 4, 161)]))
    ys = np.linspace(0, 8, 81)
    X, Y = np.meshgrid(xs, ys, indexing="ij")
    lift = np.clip(max(tip, 0), 0, P.DIE_GAP - t)
    Z = lift * np.exp(-(np.maximum(np.abs(X) - 3.4, 0) / 8.0) ** 2)
    dome = max(min(best, P.TIP_UP) - (P.DIE_GAP - t), 0)                     # it keeps its deepest shape
    for x, y, _ in P.DOTS.values():
        r = np.hypot(X - x, Y - y)
        Z = Z + dome * np.clip((1.05 - r) / 0.3, 0, 1) ** 0.8
    top = pv.StructuredGrid(X, Y, Z + t).extract_surface()
    low = pv.StructuredGrid(X, Y, Z).extract_surface()
    front = pv.StructuredGrid(np.stack([X[:, 0]] * 2, 1), np.zeros((len(xs), 2)), np.stack([Z[:, 0], Z[:, 0] + t], 1)).extract_surface()
    return top.merge(low).merge(front).extract_surface().triangulate()


def _frame(args):
    theta, best = args
    items = drawn(A.head(theta=theta), hide=("screw", "nut", "locator"))
    items = [(render.clip(m, (0, 1, 0), (0, 0, 0)), c, o) for m, c, o in items]
    items = [i for i in items if i[0].n_points]
    tip = P.TIP_UP + P.pin_height(theta) + P.BLOCK_T
    items.append((_sheet(tip, best), "#f3dfa2", 1.0))
    left = shot(items, view=(0, -1, 0), size=(760, 480), focus=(0, 0, -26), scale=37.5)
    right = shot(items, view=(0, -1, 0), size=(440, 480), focus=(0, 0, -0.2), scale=4.6)
    gap = np.full((480, 8, 3), 255, np.uint8)
    return np.hstack([left[..., :3], gap, right[..., :3]])


def strike(path):
    from PIL import Image
    S = P.SWING
    up = [S * (1 - (k / 9) ** 2) for k in range(10)]
    down = [S * (k / 6) ** 1.5 for k in range(1, 7)]
    tips = lambda th: P.TIP_UP + P.pin_height(th) + P.BLOCK_T
    jobs = [(S, -1)] + [(th, tips(th)) for th in up] + [(th, P.TIP_UP) for th in down]
    with ProcessPoolExecutor(6) as ex:
        frames = [Image.fromarray(f) for f in ex.map(_frame, jobs)]
    ms = [900] + [70] * 9 + [900] + [70] * 5 + [900]
    pal = frames[10].quantize(96, method=Image.Quantize.MEDIANCUT)
    frames = [f.quantize(palette=pal, dither=Image.Dither.NONE) for f in frames]
    frames[0].save(path, save_all=True, append_images=frames[1:], duration=ms, loop=0, optimize=True)


STILLS = dict(head=head, bench=bench, inside=inside, exploded=exploded, coupon=coupon, nuts=nuts, lever=lever, lever_in=lever_in,
              solenoid_in=solenoid_in, printed=printed)


def _make(name):
    STILLS[name](os.path.join(OUT, name + ".png"))
    return name


if __name__ == "__main__":
    os.makedirs(OUT, exist_ok=True)
    want = sys.argv[1:] or [*STILLS, "strike"]
    with ProcessPoolExecutor(5) as ex:
        for n in ex.map(_make, [w for w in want if w != "strike"]):
            print(n)
    if "strike" in want:
        strike(os.path.join(OUT, "strike.gif"))
        print("strike")
