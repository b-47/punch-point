"""The printed parts. Each function returns the part where it sits: levers and legs in the station
frame, everything else in the head frame (see params.py). `for_print` lays a part on the bed."""
from functools import lru_cache
from math import cos, radians, sin

from build123d import *

import params as P
from features import box, label, level_hole, nut_slot, outline, plate, sunk_screw, turn

C, MIN, MAX = Align.CENTER, Align.MIN, Align.MAX


def station(dot):
    """Location that carries the station frame onto a dot."""
    x, y, a = P.DOTS[dot]
    return Location((x, y, 0), (0, 0, a))


# ---------------------------------------------------------------------------------------- lever
AXLE = (P.ARM, P.AXLE_Z)
NARROW = 7.0                                             # inside this the lever is only ARM_W wide


def _at(theta, x, y, r=0):
    """A point of the lever, measured from the axle while the lever is `theta` degrees below its stop,
    in the frame the lever is drawn in (at its stop)."""
    t = radians(-theta)
    return (AXLE[0] + x * cos(t) - y * sin(t), AXLE[1] + x * sin(t) + y * cos(t), r)


def lever_outlines():
    """Outlines (x = s, y = z) with the finger level, at the stop: the wide plate, the narrow end,
    and the prong that reaches down beside the rod."""
    F, A = P.FINGER_AXIS, P.AXLE_Z
    top = F + 1.95                                       # plastic over the finger's closed hole
    rod = P.ROD_Z - A                                    # the rod, measured from the axle
    x1 = P.FRONT - P.ARM                                 # the prong at rest: against the front plate
    x0 = x1 - P.LIP_T
    rest = lambda *p: _at(P.SWING, *p)
    half = lambda *p: _at(P.SWING / 2, *p)               # half way through the swing the push face is upright

    wide = outline([
        (NARROW, top), (P.HEEL, top, 1.5), (P.HEEL, A - 1.5, 4), half(2.4, -14.0, 25), half(2.4, rod + 8.6, 3),
        rest(x1, rod + 9.0, 2), rest(x1, rod + 5.9), rest(x0, rod + 5.9),             # the roof over the nut
        half(0, rod + 5.7, 1.2), half(0, rod - 3.2), half(-1.0, rod - 4.2),           # the push face
        half(-5.4, rod - 4.2, 1.5), half(-7.0, rod - 1.5, 4), half(-7.6, -14.0, 25), half(-8.4, -7.0, 3), (NARROW, A - 3.0, 4),
    ])
    prong = outline([rest(x0, rod + 6.2), rest(x1, rod + 6.2), rest(x1, rod - 3.4), rest(x0 + 1.4, rod - 3.4), rest(x0, rod - 2.0)])
    narrow = outline([(2.2, F), (6.4, F), (6.4, top), (NARROW + 2, top), (NARROW + 2, A - 9), (NARROW - 1, A - 9),
                      (NARROW - 1.4, A - 4.6, 3), (2.2, F - 2.8, 1.2)])
    return wide, narrow, prong


@lru_cache
def lever():
    """Bell crank, drawn at the stop: the finger level, touching the block."""
    wide, narrow, prong = lever_outlines()
    w0, w1 = P.LEVER_W
    body = plate(wide, w0, w1) + plate(narrow, *P.ARM_W)
    # the prong stands on the bed side only, so it prints without support
    body += plate(prong, P.ROD_W + P.ROD_D / 2 + 0.4, w1)
    body -= Pos(0, 0, P.FINGER_AXIS) * level_hole(P.FINGER, -2, P.PIN_L + P.FINGER_IN)
    body -= Pos(P.ARM, 0, P.AXLE_Z) * box(-P.GRIP / 2, P.GRIP / 2, w0 - 1, w1 + 1, -P.GRIP / 2, P.GRIP / 2)
    return body


# ---------------------------------------------------------------------------------------- base
def _outward(dot, sketch):
    x, y, a = P.DOTS[dot]
    return Pos(x, y) * Rot(0, 0, a) * sketch


