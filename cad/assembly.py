"""Puts the head together at any point of the strike.

`theta` is how far a lever is from its stop, in degrees: P.SWING at rest, 0 at the top of the strike.
"""
from dataclasses import dataclass
from functools import lru_cache
from math import radians, tan

from build123d import *

import hardware as H
import params as P
import parts

COLOURS = {
    "base": "#8fb8de", "block": "#f2c14e", "die_bar": "#e07a5f", "lever": "#81b29a", "leg": "#c9c9c9",
    "pin": "#4a4e69", "finger": "#4a4e69", "axle": "#4a4e69", "locator": "#4a4e69", "screw": "#333333", "nut": "#b08968",
    "frame": "#d9d9d9", "coil": "#3d5a80", "plunger": "#a8a8a8", "rod": "#a8a8a8", "clip": "#222222",
    "rubber": "#222222", "acorn": "#bdbdbd", "cap": "#c9c9c9", "paper": "#fff6dd",
}


@dataclass(frozen=True)
class Item:
    """One part in its place: the shape as drawn, and where it goes."""
    name: str          # unique, such as "lever@4"
    kind: str          # what it is, such as "lever"
    shape: object
    loc: Location
    dot: int = 0       # the station it belongs to, 0 for the parts they share

    def placed(self):
        return self.shape.moved(self.loc)


def lever_turn(theta):
    """Carries the lever from its stop to `theta` degrees below it, in the station frame."""
    pivot = Location((P.ARM, 0, P.AXLE_Z))
    return pivot * Location((0, 0, 0), (0, -theta, 0)) * pivot.inverse()


def crown_s(theta):
    """Where the lever's push face is, at the height of the rod."""
    return P.ARM + P.ROD_ARM * tan(radians(theta - P.SWING / 2))


def gap(theta):
    """The magnet's air gap with the acorn nut against the push face (plus the slack at rest)."""
    g = P.GAP_STOP + crown_s(theta) - P.FACE_FULL
    return min(g + (P.SLACK if theta >= P.SWING - 1e-6 else 0), P.SOL_STROKE)


def lever_items(dot, loc):
    """A lever with its finger and axle pressed in. `loc`: where the lever's own frame goes."""
    return [
        Item(f"lever@{dot}", "lever", parts.lever(), loc, dot),
        # finger: rounded end towards the middle
        Item(f"finger@{dot}", "finger", H.pin(), loc * Location((P.PIN_L + P.FINGER_IN, 0, P.FINGER_AXIS), (0, -90, 0)), dot),
        Item(f"axle@{dot}", "axle", H.pin(), loc * Location((P.ARM, P.AXLE_W - P.PIN_L / 2, P.AXLE_Z), (-90, 0, 0)), dot),
    ]


def solenoid_items(dot, loc, air_gap, cap=False):
    """`cap`: with the printed spare in place of the acorn nut and the rubber washer."""
    still, moving = H.solenoid()
    if cap:
        moving = {k: s for k, s in moving.items() if k not in ("rubber", "acorn")}
        moving["cap"] = _cap()
    return [Item(f"{k}@{dot}", k, s, loc, dot) for k, s in still.items()] + \
           [Item(f"{k}@{dot}", k, s, loc * Location((air_gap, 0, 0)), dot) for k, s in moving.items()]


@lru_cache
def _cap():
    return Pos(-P.CROWN, 0, 0) * Rot(0, -90, 0) * parts.rod_cap()


SOLENOID_AT = Location((P.FRONT, P.ROD_W, P.ROD_Z))


def station_items(dot, theta, cap=False):
    """Everything that belongs to one station, in the head frame."""
    st = parts.station(dot)
    out = lever_items(dot, st * lever_turn(theta))
    out.append(Item(f"pin@{dot}", "pin", H.pin(), st * Location((0, 0, P.pin_height(theta))), dot))
    out += solenoid_items(dot, st * SOLENOID_AT, gap(theta), cap)
    for i, (s, w) in enumerate(((P.SOL_HOLE_S[0], -1), (P.SOL_HOLE_S[1], 1))):
        out.append(Item(f"screw{i}@{dot}", "screw", H.screw(6),
                        st * Location((P.FRONT + s, P.ROD_W + w * P.SOL_HOLE_W, P.DECK_TOP)), dot))
    return out


def leg_items(dot):
    st = parts.station(dot)
    x, w = parts.LEG_AT
    return [Item(f"leg@{dot}", "leg", parts.leg(), st, dot),
            Item(f"legscrew@{dot}", "screw", H.screw(16), st * Location((x, w, P.DECK_TOP)), dot),
            Item(f"legnut@{dot}", "nut", H.nut(), st * Location((x, w, P.BASE_BOTTOM - 6.0 - P.NUT_T / 2), (0, 0, -90)), dot)]


def frame_items(cup=2.1):
    here = Location()
    out = [Item("base", "base", parts.base(), here), Item("block", "block", parts.block(), here),
           Item("die_bar", "die_bar", parts.die_bar(cup), here)]
    for sy, t in ((1, "n"), (-1, "s")):
        out += [Item(f"clampscrew_{t}", "screw", H.screw(20), Location((0, sy * P.CLAMP_Y, P.BAR_T - P.HEAD_SINK))),
                Item(f"clampnut_{t}", "nut", H.nut(), Location((0, sy * P.CLAMP_Y, -P.TAB_T - P.NUT_ROOF - P.NUT_T / 2))),
                Item(f"locator_{t}", "locator", H.pin(), Location((0, sy * P.LOCATOR_Y, -7.0)))]
    return out


def paper(length=70, t=0.22):
    return Pos(0, 0, t / 2) * Box(length, P.STRIP_W, t)


def head(theta=None, dots=tuple(P.DOTS), legs=(), cup=2.1, with_paper=False):
    """The whole head. `theta`: one angle for all levers, or a dict of them by dot."""
    th = {d: P.SWING for d in P.DOTS}
    if isinstance(theta, dict):
        th.update(theta)
    elif theta is not None:
        th = {d: theta for d in P.DOTS}
    items = frame_items(cup)
    for d in dots:
        items += station_items(d, th[d])
    for d in legs:
        items += leg_items(d)
    if with_paper:
        items.append(Item("paper", "paper", paper(), Location()))
    return items
