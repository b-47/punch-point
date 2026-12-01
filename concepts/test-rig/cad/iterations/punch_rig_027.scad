// Punch Point braille punch test rig, version 027
//
// Version 026 with the stylus fastened to the push rod, and the fixes from a review before printing.
//
//   stylus  = an M3 x 16 filed to 1.5 mm. Its head and an M3 nut sit in one slot in the side of
//             the coupler. The push rod screws up through the nut until its tip presses the head
//             against the slot's roof. Steel on steel from the rod to the paper; the coupler is
//             only a cage, and nothing is threaded into plastic. In 026 the stylus stood loose.
//   coupler = prints on its back, slot up, so the pull between its floor and roof runs along the
//             layers. The last printed part Bryan screwed into split between layers.
//   deck    = a notch from the front to the axis lets the stylus slide in with the solenoid.
//   table   = as in 026, with a channel under its key so it slides in over the standing stylus.
//             Its screw moved 4 mm back from the axis, so the head passes beside the stylus.
//   spine   = 7 mm thick between the deck and the jaw (4 in 026): a strike bends it there, and at
//             4 mm the die lifted about 0.2 mm under 20 N.
//   knobs   = only the jack screw keeps one: its head is 3 mm above the base, where no driver
//             fits. Three crush ribs grip the head. The back and carrier screws take a 2.5 mm
//             hex driver.
//   guide   = 3.3, 3.4 and 3.6 mm. The stylus is now held square by the coupler, so the guide
//             only steadies the tip.
//   The frame, jack screw, back screws, table screw and die carrier are as in 026:
//   frame   = a back plate printed flat on the bed, a spine on the right, and three arms: the die
//             jaw, the deck under the table, and a shelf for the jack screw.
//   height  = the solenoid stands on a jack screw (M3 x 16, head down, in a nut in the shelf) and is
//             clamped to the back plate by two M3 x 6 through vertical slots. A knob on the jack.
//   die     = an M3 x 20, head down, in a printed carrier on the jaw, a nut under the carrier and a
//             lock nut on top. Two M3 x 16 hold the carrier.
//
// Coordinates (mm): punch axis x 0, y 0. z 0 = top of the paper table. The paper slides along y
// through the slot, with its edge on the spine at x = FENCE_X. The solenoid's back face is at
// y = FACE_Y, against the back plate, whose outer face is the print bed.
PART = "assembly";  // assembly | section | frame | table | coupler | guide | carrier | knob | thumb_nut | sleeves | shims | washers
                    // frame_print | table_print | carrier_print | coupler_print | small_parts   (print orientation)
STROKE_POS = 0;     // 0 = rest, 1 = end of stroke (assembly / section only)
JACK = 0;           // solenoid raised by the jack screw from its middle setting, -1.5 to 1.5 (previews)
TABLE_IN = 1;       // 1 = table slid fully in, 0 = pulled out to the left (previews)
$fn = 48;

function hexd(af) = af / cos(30);   // circumscribed diameter for a $fn = 6 cylinder

// ---------- solenoid (seller's drawing, checked on ours) ----------
SOL_W      = 22;
SOL_D      = 25;
SOL_LEN    = 26.6;      // ours measure 26.6
FACE_Y     = 12.5;      // plunger axis to the back face
PLATE_T    = 2;
STROKE     = 10;
TAIL       = 20;        // plunger past the bottom plate at rest: 11 mm of spring, then the slotted end
ROD_IN     = 15.9;      // push rod past the top plate with the plunger pushed fully in, measured
SOL_HOLE_X = 5.75;      // the M3 holes in the back face: 11.5 apart across it
SOL_HOLE_DZ = [7.3, 21.1];   // and 7.3 and 21.1 mm from the push-rod end
POLE       = 3;

// ---------- hardware ----------
NUT_AF  = 5.5;
NUT_T   = 2.4;
NUT_CLR = 0.3;
HEAD_D  = 5.5;
HEAD_H  = 3.0;
PAPER   = 0.25;         // 65 lb cover is about 0.23 mm

// ---------- stylus ----------
STY_L     = 16;
STY_FILE  = 0.3;
STY_TIP_D = 1.5;
STY_TIP_L = 1.5;

// ---------- coupler ----------
CP_X0     = -5;         // its back face (the print bed); the slot opens toward +x
CP_X1     = 4;
CP_Y      = 4.7;        // half its width: 1.8 mm walls beside the slot
CP_FLOOR  = 1.2;
CP_CAV    = NUT_T + HEAD_H + 0.3;   // the rod's nut and the stylus head, one on the other
CP_ROOF   = 1.6;
CP_SLOT_W = NUT_AF + NUT_CLR;
CP_LEN    = CP_FLOOR + CP_CAV + CP_ROOF;
STOP_H    = 3.5;        // stop sleeve round the push rod, under the coupler
STOP_D    = 5.4;
STOP_HOLE = 3.4;