def _hexagon(s):
    """Six sides, each square to a station, `s` out from that station's pin."""
    big = 200
    face = Rectangle(2 * big, 2 * big)
    for d in P.DOTS:
        face -= _outward(d, Pos(s + big, 0) * Rectangle(2 * big, 4 * big))
    return face


ARM_END = P.FRONT + P.SOL_HOLE_S[1] + 4.2
ARM_HALF = 9.0


@lru_cache
def base():
    """Six arms for the solenoids round one closed ring. The ring's slots guide the levers and carry
    their axles; its two posts take the long screws that hold the block and the die bar."""
    b0, deck, top = P.BASE_BOTTOM, P.DECK_TOP, P.TOWER_TOP
    core = _hexagon(P.SLOT_END + P.RING_T)
    arms, ribs = Sketch(), Sketch()
    for d in P.DOTS:
        x0, r, h = P.SLOT_END, P.ROD_W, ARM_HALF
        arms += _outward(d, outline([(x0, r - h), (ARM_END - 3, r - h, 2), (ARM_END, r - h + 2.5, 2),
                                     (ARM_END, r + h - 2.5, 2), (ARM_END - 3, r + h, 2), (x0, r + h)]))
        x1 = ARM_END - 2                                  # one rib up the middle, between the screw heads
        ribs += _outward(d, Pos((x0 + x1) / 2, r) * Rectangle(x1 - x0, 3.0))
    body = extrude(Pos(0, 0, b0) * (core + arms), P.DECK_T)
    body += extrude(Pos(0, 0, deck - 0.01) * core, top - deck + 0.01)
    body += extrude(Pos(0, 0, deck - 0.01) * ribs, 5.6)
    y0, y1 = P.POST_Y
    for sy in (-1, 1):
        body += box(-P.POST_X, P.POST_X, *sorted((sy * y0, sy * y1)), b0, -P.TAB_T)
    body -= Pos(0, 0, b0 - 1) * Cylinder(9.5, 60, align=(C, C, MIN))
    # one cutter per station
    w0, w1 = P.LEVER_SLOT
    a0, a1 = P.AXLE_W - P.PIN_L / 2 - 0.5, P.AXLE_W + P.PIN_L / 2 + 0.5
    n = P.NOTCH / 2
    one = box(0, P.SLOT_END, w0, w1, b0 - 1, 5)                                       # the lever
    one += box(P.ARM - n, P.ARM + n, a0, a1, P.NOTCH_FLOOR, 5)                         # the axle's seat
    one += box(P.CHANNEL - n, P.CHANNEL + n, a0, a1, b0 - 1, 5)                        # the way up for the axle
    one += box(P.ARM, P.CHANNEL, a0, a1, P.NOTCH_FLOOR + P.SILL, 5)                    # over the sill between them
    for sw in (-1, 1):   # both diagonals, whichever way round the solenoid's two threaded holes are
        one += Pos(P.FRONT + P.SOL_HOLE_S[0], P.ROD_W + sw * P.SOL_HOLE_W, b0 - 1) * \
            Cylinder(P.M3_HOLE / 2, 12, align=(C, C, MIN))
        one += Pos(P.FRONT + P.SOL_HOLE_S[1], P.ROD_W + sw * (P.SOL_HOLE_W + 0.1), b0 - 1) * \
            extrude(SlotOverall(P.M3_HOLE + 1.2, P.M3_HOLE + 0.2), 12)
    for d in P.DOTS:
        body -= station(d) * one
        x, y, a = P.DOTS[d]                               # the dot's number on its arm, read from outside
        mark = station(d) * Pos(P.SLOT_END + P.RING_T + 4.2, P.ROD_W - 5.4, deck)
        body -= mark * Rot(0, 0, 90) * label(str(d), 5.5, 2 * P.LAYER_BASE)
    slot = Pos(0, P.CLAMP_Y, -P.TAB_T - P.NUT_ROOF) * nut_slot(12, roof=P.NUT_ROOF, below=2.4, layer=P.LAYER_BASE)
    body -= slot
    body -= Rot(0, 0, 180) * slot
    return body


