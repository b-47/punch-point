"""Every number of the six-solenoid head, in one place. Lengths in mm, angles in degrees.

Frames
  head     z = 0 is the block's top face, where the paper lies. x runs along a line of braille, y up
           the page, origin at the middle of the cell. Seen from above it reads normally: dot 1 is
           top left.
  station  one solenoid with its lever and pin. x = s, outward from the pin; y = w, across; z = as
           in the head. Every station is the same part list, turned and moved onto its dot.

[M] measured on our parts, [D] from a data sheet or drawing, [C] chosen here, [T] waiting for a test.
"""
from math import cos, radians, sin, tan

# ---- braille cell ----------------------------------------------------------------------------
PITCH = 2.5                                   # [D] dot to dot, Marburg medium
CELL_X, LINE_Y = 6.0, 10.0                    # [D] cell to cell, line to line
DOTS = {                                      # dot: (x, y, direction its lever runs, degrees)
    1: (-PITCH / 2, PITCH, 120), 2: (-PITCH / 2, 0.0, 180), 3: (-PITCH / 2, -PITCH, 240),
    4: (PITCH / 2, PITCH, 60),   5: (PITCH / 2, 0.0, 0),    6: (PITCH / 2, -PITCH, 300),
}

# ---- steel pins, 1.5 x 16, one end rounded: punch pins, lever fingers, axles, locators --------
PIN_D, PIN_L = 1.5, 16.0                      # [M]
PIN_DOME = 0.2                                # [D] height of the rounded end (radius = diameter)

# ---- fits: CAD sizes for the steel pins. The fit coupon decides them. -------------------------
BORE = 1.65                                   # [T] round, upright: the pin drops through on its own
GRIP = 1.50                                   # [T] square, upright: the pin pushes in and stays
FINGER = 1.55                                 # [T] square on its corner, level: finger, pushes in
NOTCH = 1.70                                  # [T] upright slot: an axle end drops in and turns

# ---- solenoid JF-0826B ------------------------------------------------------------------------
SOL_L, SOL_W, SOL_D = 26.6, 22.0, 25.0        # [M] along the axis, across, depth from mounting face
SOL_AXIS = 12.5                               # [M] axis below the mounting face
SOL_STROKE = 10.0                             # [D] plunger travel, washer against the front plate to seated
ROD_D = 3.0                                   # [M]
CROWN = 18.0                                  # [D] acorn nut's crown past the front plate, plunger seated
ROD_BARE = 15.9                               # [M] the same without the acorn nut
STACK = 8.0                                   # [D] rubber washer + acorn nut + dome, along the rod
RUBBER_D, RUBBER_T = 6.5, 2.2                 # [D]
ACORN_AF, ACORN_HEX = 5.5, 2.4                # [D] across flats, length of its hexagon
SOL_HOLE_S = (7.3, 21.1)                      # [M] M3 mounting holes, from the front plate
SOL_HOLE_W = 5.75                             # [M] either side of the axis (the two are diagonal)
SOL_WALL = 2.0                                # [D] steel the mounting screws thread into
TAIL_R, TAIL_OUT = 5.5, 20.0                  # [D] spring clip radius; tail past the back, plunger out

# ---- screws and nuts --------------------------------------------------------------------------
M3_HOLE = 3.4                                 # clearance
M3_HEAD_D, M3_HEAD_H = 5.5, 3.0
NUT_AF, NUT_T = 5.5, 2.5                      # [M]
NUT_CORNER_MIN = 6.01                         # [D] ISO 4032, smallest across corners
NUT_AF_MIN, NUT_T_MIN = 5.32, 2.15            # [D] ISO 4032 smallest
SLOT_W = 5.8                                  # [T] nut slot, across the flats
SLOT_H = 3.0                                  # [T] nut slot, height (its bridged roof sags about 0.2)
DETENT = 0.40                                 # [T] each side: bumps the nut clicks past
DETENT_H = 1.2                                # [T] height of the bumps, up from the slot's floor

# ---- printing ---------------------------------------------------------------------------------
LAYER = 0.2                                   # block, levers, legs, coupon
LAYER_BASE = 0.28                             # base: its heights are whole layers of 0.28 and of 0.2
LAYER_DIE = 0.15                              # die bars: their heights are whole layers of this

# ---- the height chain: what sets the dot ------------------------------------------------------
TIP_UP = 1.4                                  # [C] pin tip over the paper face at the stop
BLOCK_T = PIN_L - TIP_UP                      # = 14.6, whole layers; paper face to the stop face
DIE_GAP = 1.05                                # [T] paper face to die face: 7 die layers
# dot height = TIP_UP - DIE_GAP + about 0.8 x the paper's thickness