// ---------- height chain ----------
TIP_TARGET = 0.95;      // stylus tip at full stroke: 0.7 over the paper, 0.7 into the die socket
ROD_FULL    = TIP_TARGET - (HEAD_H + STY_L - STY_FILE);   // the rod's tip is under the stylus head
SOL_TOP_NOM = ROD_FULL - ROD_IN;
JACK_RANGE  = 1.5;
SOL_TOP     = SOL_TOP_NOM + JACK;
SOL_BOT     = SOL_TOP - SOL_LEN;
SOL_BOT_NOM = SOL_TOP_NOM - SOL_LEN;
FRONT_Y     = FACE_Y - SOL_D;

function rod_top(lift) = SOL_TOP + ROD_IN - STROKE + lift;
function head_top(lift) = rod_top(lift) + HEAD_H;                  // the head, pressed against the roof
function cp_bot(lift)  = head_top(lift) - CP_CAV - CP_FLOOR;
function tip(lift)     = head_top(lift) + STY_L - STY_FILE;
REST_LIFT = SOL_TOP + STOP_H - cp_bot(0);
TIP_FULL  = tip(STROKE);
TIP_REST_MAX = TIP_TARGET - (STROKE - REST_LIFT) + JACK_RANGE;     // the resting tip with the jack at its top
NOTCH_W   = 3.8;                 // the way in for the standing stylus: a notch in the deck, a channel in the table's key
NOTCH_TOP = TIP_REST_MAX + 0.6;

// ---------- table ----------
TABLE_T  = 2.6;                  // the plate the paper lies on
TABLE_X0 = -25;
TABLE_Y  = 16;                   // y -16 to 16
SEAT_D   = 8.8;                  // the guide's cone seat: 8.8 at the paper to 6.8 at 1.2 mm down
SEAT_D2  = 6.8;
SEAT_H   = 1.2;

// ---------- knobs ----------
KN_D     = 10.5;                   // pressed over a socket head: a cap with a hex key tip, then a ring
KN_CAP   = 1.2;
KN_BORE  = HEAD_D + 0.4;         // clear of the head; three ribs grip it
KN_RIB   = HEAD_D - 0.2;         // across the ribs: they crush onto the head
KN_KEY   = 2.3;                  // into the 2.5 mm socket
TN_D     = 14;                   // thumb nut for the table screw: an M3 nut in its outer end
TN_L     = 6;

// ---------- frame ----------
BACK_T   = 3;                    // the back plate; M3 x 6 reach 3 mm into the solenoid, 2 mm short of the coil
BACK_Y   = FACE_Y + BACK_T;      // the frame's back face: the print bed
FENCE_X  = 20;                   // the spine's inner face: paper fence and table stop
SPINE_X2 = 24;
SPINE_X3 = 27;                   // thicker between the deck and the jaw, where a strike bends it
SPINE_Y0 = -9;                   // the spine's front face
DECK_TOP = -TABLE_T;             // the table plate sits here
GR_FLOOR = DECK_TOP - 6;         // the key groove's floor
DECK_BOT = GR_FLOOR - 2.5;       // the coupler's roof passes 0.5 under it with the jack at its top
DECK_X0  = -16;
DECK_Y0  = -12.5;
GR_B     = 8;                    // the groove's back wall, upright
GR_F     = 4;                    // its front wall at the floor, sloping 45 degrees forward to the deck top
KEY_CLR = 0.25;
KEY_X0 = DECK_X0 + 1;
JAW_BOT  = 5;                    // the die jaw over the paper slot
JAW_TOP  = 12;
JAW_X0   = -15;
JAW_Y0   = -9;
JAW_HOLE = 9.5;                  // the die, the stylus guide and the stylus come out through this
CAR_SCREWS = [[-10, 0], [10, 0]];  // carrier screws, M3 x 16 with printed washers and knobs
CAR_NUT_TOP = 10;                // their nuts' top faces, inside the jaw
// jack screw: M3 x 16, head down, tip on the solenoid's bottom plate near its front right corner
JACK_XY  = [9.5, -9];
JACK_L   = 16;                   // long, so its knob sits under the plunger's washer as the solenoid slides in
SH_TOP   = SOL_BOT_NOM - JACK_RANGE - 0.5;   // the shelf under the solenoid's right side
SH_T     = 4;
SH_BOT   = SH_TOP - SH_T;
SH_X0    = 6;                    // clear of the plunger's washer (11 across) and spring
SH_Y0    = -13;
RAIL_X   = SOL_W/2 + 0.3;        // rails on the back plate that keep the solenoid on the axis
RAIL_W   = 2.2;
RAIL_Y0  = FACE_Y - 6;
Z_BASE   = SOL_BOT_NOM - JACK_RANGE - JACK_L - HEAD_H - KN_CAP - 0.6;   // under the jack's knob at its lowest
BASE_T   = 3;
BASE_X0  = -18;
BASE_X1  = 30;
BASE_Y0  = -20;
BASE_ARM = 7;
SLOT_TRAVEL = JACK_RANGE + 0.5;  // the back-plate slots run this far each way
SLOT_W   = 4.0;
BENCH_HOLES = [[BASE_X0 + BASE_ARM/2, BASE_Y0 + 5], [BASE_X1 - BASE_ARM/2, BASE_Y0 + 5]];
// the table's screw: M3 x 16 along x, head in the key, out through the spine
SCR_Z    = DECK_TOP - 2.9;
SCR_Y    = 4;                    // off the axis, so its head passes beside the standing stylus
SCR_HEAD_X1 = FENCE_X - 2;       // the head's bearing face, 2 mm inside the key's end

