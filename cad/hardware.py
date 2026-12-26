"""The bought parts, drawn to their measured sizes, for the assembly, the checks and the pictures."""
from functools import lru_cache

from build123d import *

import params as P


@lru_cache
def pin(length=P.PIN_L):
    """Steel pin standing on its flat end at z = 0, rounded end up."""
    r, d = P.PIN_D / 2, P.PIN_DOME
    big = (r * r + d * d) / (2 * d)
    body = Pos(0, 0, 0) * Cylinder(r, length, align=(Align.CENTER, Align.CENTER, Align.MIN))
    return body & (Pos(0, 0, length - big) * (Sphere(big) + Pos(0, 0, -length) * Cylinder(big, 2 * length)))


@lru_cache
def nut(af=P.NUT_AF, t=P.NUT_T, corner=None, hole=2.6):
    """Hex nut, middle at the origin, flats facing +-x. `corner` rounds it to a real nut's corners."""
    n = extrude(RegularPolygon(af / 2, 6, major_radius=False, rotation=0), t / 2, both=True)
    n = Rot(0, 0, 30) * n if _flats_face_y(n) else n
    if corner:
        n = n & Cylinder(corner / 2, t + 1)
    return n - Cylinder(hole / 2, t + 1) if hole else n


def _flats_face_y(n):
    b = n.bounding_box().size
    return b.X > b.Y      # corners along x means the flats face y: turn it


@lru_cache
def screw(length):
    """M3 socket head: the head's underside at z = 0, the shank going down."""
    s = Pos(0, 0, -length) * Cylinder(1.49, length, align=(Align.CENTER, Align.CENTER, Align.MIN))
    head = Cylinder(P.M3_HEAD_D / 2, P.M3_HEAD_H, align=(Align.CENTER, Align.CENTER, Align.MIN))
    hexhole = extrude(RegularPolygon(1.25, 6, major_radius=False), 2.0)
    return s + (head - Pos(0, 0, P.M3_HEAD_H - 1.5) * hexhole)


def _x(shape):
    """Turn a shape built along +z to run along +x."""
    return Rot(0, 90, 0) * shape


def _cyl_x(r, x0, x1):
    return Pos(x0, 0, 0) * _x(Cylinder(r, x1 - x0, align=(Align.CENTER, Align.CENTER, Align.MIN)))


@lru_cache
def solenoid():
    """JF-0826B in its own frame: axis along x, front plate at x = 0, body towards +x, mounting face
    up, plunger seated. Returns (what stays still, what moves with the plunger), each a dict of
    solids. With an air gap g the moving ones sit g further out (+x)."""
    L, W, D, t = P.SOL_L, P.SOL_W, P.SOL_D, P.SOL_WALL
    top = P.SOL_AXIS
    box = Pos(L / 2, 0, top - D / 2) * Box(L, W, D)
    inside = Pos(L / 2, 0, top - D / 2) * Box(L - 2 * t, W + 2, D - 2 * t)
    frame = box - inside - _cyl_x(P.ROD_D / 2 + 0.25, -1, 3) - _cyl_x(3.9, L - 3, L + 1)
    for s, w in ((P.SOL_HOLE_S[0], -1), (P.SOL_HOLE_S[1], 1)):
        frame -= Pos(s, w * P.SOL_HOLE_W, top) * Cylinder(1.25, 5)
    coil = _cyl_x(9.8, t + 0.4, L - t - 0.4) - _cyl_x(3.9, 0, L + 1)

    tail = L + P.TAIL_OUT - P.SOL_STROKE
    plunger = _cyl_x(3.75, 11.0, tail) - Pos(tail, 0, 0) * Box(14, 2.4, 20) - Pos(tail - 4.5, 0, 0) * Rot(90, 0, 0) * Cylinder(1.25, 20)
    rod = _cyl_x(P.ROD_D / 2, -P.ROD_BARE, 12.0)
    clip = _cyl_x(P.TAIL_R, tail - 10.0, tail - 9.0)
    back = -P.SOL_STROKE                         # the rubber washer's back face, towards the plate
    rubber = _cyl_x(P.RUBBER_D / 2, back - P.RUBBER_T, back) - _cyl_x(P.ROD_D / 2, back - 3, back + 1)
    x1 = back - P.RUBBER_T
    x0 = x1 - P.ACORN_HEX
    hexa = Pos(x0, 0, 0) * _x(extrude(RegularPolygon(P.ACORN_AF / 2, 6, major_radius=False), P.ACORN_HEX))
    r = P.ACORN_AF / 2
    straight = max(P.STACK - P.RUBBER_T - P.ACORN_HEX - r, 0)
    dome = _cyl_x(r, x0 - straight, x0) + (Pos(x0 - straight, 0, 0) * Sphere(r) & Pos(x0 - straight - r, 0, 0) * Box(2 * r, 3 * r, 3 * r))
    acorn = hexa + dome - _cyl_x(P.ROD_D / 2, x1 - 4.6, x1 + 1)
    return dict(frame=frame, coil=coil), dict(plunger=plunger, rod=rod, clip=clip, rubber=rubber, acorn=acorn)
