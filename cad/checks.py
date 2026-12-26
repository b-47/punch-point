"""Can it move, can it be put together, do the nuts stay put? Every check returns a list of problems
(empty is good) and prints what it measured.

    collisions   nothing overlaps at any point of the strike, whatever the neighbours are doing
    clearances   smallest air gaps between parts that move past each other
    assembly     every part has a clear way in, in the order of docs/build.md; the driver reaches
    nuts         a nut can't turn in its slot, clicks past the bumps and can't fall back out
    screws       each screw reaches through its nut or into the solenoid, and no further than it may
    heights      dot height for each die bar and paper, and the room a finished dot has to slide out
"""
import numpy as np
from build123d import Cylinder, Location, Pos, Align

import assembly as A
import hardware as H
import params as P
import parts
from features import nut_slot
from meshes import matrix, solid

TOL = 0.05                                        # mm3: numerical noise
THREADS = {frozenset(p) for p in (("screw", "nut"), ("screw", "frame"))}
SOLENOID = {"plunger", "rod", "clip", "rubber", "acorn", "cap"}      # drawn as separate solids, one part in real life


def _solid(item):
    return solid(item.shape, item.loc)


def _touch(a, b):
    p, q = a.bounding_box(), b.bounding_box()
    return all(p[i] <= q[i + 3] and q[i] <= p[i + 3] for i in range(3))


def _overlap(a, b):
    return (a ^ b).volume() if _touch(a, b) else 0.0


def overlaps(items):
    """Pairs that share space and shouldn't."""
    ms = [(i, _solid(i)) for i in items]
    bad = []
    for n, (i, m) in enumerate(ms):
        for j, k in ms[n + 1:]:
            if frozenset((i.kind, j.kind)) in THREADS or (i.dot == j.dot and {i.kind, j.kind} <= SOLENOID):
                continue
            v = _overlap(m, k)
            if v > TOL:
                bad.append(f"{i.name} and {j.name} overlap by {v:.2f} mm3 at {np.round((m ^ k).bounding_box(), 1).tolist()}")
    return bad


def collisions():
    S = P.SWING
    poses = {f"all at {t:.1f} deg": {d: t for d in P.DOTS} for t in (S, 0.75 * S, 0.5 * S, 0.25 * S, 0.0)}
    poses["odd dots up"] = {d: 0.0 if d % 2 else S for d in P.DOTS}
    poses["even dots up"] = {d: S if d % 2 else 0.0 for d in P.DOTS}
    poses["dots 2 and 5 up"] = {d: 0.0 if d in (2, 5) else S for d in P.DOTS}
    poses["dots 2 and 5 down"] = {d: S if d in (2, 5) else 0.0 for d in P.DOTS}
    bad = []
    for name, th in poses.items():
        bad += [f"{name}: {b}" for b in overlaps(A.head(theta=th))]
    bad += [f"two-solenoid build: {b}" for b in overlaps(A.head(dots=(1, 4), legs=(3, 6)))]
    for t in (S, S / 2, 0.0):
        bad += [f"spare rod cap at {t:.1f} deg: {b}" for b in overlaps(A.station_items(5, t, cap=True))]
    print(f"collisions: {len(poses) + 4} positions, {len(bad)} problems")
    return bad