// ---------- stylus guide ----------
GD_FITS  = [3.3, 3.4, 3.6];      // one, two and three grooves
GD_BORE  = 3.4;
GD_D     = SEAT_D - 0.2;
GD_TUBE  = 6.0;
GD_BOT   = -10;
CONE_K   = (SEAT_D - SEAT_D2) / SEAT_H;
GD_TOP   = -(SEAT_D - GD_D)/CONE_K + 0.03;
GD_CONE_H = (GD_D - GD_TUBE) / CONE_K;

// ---------- die carrier ----------
CAR_T    = 4.5;
CAR_W    = 30;                   // along x
CAR_D    = 16;                   // along y
CAR_HOLE = 5.4;                  // oversize: slide 1.2 mm each way
DIE_L    = 20;
DIE_FACE_Z = PAPER;
SOCKET_AF = 2.5;
SOCKET_T  = 1.3;
WASHER   = [9, 3.4, 1.0];

// ================================================================ helpers
// Stepped bridge, for a recess on the print bed with a smaller hole carrying on through its ceiling.
STEP_H = 0.2;
module bridge_steps(w, h = STEP_H) {
    intersection() {
        translate([0, 0, h/2]) cube([1000, w, h + 0.02], center = true);
        children();
    }
    translate([0, 0, 1.5*h]) cube([w, w, h + 0.02], center = true);
}
// A hole along z that prints lying down (the frame prints with -y up): pointed toward -y, so its
// top in the printer is a 45 degree roof instead of a flat overhang. SUBTRACTIVE.
module zhole(d, z0, z1) translate([0, 0, z0]) linear_extrude(height = z1 - z0) hull() {
    circle(d = d);
    translate([0, -d/2 * sqrt(2)]) square(0.01, center = true);
}
// The same along x, centered on y, z.
module xhole(d, x0, x1, y, z) translate([x0, y, z]) rotate([0, 90, 0]) linear_extrude(height = x1 - x0) hull() {
    circle(d = d);
    translate([0, -d/2 * sqrt(2)]) square(0.01, center = true);
}
// A nut slot for a screw along z, open toward -y (the top of the frame in the printer), so the nut
// drops in from the front. `top`: the face the nut bears on. SUBTRACTIVE.
module znut_slot(xy, top, y_front = SH_Y0 - 1, turn = 0)
    hull() for (y = [xy[1], y_front]) translate([xy[0], y, top - NUT_T - NUT_CLR])
        rotate([0, 0, turn]) cylinder(d = hexd(NUT_AF + NUT_CLR), h = NUT_T + NUT_CLR, $fn = 6);