# ---------------------------------------------------------------------------------------- block
@lru_cache
def block(bore=P.BORE):
    """Holds the six pins, stops the fingers and carries the die bar: every height that sets a dot."""
    y_in = P.POST_Y[0] - 0.2
    body = box(-14, 14, -y_in, y_in, -P.BLOCK_T + P.RELIEF, 0)
    body = chamfer(body.edges().filter_by(Axis.Z), 4.0)
    body += Pos(0, 0, -P.BLOCK_T) * Cylinder(P.LAND_R, P.RELIEF + 1, align=(C, C, MIN))
    y1 = P.POST_Y[1]
    body += box(-P.POST_X, P.POST_X, -y1, y1, -P.TAB_T, 0)
    for x, y, _ in P.DOTS.values():
        body -= Pos(x, y, 0) * Cylinder(bore / 2, 40)
        body -= Pos(x, y, 0) * Cone(bore / 2, bore / 2 + 0.3, 0.3, align=(C, C, MAX))    # the first layer spreads
    for sy in (-1, 1):
        body -= Pos(0, sy * P.CLAMP_Y, 0) * Cylinder(P.M3_HOLE / 2, 40)
        body -= box(-P.GRIP / 2, P.GRIP / 2, sy * P.LOCATOR_Y - P.GRIP / 2, sy * P.LOCATOR_Y + P.GRIP / 2, -7.0, 1)
    return body


# ---------------------------------------------------------------------------------------- die bar
@lru_cache
def die_bar(cup=2.1, gap=P.DIE_GAP):
    """Lies across the strip, cups down. Its feet stand on the block, so foot height minus die height
    is the paper gap: one part, a whole number of layers."""
    y1 = P.POST_Y[1]
    lift = 0.75                                          # the rest of the underside clears finished dots
    body = box(-P.BAR_X, P.BAR_X, -y1, y1, 0, P.BAR_T)
    body -= box(-P.BAR_X - 1, P.BAR_X + 1, -P.STRIP_Y, P.STRIP_Y, -1, gap + lift)
    body += extrude(Pos(0, 0, gap) * RectangleRounded(6.8, 10.0, 1.0), lift + 0.5)
    for x, y, _ in P.DOTS.values():
        body -= Pos(x, y, gap) * Cylinder(cup / 2, 0.75, align=(C, C, MIN))
        body -= Pos(x, y, gap + 0.74) * Cone(cup / 2, 0.45, 0.45, align=(C, C, MIN))
    for sy in (-1, 1):
        body -= Pos(0, sy * P.CLAMP_Y, P.BAR_T - P.HEAD_SINK) * sunk_screw()
        body -= Pos(0, sy * P.LOCATOR_Y, 0) * Cylinder(P.BORE / 2, 40)
    # its two numbers, on one long side
    face = Plane(origin=(P.BAR_X, 0, (P.BAR_T + gap + lift) / 2), x_dir=(0, 1, 0), z_dir=(1, 0, 0))
    body -= face.location * label(f"cup {cup:.1f}  gap {gap:.2f}", 4.2, 0.4)
    return body


# ---------------------------------------------------------------------------------------- leg
LEG_AT = (P.FRONT + P.SOL_HOLE_S[0], P.ROD_W + P.SOL_HOLE_W)


@lru_cache
def leg():
    """Stands in for a solenoid under an empty station. One M3 x 16 from above into a captive nut."""
    x, w = LEG_AT
    top, foot = P.BASE_BOTTOM, P.BASE_BOTTOM - P.SOL_D
    body = Pos(x, w, 0) * box(-6, 6, -6, 6, foot, top)
    body = chamfer(body.edges().filter_by(Axis.Z), 1.5)
    return body - Pos(x, w, top - 6.0) * Rot(0, 0, -90) * nut_slot(8, roof=6.0, below=5.5)