def clearances():
    """Smallest gaps, over the swing and with neighbours at either end of theirs."""
    want = {("finger", "finger"): 0.6, ("lever", "lever"): 0.6, ("lever", "finger"): 0.5, ("lever", "base"): 0.25,
            ("lever", "block"): 0.3, ("lever", "pin"): 0.4, ("lever", "frame"): 0.4, ("clip", "frame"): 0.4, ("lever", "screw"): 1.0,
            ("lever", "coil"): 0.5, ("lever", "leg"): 1.0, ("frame", "frame"): 2.0}
    best = {}
    S = P.SWING
    for th in ({d: S for d in P.DOTS}, {d: 0.0 for d in P.DOTS}, {d: S / 2 for d in P.DOTS},
               {d: 0.0 if d % 2 else S for d in P.DOTS}, {d: S if d % 2 else 0.0 for d in P.DOTS}):
        items = [(i, _solid(i)) for i in A.head(theta=th)]
        for n, (i, m) in enumerate(items):
            for j, k in items[n + 1:]:
                key = (i.kind, j.kind) if (i.kind, j.kind) in want else (j.kind, i.kind)
                if key not in want:
                    continue
                if i.dot == j.dot and key[0] == "lever" and key[1] in ("finger", "frame"):
                    continue                          # pressed in; the lip rests on its own solenoid
                g = m.min_gap(k, 5.0)
                if g < best.get(key, (9,))[0]:
                    best[key] = (g, i.name, j.name)
    bad = []
    for key, need in want.items():
        g, *who = best.get(key, (5.0,))
        print(f"  {key[0] + ' to ' + key[1]:18} {'over 5' if g >= 5 else f'{g:.2f}'}  {' and '.join(who) if who else ''}")
        if g < need:
            bad.append(f"{who[0]} passes {who[1]} only {g:.2f} mm away, want {need}")
    return bad


# ------------------------------------------------------------------------------------- assembly
def _path(points, step=0.5):
    pts = [np.array(p, float) for p in points]
    for a, b in zip(pts[:-1], pts[1:]):
        n = max(1, int(np.ceil(np.linalg.norm(b - a) / step)))
        for k in range(n):
            yield a + (b - a) * k / n
    yield pts[-1]


def _sweep(what, movers, still, points, allow=()):
    """Move `movers` (name, solid) along offsets past `still` items. `allow`: kinds they may touch."""
    world = [(i, _solid(i)) for i in still if i.kind not in allow]
    worst = {}
    for off in _path(points):
        for name, m in movers:
            t = m.translate(off.tolist())
            for i, k in world:
                v = _overlap(t, k)
                if v > TOL and v > worst.get((name, i.name), (0,))[0]:
                    worst[(name, i.name)] = (v, np.round(off, 1).tolist())
    return [f"{what}: {a} hits {b} ({v:.1f} mm3 at offset {o})" for (a, b), (v, o) in worst.items()]


def _outward(dot, s, z):
    """A station-frame offset (s outward, z up) as a head-frame vector."""
    a = np.radians(P.DOTS[dot][2])
    return [s * np.cos(a), s * np.sin(a), z]


def _solids(items):
    return [(i.name, _solid(i)) for i in items]