# ---- lever ------------------------------------------------------------------------------------
ARM = 13.5                                    # [C] pin to axle
FINGER_AXIS = -BLOCK_T - PIN_D / 2            # finger level under the stop face at full stroke
AXLE_DROP = 2.9                               # [C] axle below the finger, so the finger passes over it
AXLE_Z = FINGER_AXIS - AXLE_DROP
SWING = 8.4                                   # [C] degrees, rest to stop
GAP_STOP = 1.2                                # [C] magnet's air gap left when the finger is on its stop
SLACK = 0.5                                   # [C] fork wider than washer + nut
FINGER_IN = -0.4                              # [C] the finger's inner end, past the pin's middle
LEVER_W = (-4.0, 2.0)                         # the plate, across the station; the finger runs at w = 0
ROD_W = -1.8                                  # solenoid axis, across the station
ARM_W = (-2.0, 2.0)                           # the plate near the pins
AXLE_W = -1.0                                 # middle of the axle

# ---- base -------------------------------------------------------------------------------------
NOTCH_FLOOR = AXLE_Z - PIN_D / 2
BASE_BOTTOM = NOTCH_FLOOR - 16.8              # whole layers up to the notch floor
DECK_T = 4.2                                  # M3 x 6 reaches 1.8 mm into the solenoid's 2 mm wall
DECK_TOP = BASE_BOTTOM + DECK_T
TOWER_TOP = BASE_BOTTOM + 21.0
ROD_Z = BASE_BOTTOM - SOL_AXIS
ROD_ARM = AXLE_Z - ROD_Z                      # axle to rod
LEVER_SLOT = (-4.3, 2.3)                      # slot for the lever, across the station
NOTCH_WALL = 1.3                              # [C] between the axle's seat and the channel it comes up
CHANNEL = ARM + NOTCH + NOTCH_WALL            # the channel's middle
SILL = 2.7                                    # [C] height of that wall over the seat's floor
HEEL = PIN_L + FINGER_IN + 1.3                # lever's outer end: 1.3 of plastic behind the finger
SLOT_END = HEEL + (CHANNEL - ARM) + 0.4
RING_T = 2.8                                  # [C] ring that ties the towers together

FACE_FULL = ARM - ROD_ARM * tan(radians(SWING / 2))      # lever's push face at the rod, at the stop
FACE_REST = ARM + ROD_ARM * tan(radians(SWING / 2))
FRONT = FACE_FULL + CROWN - GAP_STOP                      # solenoid's front plate
TRAVEL = FACE_REST - FACE_FULL + SLACK                    # plunger
GAP_REST = GAP_STOP + TRAVEL
LIP_T = SOL_STROKE - GAP_REST                             # the lip held between washer and front plate
FORK = STACK + SLACK

# ---- block, die bar, clamping -------------------------------------------------------------------
STRIP_W = 32.0                                # paper strip
STRIP_Y = STRIP_W / 2 + 1.0                   # inner edge of the die bar's feet
CLAMP_Y = 26.0                                # the two M3 x 20
POST_Y = (20.0, 31.4)                         # posts that carry the nuts, block tabs on top
POST_X = 8.0                                  # half width
TAB_T = 3.6
NUT_ROOF = 3.0                                # plastic between the nut and the block's tab
BAR_T = 12.05                                 # [C] first layer 0.2 + 79 of 0.15. At 9 mm six dots lifted its middle by 0.13
HEAD_SINK = 3.05                              # the screw heads sit in its top, flush
BAR_X = 8.0                                   # half width
LOCATOR_Y = 18.6                              # two steel pins line the die bar up with the block
LAND_R = 6.2                                  # stop face: a round land on the block's underside
RELIEF = 2.6                                  # the rest of the underside sits this much higher


def pin_height(theta):
    """Height of the punch pin's foot with the lever `theta` degrees below its stop."""
    t = radians(theta)
    drop = PIN_D / 2 + AXLE_DROP
    return AXLE_Z + drop / cos(t) - (ARM - PIN_D / 2) * tan(t) if theta else -BLOCK_T


PIN_STROKE = -BLOCK_T - pin_height(SWING)
TIP_REST = TIP_UP - PIN_STROKE
RATIO = (FACE_REST - FACE_FULL) / PIN_STROKE


if __name__ == "__main__":
    for k, v in list(globals().items()):
        if k.isupper() and isinstance(v, (int, float)):
            print(f"{k:16}{v:9.3f}")
