"""Shapes every part reuses: rounded outlines, upright plates, holes for steel pins, nut slots."""
from math import cos, radians, sqrt

from build123d import *

import params as P


def outline(points):
    """Closed outline from (x, y) or (x, y, corner radius) points."""
    face = Polygon(*[(p[0], p[1]) for p in points], align=None)
    for r in sorted({p[2] for p in points if len(p) > 2 and p[2] > 0}, reverse=True):
        want = [p for p in points if len(p) > 2 and p[2] == r]
        vs = [v for v in face.vertices() if any(abs(v.X - p[0]) < 1e-6 and abs(v.Y - p[1]) < 1e-6 for p in want)]
        face = fillet(vs, r)
    return face


def plate(sketch, w0, w1):
    """Stand a 2D outline (x, z) up and give it thickness from y = w0 to y = w1."""
    return extrude(Plane.XZ.offset(-w1) * sketch, w1 - w0, dir=(0, -1, 0))


def turn(sketch, degrees, about=(0, 0)):
    return Pos(*about) * Rot(0, 0, degrees) * Pos(-about[0], -about[1]) * sketch


def box(x0, x1, y0, y1, z0, z1):
    return Pos((x0 + x1) / 2, (y0 + y1) / 2, (z0 + z1) / 2) * Box(x1 - x0, y1 - y0, z1 - z0)


def level_hole(side, x0, x1):
    """Hole for a steel pin lying along x: a square on its corner. It prints level without a sagging
    roof, and the pin touches it along four lines, so a small error in size still grips."""
    return Pos(x0, 0, 0) * extrude(Plane.YZ * Rot(0, 0, 45) * Rectangle(side, side), x1 - x0)


def sunk_screw(hole=P.M3_HOLE, head=6.3, deep=P.HEAD_SINK, layer=P.LAYER_DIE):
    """Cutter for an M3 screw going down, its head sunk `deep` into the face the part prints on. The
    head's seat is at z = 0; it is bridged in two steps, like the roof of a nut slot."""
    low = (Align.CENTER, Align.CENTER, Align.MAX)
    cut = Cylinder(head / 2, deep + 1, align=(Align.CENTER, Align.CENTER, Align.MIN)) + Cylinder(hole / 2, 40, align=low)
    cut += Cylinder(head / 2, layer, align=low) & box(-hole / 2, hole / 2, -9, 9, -layer, 0)
    return cut + box(-hole / 2, hole / 2, -hole / 2, hole / 2, -2 * layer, 0)


def label(text, size, depth):
    """Letters to engrave, middle at the origin, reading along x, `depth` down from z = 0."""
    letters = Text(text, font_size=size, font="Liberation Sans", font_style=FontStyle.BOLD, align=(Align.CENTER, Align.CENTER))
    return extrude(letters, -depth) + extrude(letters, 0.5)


def nut_slot(run, w=P.SLOT_W, h=P.SLOT_H, detent=P.DETENT, hole=P.M3_HOLE, below=0.0,
             roof=0.0, corner=P.NUT_AF, layer=P.LAYER):
    """Cutter for a captive M3 hex nut, pushed in along -y from the face `run` away.

    Frame: the nut's middle on the z axis, the slot's roof at z = 0, the screw coming down from above.
    - The end is a hexagon and the sides run along two of the nut's flats, so the nut can't turn.
    - Two bumps pinch the way in just behind the nut, so it clicks in and stays when turned over.
    - The roof is bridged in two steps, so no strand ends in the screw hole.
    `roof`: plastic above the slot that the screw hole passes through. `below`: depth of the hole under
    the nut for the end of the screw.
    """
    hexa = extrude(RegularPolygon(w / 2, 6, major_radius=False, rotation=30), -h)
    if hexa.bounding_box().size.X > hexa.bounding_box().size.Y:
        hexa = Rot(0, 0, 30) * hexa
    lane = box(-w / 2, w / 2, 0, run, -h, 0)
    cut = hexa + lane
    # bumps on both walls, low down so the nut only has to squeeze past a little plastic. Their peak
    # sits where the nut's flats end, plus a little room
    side = corner / sqrt(3)
    y = side / 2 + 0.15 + detent / sqrt(3)
    for sx in (-1, 1) if detent else ():
        wall = sx * w / 2
        bump = Polygon((wall, y - detent * 0.8), (wall - sx * detent, y), (wall, y + detent * 2.2), align=None)
        cut -= extrude(Pos(0, 0, -h - 1) * bump, 1 + P.DETENT_H, dir=(0, 0, 1))      # one outline winds the other way
    # stepped bridge over the slot, then the screw hole
    st = layer
    cut += (hexa + lane).moved(Location((0, 0, st))) & box(-hole / 2, hole / 2, -9, run + 9, 0, st)
    cut += box(-hole / 2, hole / 2, -hole / 2, hole / 2, st, 2 * st)
    if roof:
        cut += Pos(0, 0, st) * Cylinder(hole / 2, roof + 1, align=(Align.CENTER, Align.CENTER, Align.MIN))
    if below:
        cut += Pos(0, 0, -h) * Cylinder(hole / 2, below, align=(Align.CENTER, Align.CENTER, Align.MAX))
    return cut