def assembly_order():
    bad = []
    base = A.Item("base", "base", parts.base(), Location())
    all_items = {i.name: i for i in A.head(theta=P.SWING)}
    pick = lambda *kinds, dots=P.DOTS: [i for i in all_items.values() if i.kind in kinds and (i.dot in dots or i.dot == 0)]

    # 1. clamp nuts, from outside
    for name, sy in (("clampnut_n", 1), ("clampnut_s", -1)):
        nut = all_items[name]
        m = _solid(nut)
        track = [_overlap(m.translate([0, sy * y, 0]), _solid(base)) for y in np.arange(12, -0.01, -0.1)]
        if track[-1] > TOL or max(track) > 1:                # it only touches the bumps, and sits free
            bad.append(f"{name}: {max(track):.2f} mm3 in the way going in, {track[-1]:.2f} once seated")

    # 2. levers, from below: up the channel, over the sill, down into the seat
    up = P.SILL + 0.4
    out = P.CHANNEL - P.ARM
    in_place = []
    for d in P.DOTS:
        st = parts.station(d)
        lever = A.lever_items(d, st * A.lever_turn(P.SWING / 2))
        bad += _sweep(f"lever {d} going in", _solids(lever), [base] + in_place,
                      [_outward(d, out, -55), _outward(d, out, up), _outward(d, 0, up), [0, 0, 0]])
        in_place += lever

    # 3. block, pins and die bar, from above
    down = [[0, 0, 40], [0, 0, 0]]
    levers = pick("lever", "finger", "axle")
    block, bar, pins = all_items["block"], all_items["die_bar"], pick("pin", "locator")
    bad += _sweep("block going on", _solids([block]), [base] + levers, down)
    bad += _sweep("pin going in", _solids(pins), [base, block] + levers, down)
    bad += _sweep("die bar going on", _solids([bar]), [base, block] + pins, down)

    # 4. solenoids, up from below with the plunger pushed in, so the lip drops behind the washer. All
    # the rest is in place, so any one solenoid can also be swapped later
    air = 3.0
    crown = P.FRONT - (P.CROWN - air)
    theta = P.SWING / 2 + np.degrees(np.arctan((crown - 0.25 - P.ARM) / P.ROD_ARM))
    fixed = [i for i in all_items.values() if i.dot == 0]
    for d in P.DOTS:
        st = parts.station(d)
        lever = A.lever_items(d, st * A.lever_turn(theta))
        others = [i for i in all_items.values() if i.dot not in (0, d)]
        bad += _sweep(f"solenoid {d} going in", _solids(A.solenoid_items(d, st * A.SOLENOID_AT, air)), fixed + lever + others,
                      [[0, 0, -30], [0, 0, 0]])

    # the levers can't climb out once the block is on
    for d in P.DOTS:
        st = parts.station(d)
        lev = _solid(A.lever_items(d, st * A.lever_turn(P.SWING))[0])
        free = 0.0
        for dz in np.arange(0.1, 6, 0.1):
            if _overlap(lev.translate([0, 0, dz]), _solid(all_items["block"])) > TOL:
                break
            free = dz
        if free > P.SILL - 0.5:
            bad.append(f"lever {d} can lift {free:.1f} mm under the block, enough to climb over the {P.SILL} mm sill")
    print(f"  levers can lift at most {free:.1f} mm under the block; the sill is {P.SILL} mm")

    # 5. a 2.5 mm hex driver, straight up from every screw head
    everything = list(all_items.values())
    tool = Cylinder(3.0, 60, align=(Align.CENTER, Align.CENTER, Align.MIN))
    for i in everything:
        if i.kind != "screw":
            continue
        m = solid(tool, i.loc * Location((0, 0, P.M3_HEAD_H + 0.2)))
        hit = [j.name for j in everything if j is not i and _overlap(m, _solid(j)) > TOL]
        if hit:
            bad.append(f"driver for {i.name} is blocked by {', '.join(hit)}")
    print(f"assembly: {len(bad)} problems")
    return bad


# ---------------------------------------------------------------------------------------- nuts
def _squeeze(nut, body, ys):
    """How far one wall has to give, in mm, for the nut to slide along `ys`: the nut is moved off the
    wall bit by bit until it passes. Only the x > 0 wall is in `body`."""
    for d in np.arange(0, 0.8, 0.02):
        if max(_overlap(nut.translate([-d, float(y), 0]), body) for y in ys) < 0.004:
            return d
    return 0.8