module yz_extrude(pts, x0, len)
    multmatrix([[0, 0, 1, x0], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) linear_extrude(height = len) polygon(pts);
module xz_extrude(pts, y0, len)
    multmatrix([[1, 0, 0, 0], [0, 0, 1, y0], [0, 1, 0, 0], [0, 0, 0, 1]]) linear_extrude(height = len) polygon(pts);
// a box from corner a to corner b
module box(a, b) translate(a) cube([b[0] - a[0], b[1] - a[1], b[2] - a[2]]);

// The key groove's cross-section in (y, z): an upright back wall and a front wall at 45 degrees,
// so the frame prints it lying on its back with no overhang. The table's key is the same shape.
function groove_pts(top) = [[-GR_F, GR_FLOOR], [GR_B, GR_FLOOR], [GR_B, top], [-GR_F - (top - GR_FLOOR), top]];

// ================================================================ frame
module frame() {
    difference() {
        union() {
            // back plate: the solenoid is clamped to it, and it carries the deck, shelf and spine
            box([-RAIL_X - RAIL_W, FACE_Y, Z_BASE - 0.01], [SPINE_X2, BACK_Y, DECK_BOT + 0.01]);
            // rails either side of the solenoid
            for (s = [-1, 1]) box([s > 0 ? RAIL_X : -RAIL_X - RAIL_W, RAIL_Y0, SH_TOP], [s > 0 ? RAIL_X + RAIL_W : -RAIL_X, FACE_Y + 0.01, SOL_TOP_NOM - 2]);
            // spine: the upright from the base to the jaw, on the right
            box([FENCE_X, SPINE_Y0, Z_BASE - 0.01], [SPINE_X2, BACK_Y, JAW_TOP]);
            box([SPINE_X2 - 0.01, SPINE_Y0, DECK_BOT], [SPINE_X3, BACK_Y, JAW_TOP]);
            // jaw, with a 45 degree gusset into the spine
            box([JAW_X0, JAW_Y0, JAW_BOT], [FENCE_X + 0.01, BACK_Y, JAW_TOP]);
            xz_extrude([[FENCE_X - 4, JAW_BOT + 0.01], [FENCE_X + 0.01, JAW_BOT + 0.01], [FENCE_X + 0.01, JAW_BOT - 4]], JAW_Y0, BACK_Y - JAW_Y0);
            // deck under the table
            box([DECK_X0, DECK_Y0, DECK_BOT], [FENCE_X + 0.01, BACK_Y, DECK_TOP]);
            // shelf under the solenoid's right side, for the jack screw's nut
            box([SH_X0, SH_Y0, SH_BOT], [FENCE_X + 0.01, FACE_Y + 0.01, SH_TOP]);
            // base: a bar along the back and two feet forward, so the rig stands steady
            difference() {
                box([BASE_X0, BASE_Y0, Z_BASE - BASE_T], [BASE_X1, BACK_Y, Z_BASE]);
                box([BASE_X0 + BASE_ARM, BASE_Y0 - 1, Z_BASE - BASE_T - 1], [BASE_X1 - BASE_ARM, FACE_Y, Z_BASE + 1]);
            }
        }
        // key groove along x, open at the left end; the spine closes the right end
        translate([DECK_X0 - 1, 0, 0]) rotate([90, 0, 90]) linear_extrude(height = FENCE_X - DECK_X0 + 1) polygon(groove_pts(DECK_TOP + 1));
        // the stylus and guide come down through the deck
        zhole(7, DECK_BOT - 1, GR_FLOOR + 0.5);
        // a notch from the front to the axis: the stylus, fixed on the coupler, slides in with the solenoid
        box([-NOTCH_W/2, DECK_Y0 - 1, DECK_BOT - 1], [NOTCH_W/2, 0, NOTCH_TOP]);
        box([-NOTCH_W/2, DECK_Y0 - 1, DECK_BOT - 1], [NOTCH_W/2, -GR_F + 0.01, DECK_TOP + 1]);   // right through the deck's front wall: no thin edge under the groove's slope
        // the table screw, out through the spine
        xhole(3.4, FENCE_X - 1, SPINE_X3 + 1, SCR_Y, SCR_Z);
        // the jaw's hole, for the die screw and, with the carrier off, the guide and stylus
        zhole(JAW_HOLE, JAW_BOT - 1, JAW_TOP + 1);
        // carrier screws, nuts inside the jaw
        for (p = CAR_SCREWS) {
            translate(p) zhole(3.4, JAW_BOT - 1, JAW_TOP + 1);
            znut_slot(p, CAR_NUT_TOP, y_front = JAW_Y0 - 1);
        }
        // jack screw and its nut, in from the front
        translate(JACK_XY) zhole(3.4, SH_BOT - 1, SH_TOP + 1);
        znut_slot(JACK_XY, SH_TOP - (SH_T - NUT_T - NUT_CLR)/2, turn = 30);   // flats toward x: a narrower slot
        // back-plate slots for the two M3 x 6 into the solenoid; both diagonals, since only one pair
        // of holes is threaded and either side may face the plate
        for (x = [-SOL_HOLE_X, SOL_HOLE_X], dz = SOL_HOLE_DZ)
            hull() for (t = [-SLOT_TRAVEL, SLOT_TRAVEL])
                translate([x, FACE_Y - 1, SOL_TOP_NOM - dz + t]) rotate([-90, 0, 0]) cylinder(d = SLOT_W, h = BACK_T + 2);
        // lightening: a window in the back plate under the shelf, and pockets in the deck and jaw
        // behind the working parts, open to the bed face
        box([-RAIL_X + 2, FACE_Y - 1, Z_BASE + 4], [FENCE_X - 4, BACK_Y + 1, SH_BOT - 4]);
        box([DECK_X0 + 2.5, GR_B + 2.5, DECK_BOT + 1.5], [FENCE_X - 3, BACK_Y + 1, DECK_TOP - 1.5]);
        box([JAW_X0 + 2.5, JAW_HOLE/2 + 3, JAW_BOT + 1.5], [FENCE_X - 3, BACK_Y + 1, JAW_TOP - 1.5]);
        // bench screws
        for (p = BENCH_HOLES) translate([p[0], p[1], Z_BASE - BASE_T - 1]) cylinder(d = 4.5, h = BASE_T + 2);
    }
}

// ================================================================ table
module table() {
    difference() {
        union() {
            translate([TABLE_X0, -TABLE_Y, -TABLE_T]) cube([FENCE_X - TABLE_X0, 2*TABLE_Y, TABLE_T]);
            // the key that runs in the deck's groove
            translate([KEY_X0, 0, 0]) rotate([90, 0, 90]) linear_extrude(height = FENCE_X - KEY_X0)
                offset(delta = -KEY_CLR) polygon(groove_pts(-0.5));
        }
        // the guide's cone seat, then a plain hole for its tube
        translate([0, 0, -SEAT_H - 0.01]) cylinder(d1 = SEAT_D2, d2 = SEAT_D, h = SEAT_H + 0.02);
        translate([0, 0, GR_FLOOR - 1]) cylinder(d = SEAT_D2, h = -GR_FLOOR - SEAT_H + 1.01);
        // the screw's head, dropped in from below, and its shank out through the key's end
        hull() for (z = [SCR_Z, GR_FLOOR - 1]) translate([SCR_HEAD_X1 - HEAD_H - 0.4, SCR_Y, z]) rotate([0, 90, 0]) cylinder(d = HEAD_D + 0.4, h = HEAD_H + 0.4);
        hull() for (z = [SCR_Z, GR_FLOOR - 1]) translate([SCR_HEAD_X1 - 0.5, SCR_Y, z]) rotate([0, 90, 0]) cylinder(d = 3.4, h = FENCE_X - SCR_HEAD_X1 + 1.5);
        // a channel under the key, so the table slides in over the standing stylus
        box([0, -NOTCH_W/2, GR_FLOOR - 1], [FENCE_X + 1, NOTCH_W/2, NOTCH_TOP]);
        box([SCR_HEAD_X1 - 0.5, 0, GR_FLOOR - 1], [FENCE_X + 1, SCR_Y, NOTCH_TOP]);   // no sliver between the channel and the screw's slot
        // spacing ticks along y: 2.5 mm dot pitch and 6.0 mm cell pitch, zero on the axis
        for (i = [-6:6]) translate([TABLE_X0 + 1, 2.5*i - 0.25, -0.4]) cube([4, 0.5, 1]);
        for (j = [-2:2]) translate([TABLE_X0 + 6, 6*j - 0.3, -0.4]) cube([j == 0 ? 8 : 4, 0.6, 1]);
        under_label("27", [TABLE_X0 + 12, -TABLE_Y + 5], -TABLE_T);
    }
}
module under_label(s, xy, z) translate([xy[0], xy[1], z - 0.01]) mirror([1, 0, 0])
    linear_extrude(height = 0.61) text(s, size = 4, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");

// ================================================================ stylus guide
module guide(bore = GD_BORE, marks = 0) {
    difference() {
        union() {
            translate([0, 0, GD_TOP - GD_CONE_H]) cylinder(d1 = GD_TUBE, d2 = GD_D, h = GD_CONE_H);
            translate([0, 0, GD_BOT]) cylinder(d = GD_TUBE, h = GD_TOP - GD_CONE_H - GD_BOT + 0.01);
        }
        translate([0, 0, GD_BOT - 1]) cylinder(d = bore, h = GD_TOP - GD_BOT + 2);
        translate([0, 0, GD_BOT - 0.01]) cylinder(d1 = bore + 1.4, d2 = bore, h = 0.7);
        translate([0, 0, GD_TOP - 0.3]) cylinder(d1 = bore, d2 = bore + 0.6, h = 0.31);
        if (marks > 0) for (k = [1:marks]) translate([0, 0, GD_BOT + 0.8*k + 0.4]) difference() {
            cylinder(d = GD_TUBE + 1, h = 0.4); translate([0, 0, -1]) cylinder(d = GD_TUBE - 0.6, h = 3); }
    }
}

// ================================================================ coupler
// A cage: one slot, open toward +x, holds the rod's nut and, on top of it, the stylus head. The
// rod comes up through the floor and the nut and presses the head against the roof. The stylus
// shank leaves through a notch in the roof. Prints on its x = CP_X0 face, slot up: no overhangs,
// except the rod's hole, which is a teardrop.
module coupler() {
    difference() {
        hull() for (y = [-1, 1]) {   // a block with its two back edges cut at 45 degrees
            translate([CP_X0, y*(CP_Y - 1.5) - 0.005, 0]) cube([0.01, 0.01, CP_LEN]);
            translate([CP_X0 + 1.5, y*CP_Y - (y > 0 ? 0.01 : 0), 0]) cube([CP_X1 - CP_X0 - 1.5, 0.01, CP_LEN]);
        }
        // the push rod, through the floor
        translate([0, 0, -1]) rotate([0, 0, -90]) linear_extrude(height = CP_FLOOR + 1.01) hull() {
            circle(d = 3.4); translate([0, 3.4/2 * sqrt(2)]) square(0.01, center = true); }
        // the slot: the nut's flats run along x, so it can't turn
        hull() for (x = [0, CP_X1 + 4]) translate([x, 0, CP_FLOOR]) cylinder(d = hexd(CP_SLOT_W), h = CP_CAV, $fn = 6);
        // the stylus shank, out through the roof
        hull() for (x = [0, CP_X1 + 4]) translate([x, 0, CP_FLOOR + CP_CAV - 0.01]) cylinder(d = 3.5, h = CP_ROOF + 1);
    }
}

// ================================================================ die carrier
module carrier() {
    difference() {
        hull() for (x = [-CAR_W/2 + CAR_D/2, CAR_W/2 - CAR_D/2]) translate([x, 0, JAW_TOP]) cylinder(d = CAR_D, h = CAR_T);
        translate([0, 0, JAW_TOP - 1]) cylinder(d = 3.4, h = CAR_T + 2);                         // the die screw
        translate([0, 0, JAW_TOP - 0.01]) cylinder(d = hexd(NUT_AF + NUT_CLR), h = NUT_T + 0.2, $fn = 6);   // its nut, from below
        for (p = CAR_SCREWS) translate([p[0], p[1], JAW_TOP - 1]) cylinder(d = CAR_HOLE, h = CAR_T + 2);
    }
}

// ================================================================ knobs
// Pressed over a socket head screw's head: the cap's hex tip goes into the socket and the ring
// grips the head. The cap prints on the bed. Local z: cap 0 to KN_CAP, ring above.
module grip(d, h) difference() {
    cylinder(d = d, h = h);
    for (k = [0:7]) rotate([0, 0, k*45]) translate([d/2 + 0.6, 0, -1]) cylinder(d = 2.6, h = h + 2, $fn = 16);
}
module knob() difference() {
    union() {
        grip(KN_D, KN_CAP + HEAD_H);
        translate([0, 0, KN_CAP - 0.01]) cylinder(d = hexd(KN_KEY), h = SOCKET_T - 0.1 + 0.01, $fn = 6);
    }
    translate([0, 0, KN_CAP]) difference() {
        cylinder(d = KN_BORE, h = HEAD_H + 1);
        translate([0, 0, -0.01]) cylinder(d = hexd(KN_KEY), h = SOCKET_T - 0.1, $fn = 6);
        for (k = [0:2]) rotate([0, 0, k*120 + 15]) translate([KN_RIB/2, -0.4, -1]) cube([1, 0.8, HEAD_H + 3]);
    }
    translate([0, 0, KN_CAP + HEAD_H - 0.4]) cylinder(d1 = KN_BORE, d2 = KN_BORE + 0.8, h = 0.41);
}
// A thumb nut: an M3 nut pressed into the outer end. Local z: inner face 0, outer end TN_L.
module thumb_nut() difference() {
    grip(TN_D, TN_L);
    translate([0, 0, -1]) cylinder(d = 3.4, h = TN_L + 2);
    translate([0, 0, TN_L - NUT_T - 0.2]) cylinder(d = hexd(NUT_AF + NUT_CLR), h = NUT_T + 1, $fn = 6);
}

module sleeves() for (k = [0, 1]) translate([k*9, 0, 0]) difference() {
    cylinder(d = STOP_D, h = STOP_H); translate([0, 0, -1]) cylinder(d = STOP_HOLE, h = STOP_H + 2); }
module washers() for (k = [0:1]) translate([k*12, 0, 0]) difference() {
    cylinder(d = WASHER[0], h = WASHER[2]); translate([0, 0, -1]) cylinder(d = WASHER[1], h = WASHER[2] + 2); }
SHIMS = [2.5, 5, 10];
module shims() for (k = [0:len(SHIMS) - 1]) translate([k*14, 0, 0]) cube([SHIMS[k], 40, 2]);

// The coupler in print orientation: its back face on the bed, slot up
module coupler_print() translate([0, 0, -CP_X0]) rotate([0, -90, 0]) coupler();
// Small parts on one plate: two couplers, three guides, two stop sleeves, two washers, the jack
// screw's knob and the thumb nut
module small_parts() {
    for (k = [0:1]) translate([k*14, 0, 0]) coupler_print();
    for (k = [0:2]) translate([k*12, 13, 0]) translate([0, 0, GD_TOP]) mirror([0, 0, 1]) guide(GD_FITS[k], k + 1);
    translate([36, 0, 0]) sleeves();
    translate([36, 9, 0]) washers();
    translate([52, 14, 0]) knob();
    translate([66, 14, 0]) thumb_nut();
}

// ================================================================ hardware (previews)
module hexnut() difference() { cylinder(d = hexd(NUT_AF), h = NUT_T, $fn = 6); translate([0, 0, -1]) cylinder(d = 2.5, h = NUT_T + 2); }
module socket_screw(L) difference() {   // head down, at z 0 to HEAD_H, shank up
    union() { cylinder(d = HEAD_D, h = HEAD_H); translate([0, 0, HEAD_H]) cylinder(d = 3, h = L); }
    translate([0, 0, -0.01]) cylinder(d = hexd(SOCKET_AF), h = SOCKET_T + 0.01, $fn = 6);
}
module stylus_screw(lift = 0) {
    ht = head_top(lift);
    t  = tip(lift);
    translate([0, 0, ht - HEAD_H]) difference() { cylinder(d = HEAD_D, h = HEAD_H); translate([0, 0, -0.01]) cylinder(d = 2.9, h = 1.5, $fn = 6); }
    translate([0, 0, ht]) cylinder(d = 3, h = t - STY_TIP_L - 0.5 - ht);
    translate([0, 0, t - STY_TIP_L - 0.5]) cylinder(d1 = 3, d2 = STY_TIP_D, h = 0.5);
    translate([0, 0, t - STY_TIP_L]) cylinder(d = STY_TIP_D, h = STY_TIP_L - STY_TIP_D/2);
    translate([0, 0, t - STY_TIP_D/2]) intersection() { sphere(d = STY_TIP_D); cylinder(d = STY_TIP_D, h = 1); }
}
module rod_nut(lift = 0) translate([0, 0, cp_bot(lift) + CP_FLOOR]) hexnut();   // pressed down onto the slot's floor
module stop_sleeve() translate([0, 0, SOL_TOP]) difference() {
    cylinder(d = STOP_D, h = STOP_H); translate([0, 0, -1]) cylinder(d = STOP_HOLE, h = STOP_H + 2); }
module die_screw() translate([0, 0, DIE_FACE_Z]) socket_screw(DIE_L);
module die_nuts() { translate([0, 0, JAW_TOP]) hexnut(); translate([0, 0, JAW_TOP + CAR_T]) hexnut(); }
CAR_HEAD_Z = JAW_TOP + CAR_T + WASHER[2];
module carrier_screws() for (p = CAR_SCREWS) translate([p[0], p[1], 0]) {
    translate([0, 0, JAW_TOP + CAR_T]) cylinder(d = WASHER[0], h = WASHER[2]);
    translate([0, 0, CAR_HEAD_Z + HEAD_H]) mirror([0, 0, 1]) socket_screw(16);
    translate([0, 0, CAR_NUT_TOP - NUT_T]) hexnut();
}
module carrier_knobs() for (p = CAR_SCREWS) translate([p[0], p[1], CAR_HEAD_Z + HEAD_H + KN_CAP]) mirror([0, 0, 1]) knob();
// back screws: M3 x 6 through the plate, heads on its outer face
module back_screws() for (k = [0, 1]) translate([(2*k - 1)*SOL_HOLE_X, BACK_Y + HEAD_H, SOL_TOP - SOL_HOLE_DZ[k]]) rotate([90, 0, 0]) socket_screw(6);
module back_knobs() for (k = [0, 1]) translate([(2*k - 1)*SOL_HOLE_X, BACK_Y + HEAD_H + KN_CAP, SOL_TOP - SOL_HOLE_DZ[k]]) rotate([90, 0, 0]) knob();
// jack screw, head down, its tip on the bottom plate; its nut in the shelf
JACK_HEAD_Z = SOL_BOT - JACK_L - HEAD_H;
module jack() translate([JACK_XY[0], JACK_XY[1], 0]) {
    translate([0, 0, JACK_HEAD_Z]) socket_screw(JACK_L);
    translate([0, 0, SH_TOP - (SH_T - NUT_T - NUT_CLR)/2 - NUT_T]) rotate([0, 0, 30]) hexnut();
}
module jack_knob() translate([JACK_XY[0], JACK_XY[1], JACK_HEAD_Z - KN_CAP]) knob();
// the table's screw and thumb nut, slid in with the table
module table_screw() translate([SCR_HEAD_X1, SCR_Y, SCR_Z]) rotate([0, -90, 0]) translate([0, 0, HEAD_H]) mirror([0, 0, 1]) socket_screw(16);
module table_thumb_nut() translate([SPINE_X3, SCR_Y, SCR_Z]) rotate([0, 90, 0]) thumb_nut();
module sol_frame() {
    for (y0 = [FACE_Y - PLATE_T, FRONT_Y]) difference() {
        translate([-SOL_W/2, y0, SOL_BOT]) cube([SOL_W, PLATE_T, SOL_LEN]);
        for (k = [0, 1]) translate([(2*k - 1)*SOL_HOLE_X, y0 - 1, SOL_TOP - SOL_HOLE_DZ[k]]) rotate([-90, 0, 0]) cylinder(d = 3, h = PLATE_T + 2);
    }
    difference() {
        union() {
            translate([-SOL_W/2, FRONT_Y, SOL_TOP - PLATE_T]) cube([SOL_W, SOL_D, PLATE_T]);
            translate([-SOL_W/2, FRONT_Y, SOL_BOT]) cube([SOL_W, SOL_D, PLATE_T]);
        }
        translate([0, 0, SOL_TOP - PLATE_T - 1]) cylinder(d = 3.4, h = PLATE_T + 2);
        translate([0, 0, SOL_BOT - 1]) cylinder(d = 8, h = PLATE_T + 2);
    }
}
module sol_coil() difference() {
    translate([0, 0, SOL_BOT + PLATE_T]) cylinder(d = 19, h = SOL_LEN - 2*PLATE_T);
    translate([0, 0, SOL_BOT]) cylinder(d = 8, h = SOL_LEN - PLATE_T - POLE);
    translate([0, 0, SOL_BOT]) cylinder(d = 3.4, h = SOL_LEN + 1);
}
module plunger(lift = 0) translate([0, 0, lift]) {
    face = SOL_TOP - PLATE_T - POLE - STROKE;
    translate([0, 0, SOL_BOT - TAIL]) cylinder(d = 7.5, h = face - (SOL_BOT - TAIL));
    translate([0, 0, SOL_BOT - 12]) cylinder(d = 11, h = 1);
    translate([0, 0, face]) cylinder(d = 3, h = SOL_TOP + ROD_IN - STROKE - face);
}
module spring(lift = 0) {
    top = SOL_BOT; bot = SOL_BOT - 11 + lift;
    for (i = [0:39]) hull() for (j = [i, i + 1])
        translate([4.5*cos(j*45), 4.5*sin(j*45), bot + (top - bot)*j/40]) sphere(d = 0.8, $fn = 6);
}
module paper() translate([TABLE_X0, -TABLE_Y, 0]) cube([FENCE_X - TABLE_X0, 2*TABLE_Y, PAPER]);

// ================================================================ assembly
TABLE_SHIFT = (1 - TABLE_IN) * (FENCE_X - DECK_X0 + 2);
module assembly(lift = REST_LIFT + STROKE_POS*(STROKE - REST_LIFT)) {
    color("SteelBlue")       frame();
    translate([-TABLE_SHIFT, 0, 0]) {
        color("LightSteelBlue")  table();
        color("DarkGray")        table_screw();
    }
    color("Orange")          table_thumb_nut();
    color("Orange")          guide();
    color("Orange")          carrier();
    color("Silver")          die_screw();
    color("Silver")          die_nuts();
    color("DarkGray")        carrier_screws();
    color("DarkGray")        back_screws();
    color("Silver")          jack();
    color("Orange")          jack_knob();
    color("DimGray")         sol_frame();
    color("Chocolate")       sol_coil();
    color("Silver")          plunger(lift);
    color("Silver")          spring(lift);
    color("Goldenrod")       stop_sleeve();
    color("Gold")            translate([0, 0, cp_bot(lift)]) coupler();
    color("Silver")          rod_nut(lift);
    color("Gainsboro")       stylus_screw(lift);
    color("White", 0.9)      paper();
}

// print orientation
if (PART == "frame_print")   translate([0, 0, BACK_Y]) rotate([-90, 0, 0]) frame();   // back face on the bed
if (PART == "table_print")   rotate([180, 0, 0]) table();
if (PART == "carrier_print") translate([0, 0, JAW_TOP + CAR_T]) rotate([180, 0, 0]) carrier();
if (PART == "coupler_print") coupler_print();
if (PART == "small_parts")   small_parts();

if (PART == "assembly")  assembly();
if (PART == "section")   difference() { assembly(); translate([-100, -200, -200]) cube([300, 200, 400]); }
if (PART == "frame")     frame();
if (PART == "table")     table();
if (PART == "coupler")   coupler();
if (PART == "guide")     guide();
if (PART == "carrier")   carrier();
if (PART == "knob")      knob();
if (PART == "thumb_nut") thumb_nut();
if (PART == "sleeves")   sleeves();
if (PART == "shims")     shims();
if (PART == "washers")   washers();

echo(str("v027: stroke ", STROKE - REST_LIFT, ", tip at full ", TIP_FULL, ", at rest ", tip(REST_LIFT), " (guide bottom ", GD_BOT, ", deck bottom ", DECK_BOT,
         "); coupler bottom at rest ", cp_bot(REST_LIFT), ", top at full ", cp_bot(STROKE) + CP_LEN, " (deck bottom less jack travel ", DECK_BOT - JACK_RANGE + JACK, "), notch top ", NOTCH_TOP,
         "; solenoid top ", SOL_TOP, ", bottom ", SOL_BOT, "; shelf ", SH_BOT, " to ", SH_TOP, "; jack head ", JACK_HEAD_Z, " to ", JACK_HEAD_Z + HEAD_H,
         ", knob bottom ", JACK_HEAD_Z - KN_CAP, "; tail bottom at rest ", SOL_BOT - TAIL + REST_LIFT, ", base top ", Z_BASE,
         "; die shank past lock nut ", DIE_FACE_Z + HEAD_H + DIE_L - (JAW_TOP + CAR_T + NUT_T),
         "; carrier screw tip ", CAR_HEAD_Z + HEAD_H - HEAD_H - 16, "; table screw end ", SCR_HEAD_X1 + 16, " (thumb nut ", SPINE_X3, " to ", SPINE_X3 + TN_L, ")",
         "; frame height ", JAW_TOP - Z_BASE + BASE_T));
