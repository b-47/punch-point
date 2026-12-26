"""Strike simulation: coil, plunger, lever, pin and paper in one time-stepping loop.

What it is for: choosing the lever arms and the plunger's travel, and comparing the head with the
one-solenoid test rig, which made good dots. The absolute numbers rest on a stand-in force curve
(NSF SDO-0826L, the same frame size and power class) and a simple paper model, so trust the ratios
between cases more than any single number.

Run: .venv/bin/python cad/sim.py
"""
from dataclasses import dataclass, replace

import numpy as np

import params as P

# Starting force, N, against air gap, mm, at four coil strengths (NSF SDO-0826L data sheet).
GAP = np.array([0.0, 1.0, 2.0, 4.0, 6.0, 8.0, 10.0])
AMP_TURNS = np.array([0.0, 436.0, 617.0, 872.0, 1380.0, 2760.0])
FORCE = np.array([
    [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
    [4.3, 2.95, 1.75, 0.80, 0.40, 0.22, 0.12],
    [7.4, 5.40, 3.45, 1.75, 0.80, 0.50, 0.28],
    [10.6, 8.35, 6.10, 3.35, 1.70, 0.80, 0.50],
    [13.8, 11.80, 9.80, 7.50, 3.95, 1.95, 1.00],
    [19.0, 17.0, 15.5, 13.5, 10.0, 6.0, 3.40],   # beyond the data sheet: a guess that flattens out
])
TURNS = 640.0        # scaled from the data sheet's coils to a 6 ohm coil of the same size
OHMS = 6.0


def pull(gap, amps):
    """Magnetic force on the plunger, N."""
    at = np.clip(TURNS * amps, 0.0, AMP_TURNS[-1])
    g = np.clip(gap, 0.0, 10.0)
    j = min(max(np.searchsorted(AMP_TURNS, at) - 1, 0), len(AMP_TURNS) - 2)
    lo, hi = np.interp(g, GAP, FORCE[j]), np.interp(g, GAP, FORCE[j + 1])
    w = (at - AMP_TURNS[j]) / (AMP_TURNS[j + 1] - AMP_TURNS[j])
    if j == 0:
        w = w * w    # far from saturation the force grows with the square of the current
    return lo + (hi - lo) * w


def inductance(gap):
    """Coil inductance, H. Grows as the gap closes; fitted to the force curve at 2 A."""
    return 0.010 + 0.020 * np.exp(-gap / 4.5)


@dataclass
class Strike:
    name: str
    ratio: float           # plunger travel divided by pin travel (1 = the test rig)
    gap_rest: float        # mm, air gap before the strike
    gap_stop: float        # mm, air gap when the finger is on its stop
    tip_stop: float        # mm, pin tip over the block's top face at the stop
    die_gap: float         # mm, block top face to die face
    mass: float            # g, everything that moves, as seen by the plunger
    volts: float = 12.0
    kick_volts: float = 12.0
    kick_ms: float = 0.0
    paper_t: float = 0.22  # mm
    paper_n: float = 40.0  # N at full dot depth
    spring_rest: float = 0.9    # N, return spring at gap_rest
    spring_rate: float = 0.10   # N per mm
    friction: float = 0.10      # share of the magnetic force lost in the bearings
    pulse_ms: float = 25.0


def run(s: Strike, dt=2e-5, t_end=None):
    """Returns a dict: did it reach the stop, when, how fast, and how hard it holds there."""
    t_end = t_end or s.pulse_ms / 1000
    x, v, i, t = s.gap_rest, 0.0, 0.0, 0.0      # mm, mm/s towards the stop, A, s
    d_end = s.tip_stop - (s.die_gap - s.paper_t)  # how far the tip pushes the paper into the die
    t_stop = v_stop = None
    best_tip = -9.0
    while t < t_end:
        tip = s.tip_stop - (x - s.gap_stop) / s.ratio
        best_tip = max(best_tip, tip)
        depth = tip - (s.die_gap - s.paper_t)
        paper = s.paper_n * np.clip(depth / d_end, 0, 1.2) if depth > 0 and v >= 0 else 0.0
        mag = pull(x, i)
        spring = s.spring_rest + s.spring_rate * (s.gap_rest - x)
        f = mag * (1 - s.friction) - spring - paper / s.ratio
        a = f / (s.mass * 1e-3) * 1e3           # mm/s2
        if x >= s.gap_rest and f < 0:
            a, v = 0.0, 0.0
        v += a * dt
        x -= v * dt
        supply = s.kick_volts if t < s.kick_ms / 1000 else s.volts
        emf = 2 * mag / max(i, 0.05) * (v * 1e-3)
        i += (supply - OHMS * i - emf) / inductance(x) * dt
        i = max(i, 0.0)
        t += dt
        if x <= s.gap_stop:
            t_stop, v_stop = t, v
            break
    reached = t_stop is not None
    amps = s.volts / OHMS
    hold = pull(s.gap_stop, amps) * (1 - s.friction) - spring
    return dict(reached=reached, ms=(t_stop or t) * 1000, pin_speed=(v_stop or 0) / s.ratio / 1000,
                spare_mj=0.5 * s.mass * 1e-3 * ((v_stop or 0) * 1e-3) ** 2 * 1e3,
                hold=hold * s.ratio, tip=best_tip, amps_at_stop=i)


def limit(s: Strike):
    """Strongest paper, in N at full dot depth, that this set-up still drives to the stop."""
    lo, hi = 0.0, 400.0
    if not run(replace(s, paper_n=lo))["reached"]:
        return 0.0
    for _ in range(12):
        mid = (lo + hi) / 2
        lo, hi = (mid, hi) if run(replace(s, paper_n=mid))["reached"] else (lo, mid)
    return lo


RIG = Strike("test rig, 12 V", ratio=1.0, gap_rest=10.0, gap_stop=3.0, tip_stop=0.95, die_gap=0.35,
             mass=15.0, spring_rest=0.5)
HEAD = Strike("head, 12 V", ratio=P.RATIO, gap_rest=P.GAP_REST, gap_stop=P.GAP_STOP, tip_stop=P.TIP_UP, die_gap=P.DIE_GAP,
              mass=12.5)


if __name__ == "__main__":
    print(f"{'case':34}{'strongest paper, N':>20}{'ms':>7}{'spare, mJ':>11}{'hold, N':>9}")
    cases = [RIG, HEAD,
             replace(HEAD, name="head, 14.4 V", volts=14.4),
             replace(HEAD, name="head, 24 V for 5 ms, then 12 V", kick_volts=24, kick_ms=5),
             replace(HEAD, name="head, 24 V for 8 ms, then 12 V", kick_volts=24, kick_ms=8)]
    for g in (0.6, 2.0):
        cases.append(replace(HEAD, name=f"head, magnet gap at the stop {g}", gap_stop=g, gap_rest=g + P.TRAVEL))
    for name, bar in (("0.90", 0.90), ("1.20", 1.20)):
        cases.append(replace(HEAD, name=f"head, die bar with a {name} gap", die_gap=bar))
    for c in cases:
        r = run(replace(c, paper_n=30))
        print(f"{c.name:34}{limit(c):20.0f}{r['ms']:7.1f}{r['spare_mj']:11.1f}{r['hold']:9.1f}")