def nuts():
    """Turn and pull real nuts, ours and the smallest the standard allows, in the slot as drawn and
    printed 0.1 mm to either side of that."""
    from build123d import Box
    bad = []
    half = solid(Pos(50, 0, 0) * Box(100, 100, 100))
    print("  slot width   nut                 can turn   click, each side")
    for w in (P.SLOT_W - 0.1, P.SLOT_W, P.SLOT_W + 0.1):
        body = solid(Pos(0, 2.5, -1.5) * Box(16, 17, 9) - nut_slot(12, w=w, roof=6))
        wall = body ^ half
        for label, nut in (("ours", H.nut(corner=6.2)),
                           ("smallest allowed", H.nut(af=P.NUT_AF_MIN, t=P.NUT_T_MIN, corner=P.NUT_CORNER_MIN))):
            t = P.NUT_T if label == "ours" else P.NUT_T_MIN
            home = Location((0, 0, -P.SLOT_H + t / 2 + 0.02))                        # lying on the slot's floor
            free = 60
            for a in range(1, 60):
                m = solid(nut, home * Location((0, 0, 0), (0, 0, a)))
                # the nut may shift a little to find room: try it
                if min(_overlap(m.translate([dx, dy, 0]), body) for dx in (-0.1, 0, 0.1) for dy in (0, 0.15, 0.3)) > 0.02:
                    free = a - 1
                    break
            click = _squeeze(solid(nut, home), wall, np.arange(0, 6, 0.1))
            print(f"  {w:5.1f}        {label:17}  {free:3d} deg    {click:.2f} mm")
            if free >= 30:
                bad.append(f"slot {w:.1f}: the {label} nut turns freely")
            if not 0.08 <= click <= 0.4:
                bad.append(f"slot {w:.1f}: the {label} nut needs {click:.2f} mm of give on each side; want 0.08 to 0.40")
    return bad


def screws():
    bad = []
    into = 6 - P.DECK_T
    print(f"  solenoid screws, M3 x 6: {into:.1f} mm of thread in the {P.SOL_WALL:.0f} mm wall")
    if not 1.5 <= into <= P.SOL_WALL + 0.2:
        bad.append("solenoid screws don't fit the wall")
    nut_far = P.TAB_T + P.NUT_ROOF + P.NUT_T + P.BAR_T - P.HEAD_SINK
    print(f"  clamp screws, M3 x 20: {20 - nut_far:.1f} mm past the nut")
    if not 0.5 <= 20 - nut_far <= 3.4:
        bad.append("clamp screws are the wrong length")
    leg = P.DECK_T + 6.0 + P.NUT_T
    print(f"  leg screws, M3 x 16: {16 - leg:.1f} mm past the nut")
    if not 0.5 <= 16 - leg <= 5.5:
        bad.append("leg screws are the wrong length")
    return bad


PAPERS = {"20 lb copy paper": 0.10, "65 lb cardstock": 0.22, "80 lb braille paper": 0.27, "100 lb cardstock": 0.32}      # mm
BARS = (0.90, 1.05, 1.20)


def dot_height(gap, t):
    """How tall a dot stands over the paper: how far the tip goes past the die's face, plus most of
    the paper's thickness (it thins a little as it stretches). An estimate until tests give the number."""
    return P.TIP_UP - gap + 0.8 * t


def heights():
    bad = []
    print(f"  pin tip: {P.TIP_REST:.2f} mm at rest, {P.TIP_UP:+.2f} mm at its stop, measured from the paper face")
    if P.TIP_REST > -0.3:
        bad.append("the pins stand too close to the paper at rest")
    print("  dot height (and room left to slide out), mm")
    print("  paper                  " + "".join(f"gap {g:.2f}     " for g in BARS))
    for name, t in PAPERS.items():
        row = [(dot_height(g, t), g - t - dot_height(g, t)) for g in BARS]
        print(f"  {name:22} " + "".join(f"{h:.2f} ({r:+.2f}) " for h, r in row))
        h, r = row[BARS.index(P.DIE_GAP)]
        if not 0.4 <= h <= 0.65 or r < 0.1:
            bad.append(f"{name} on the {P.DIE_GAP} mm bar: dot {h:.2f} mm, {r:.2f} mm of room")
    return bad


ALL = dict(collisions=collisions, clearances=clearances, assembly=assembly_order, nuts=nuts, screws=screws, heights=heights)

if __name__ == "__main__":
    import sys
    fails = []
    for name in sys.argv[1:] or ALL:
        print(name)
        fails += [f"{name}: {b}" for b in ALL[name]()]
    print("\n".join(["", *fails]) if fails else "\nall good")
    sys.exit(bool(fails))