# ---------------------------------------------------------------------------------------- spares
@lru_cache
def rod_cap():
    """Replaces a lost acorn nut and rubber washer: an M3 nut slides in from the side and the cap
    screws onto the rod until the rod's end stops it. Frame: the acorn nut's crown would be at z = 0,
    the rod comes from below."""
    short = 0.15                                         # its flat crown meets the tilted push face edge first
    end = P.CROWN - P.ROD_BARE                           # the rod's end sits this far down
    body = Pos(0, 0, -P.STACK) * Cylinder(4.2, P.STACK - short, align=(C, C, MIN))
    body = chamfer(body.edges().group_by(Axis.Z)[-1], 2.4)
    body -= Pos(0, 0, -(end + 0.5 + P.SLOT_H)) * Rot(180, 0, 0) * nut_slot(6, detent=0.0, roof=P.STACK)
    return body - Pos(0, 0, -end) * Cylinder(P.M3_HOLE / 2, 1, align=(C, C, MAX))


# ---------------------------------------------------------------------------------------- fit coupon
COUPON = {"bore": (1.55, 1.60, 1.65, 1.70, 1.75), "grip": (1.40, 1.45, 1.50, 1.55, 1.60),
          "notch": (1.60, 1.65, 1.70, 1.75, 1.80), "finger": (1.45, 1.50, 1.55, 1.60, 1.65), "slot": (5.7, 5.8, 5.9)}


@lru_cache
def coupon():
    """One small block with every fit in five sizes, smallest at the end with the cut corner. Rows,
    front to back: finger holes (in the front wall), bores, square holes, axle slots; the nut slots
    are in the back wall. Prints as it stands, like the parts it speaks for. The wide hole at the far
    end is a gauge: a lever lies on it while its axle is pushed through, 5 mm past the lever's face."""
    n, step, h = 5, 6.4, 9.0
    x = lambda k: (k - (n - 1) / 2) * step
    body = box(-19, 25, 0, 27, 0, h)
    body -= Pos(-19, 0, 0) * Rot(0, 0, 45) * Box(5, 5, 40)
    for k, d in enumerate(COUPON["finger"]):
        body -= Pos(x(k), 0, 3.2) * Rot(0, 0, 90) * level_hole(d, -1, 6.5)
    for k, d in enumerate(COUPON["bore"]):
        body -= Pos(x(k), 9.2, 0) * Cylinder(d / 2, 40)
        body -= Pos(x(k), 9.2, 0) * Cone(d / 2 + 0.3, d / 2, 0.3, align=(C, C, MIN))
    for k, d in enumerate(COUPON["grip"]):
        body -= box(x(k) - d / 2, x(k) + d / 2, 12.4 - d / 2, 12.4 + d / 2, 1.0, h + 1)
    for k, d in enumerate(COUPON["notch"]):
        body -= box(x(k) - d / 2, x(k) + d / 2, 15.0, 19.0, 3.0, h + 1)
    for k, w in enumerate(COUPON["slot"]):
        body -= Pos((k - 1) * 11.5, 23.0, h - 2.0) * nut_slot(6, w=w, roof=2.0, below=2.0)
    out = P.AXLE_W + P.PIN_L / 2 - P.LEVER_W[1]                        # how far the axle stands out
    body -= Pos(20.5, 13.0, h - out) * Cylinder(1.0, out + 1, align=(C, C, MIN))
    return body


# ---------------------------------------------------------------------------------------- printing
def for_print(name, part):
    """The part lying on the bed the way it prints."""
    turned = {
        "lever": lambda p: Rot(-90, 0, 0) * p,           # flat on its side
        "block": lambda p: Rot(180, 0, 0) * p,           # paper face on the bed, stop face on top
        "die_bar": lambda p: Rot(180, 0, 0) * p,         # cups and feet up
        "rod_cap": lambda p: Rot(180, 0, 0) * p,         # crown on the bed
    }.get(name, lambda p: p)(part)
    b = turned.bounding_box()
    return Pos(-b.center().X, -b.center().Y, -b.min.Z) * turned
