// Punch Point braille punch test rig, version 025
//
// A new rig, built to make good dots and to change parts without taking it apart.
//
//   frame   = one C-shaped piece: solenoid pocket at the bottom, die jaw at the top, the paper
//             slot between them. It prints lying on its back, so every layer runs the whole way
//             from the solenoid to the die. Versions up to 024 printed the frame standing up,
//             and each strike pulled the tower and walls apart along their layers.
//   stylus  = an M3 x 16 filed to 1.5 mm, dropped head first into an open pocket on the coupler.
//             A printed guide sits in a cone in the table and holds it in line (as in 024).
//   coupler = the push rod screws up into its nut until the rod's tip stops against the floor
//             above the nut. That jams it, so it can't turn, and it sets the same place every time.
//   height  = the solenoid stands on a jack screw: an M3 x 16, head down, in a nut under the
//             solenoid, locked by a second nut. Each turn moves the solenoid, and so the stylus,
//             0.5 mm. Two screws through the back wall clamp the solenoid in vertical slots.
//   die     = a printed carrier on top of the jaw holds the die: an M3 x 20, head down, whose hex
//             socket is the die. A nut under the carrier and a lock nut on top hold it. Two screws
//             in oversize holes let the carrier slide so the stylus tip pulls it into line. Lift
//             the carrier off and the die comes with it; a carrier for another die drops in.
//
// Coordinates (mm): punch axis x 0, y 0. z 0 = top of the paper table. The paper slides along y
// through the slot, with its edge on the fence at x = FENCE_X. The solenoid's back face is at
// y = FACE_Y, against the frame's back wall, which is the print bed.
PART = "assembly";  // assembly | section | frame | table | coupler | guide | carrier | sleeves | shims | washers
                    // frame_print | table_print | carrier_print | small_parts   (print orientation)
STROKE_POS = 0;     // 0 = rest, 1 = end of stroke (assembly / section only)
JACK = 0;           // solenoid raised by the jack screw from its middle setting, -1.5 to 1.5 (previews)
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
TUBE_AF   = 9.2;        // the hex bore in the frame
CP_AF     = 8.4;
CP_FLOOR  = 1.2;
CP_SLOT_H = NUT_T + NUT_CLR + 0.1;
CP_MID    = 1.2;        // solid: the rod's tip stops against it
CP_PK_D   = 5.9;
CP_PK_H   = HEAD_H;
CP_LEN    = CP_FLOOR + CP_SLOT_H + CP_MID + CP_PK_H;
STOP_H    = 3.5;        // stop sleeve round the push rod, under the coupler
STOP_D    = 5.4;
STOP_HOLE = 3.4;
SHIM_T    = 1.0;        // printed rings under the stylus head
CP_SHIM   = 0;          // shims in the previews

// ---------- height chain ----------
TIP_TARGET = 0.95;      // stylus tip at full stroke: 0.7 over the paper, 0.7 into the die socket
// tip = rod top + CP_MID + HEAD_H + STY_L - STY_FILE, at full stroke
ROD_FULL    = TIP_TARGET - (CP_MID + HEAD_H + STY_L - STY_FILE);
SOL_TOP_NOM = ROD_FULL - ROD_IN;
JACK_RANGE  = 1.5;
SOL_TOP     = SOL_TOP_NOM + JACK;
SOL_BOT     = SOL_TOP - SOL_LEN;
SOL_BOT_NOM = SOL_TOP_NOM - SOL_LEN;
FRONT_Y     = FACE_Y - SOL_D;

function rod_top(lift) = SOL_TOP + ROD_IN - STROKE + lift;
function cp_bot(lift)  = rod_top(lift) - CP_SLOT_H - CP_FLOOR;     // the rod's tip at the slot's ceiling
function pk_floor(lift) = cp_bot(lift) + CP_FLOOR + CP_SLOT_H + CP_MID;
function head_top(lift) = pk_floor(lift) + CP_SHIM + HEAD_H;
function tip(lift)     = head_top(lift) + STY_L - STY_FILE;
REST_LIFT = SOL_TOP + STOP_H - cp_bot(0);
TIP_FULL  = tip(STROKE);

// ---------- frame ----------
BACK_T   = 4;                    // the back wall; M3 x 6 screws reach 2 mm into the solenoid
BACK_Y   = FACE_Y + BACK_T;      // the frame's back face: the print bed
FR_FRONT = FRONT_Y - 2;          // the frame's front face
POCKET_X = SOL_W/2 + 0.5;        // the solenoid pocket, 23 wide
WALL     = 4;
FENCE_X  = 20;                   // the paper fence: the upright's inner face
UP_X2    = 32;                   // the upright's outer face
DECK_TOP = -4.5;                 // the table sits here
Z_PC     = SOL_TOP_NOM + JACK_RANGE + 0.5;   // the pocket's ceiling, and the bottom of the coupler's bore
JAW_BOT  = 5;                    // the die jaw over the paper slot
JAW_TOP  = 15;
JAW_X0   = -15;
JAW_HOLE = 9.5;                  // the die and the stylus guide come out through this
CAR_SCREWS = [[-10, 0], [10, 0]];  // carrier screws, M3 x 16 with printed washers
CAR_NUT_TOP = 9;                 // their nuts' top faces, deep in the jaw
// jack screw: M3 x 16, head down, tip on the solenoid's bottom plate near its front right corner
JACK_XY  = [9.5, -9];
SH_TOP   = SOL_BOT_NOM - JACK_RANGE - NUT_T - 0.5;   // the shelf under the solenoid that holds the jack's nut
SH_T     = 7;
SH_HOLE  = 13;                   // the plunger's tail, spring and washer pass through
SH_SLOT  = 12;                   // and slide in from the front: the washer is 11 across
KEY_ROOM = 17;                   // under the jack screw's head, for a hex key
Z_BASE   = SOL_BOT_NOM - 16 - HEAD_H - JACK_RANGE - KEY_ROOM;   // the base's top face
BASE_T   = 4;
BASE_X0  = -32;
BASE_X1  = 42;
BASE_Y0  = -42;                  // the base reaches forward, so the rig stands steady
TABLE_SCREWS = [[-10.5, -8], [-10.5, 8], [10.5, -8], [10.5, 8]];   // M3 x 8 into nuts in the deck
TNUT_TOP = DECK_TOP - 3;
SLOT_TRAVEL = JACK_RANGE + 0.5;  // the back-wall slots run this far each way
SLOT_W   = 4.0;
BENCH_HOLES = [[-26, -34], [-26, 10], [36, -34], [36, 10]];

// ---------- table ----------
TABLE_T  = -DECK_TOP;
TABLE_X0 = -35;
TABLE_Y  = 30;                   // y -30 to 30
CB_D     = 7.4;
CB_DEPTH = 3.2;
TABLE_HOLE = 4.2;                // oversize: the table slides 0.6 mm to line the guide up with the bore
SEAT_D   = 8.8;                  // the guide's cone seat: 8.8 at the paper to 6.8 at 1.2 mm down
SEAT_D2  = 6.8;
SEAT_H   = 1.2;

// ---------- stylus guide (as in 024) ----------
GD_FITS  = [3.2, 3.3, 3.4];
GD_BORE  = 3.3;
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
// A nut slot for a screw along z, open toward -y (the top of the frame in the printer), so the nut
// drops in from the front. `top`: the face the nut bears on. SUBTRACTIVE.
module znut_slot(xy, top, y_front = FR_FRONT - 1, turn = 0)
    hull() for (y = [xy[1], y_front]) translate([xy[0], y, top - NUT_T - NUT_CLR])
        rotate([0, 0, turn]) cylinder(d = hexd(NUT_AF + NUT_CLR), h = NUT_T + NUT_CLR, $fn = 6);
module yz_extrude(pts, x0, len)
    multmatrix([[0, 0, 1, x0], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) linear_extrude(height = len) polygon(pts);
module xz_extrude(pts, y0, len)
    multmatrix([[1, 0, 0, 0], [0, 0, 1, y0], [0, 1, 0, 0], [0, 0, 0, 1]]) linear_extrude(height = len) polygon(pts);

// ================================================================ frame
// The C, in x and z, made solid from the front face to the back face.
module c_profile() {
    // right block: side wall and upright in one, full height; the upright alone above the deck
    translate([POCKET_X, 0]) square([UP_X2 - POCKET_X, DECK_TOP - Z_BASE]);
    translate([FENCE_X, 0]) square([UP_X2 - FENCE_X, JAW_TOP - Z_BASE]);
    // deck over the solenoid, which holds the coupler's bore and the table
    translate([-POCKET_X - WALL, Z_PC - Z_BASE]) square([FENCE_X + POCKET_X + WALL, DECK_TOP - Z_PC]);
    // left wall
    translate([-POCKET_X - WALL, 0]) square([WALL, DECK_TOP - Z_BASE]);
    // the die jaw, with a 45 degree gusset into the upright
    translate([JAW_X0, JAW_BOT - Z_BASE]) square([UP_X2 - JAW_X0, JAW_TOP - JAW_BOT]);
    polygon([[FENCE_X - 4, JAW_BOT - Z_BASE + 0.01], [FENCE_X + 0.01, JAW_BOT - Z_BASE + 0.01], [FENCE_X + 0.01, JAW_BOT - Z_BASE - 4]]);
}
module frame() {
    difference() {
        union() {
            multmatrix([[1, 0, 0, 0], [0, 0, 1, FR_FRONT], [0, 1, 0, Z_BASE], [0, 0, 0, 1]])
                linear_extrude(height = BACK_Y - FR_FRONT) c_profile();
            // base: reaches forward past the frame, so the rig stands steady
            translate([BASE_X0, BASE_Y0, Z_BASE - BASE_T]) cube([BASE_X1 - BASE_X0, BACK_Y - BASE_Y0, BASE_T]);
            // the back wall behind the solenoid: the two clamp screws go through it
            translate([-POCKET_X - 0.01, FACE_Y, Z_BASE - 0.01]) cube([2*POCKET_X + 0.02, BACK_T, Z_PC - Z_BASE + 0.02]);
            // gussets from the base up the front of the left wall and the upright
            for (x = [-POCKET_X - WALL, UP_X2 - WALL])
                yz_extrude([[FR_FRONT + 0.01, Z_BASE - 0.01], [BASE_Y0 + 6, Z_BASE - 0.01], [FR_FRONT + 0.01, Z_BASE + FR_FRONT - BASE_Y0 - 6]], x, WALL);
            // the shelf under the solenoid that holds the jack screw's nut
            translate([-POCKET_X - 0.01, FR_FRONT, SH_TOP - SH_T]) cube([2*POCKET_X + 0.02, FACE_Y - FR_FRONT + 0.01, SH_T]);
        }
        // (the solenoid's pocket is the space the C leaves between the side walls, under the deck and
        // in front of the back wall: open at the front, so the solenoid slides in toward the back wall)
        // the shelf's opening for the plunger's tail, spring and washer, open to the front so they
        // slide in with the solenoid
        zhole(SH_HOLE, SH_TOP - SH_T - 1, SH_TOP + 1);
        translate([-SH_SLOT/2, FR_FRONT - 1, SH_TOP - SH_T - 1]) cube([SH_SLOT, -FR_FRONT + 1, SH_T + 2]);
        // jack screw and its nut. The lock nut on the shelf and the head under it reach past the
        // pocket's side, so the wall is cut back around them
        for (z = [[SH_TOP - 0.01, SOL_BOT_NOM - JACK_RANGE - 0.3], [Z_BASE + 0.01, SH_TOP - SH_T + 0.01]])
            translate([POCKET_X - 1, FR_FRONT - 1, z[0]]) cube([JACK_XY[0] + 4 - POCKET_X + 1, JACK_XY[1] + 4 - FR_FRONT + 1, z[1] - z[0]]);
        translate(JACK_XY) zhole(3.4, SH_TOP - SH_T - 1, SH_TOP + 1);
        znut_slot(JACK_XY, SH_TOP - (SH_T - NUT_T - NUT_CLR)/2, turn = 30);   // flats toward x: a narrower slot
        // the paper slot is the gap between the deck and the jaw: open front to back
        // the coupler's hex bore, straight up through the deck; flats face the print's top and bed
        translate([0, 0, Z_PC - 1]) cylinder(d = hexd(TUBE_AF), h = DECK_TOP - Z_PC + 2, $fn = 6);
        translate([0, 0, Z_PC - 0.01]) cylinder(d1 = hexd(TUBE_AF) + 1.4, d2 = hexd(TUBE_AF), h = 0.7, $fn = 6);
        // a slot from the front into the bore, so the push rod and its sleeve slide in with the solenoid
        translate([-3.1, FR_FRONT - 1, Z_PC - 1]) cube([6.2, -FR_FRONT + 1, rod_top(0) + JACK_RANGE + 2 - Z_PC]);
        // table screws: holes down through nuts that drop in from the front
        for (p = TABLE_SCREWS) {
            translate(p) zhole(3.4, TNUT_TOP - 8, DECK_TOP + 1);
            znut_slot(p, TNUT_TOP);
        }
        // the jaw's hole, for the die screw and, with the carrier off, the stylus guide
        zhole(JAW_HOLE, JAW_BOT - 1, JAW_TOP + 1);
        // carrier screws, nuts deep in the jaw
        for (p = CAR_SCREWS) {
            translate(p) zhole(3.4, JAW_BOT - 1, JAW_TOP + 1);
            znut_slot(p, CAR_NUT_TOP);
        }
        // back-wall slots for the two M3 x 6 screws into the solenoid; both diagonals, since only one
        // pair of holes is threaded and either side may face the wall
        for (x = [-SOL_HOLE_X, SOL_HOLE_X], dz = SOL_HOLE_DZ)
            hull() for (t = [-SLOT_TRAVEL, SLOT_TRAVEL])
                translate([x, FACE_Y - 1, SOL_TOP_NOM - dz + t]) rotate([-90, 0, 0]) cylinder(d = SLOT_W, h = BACK_T + 2);
        // bench screws
        for (p = BENCH_HOLES) translate([p[0], p[1], Z_BASE - BASE_T - 1]) cylinder(d = 4.5, h = BASE_T + 2);
        // windows in the side walls for the wires and to see the plunger. Pointed toward the front,
        // which is up in the printer, so their tops print as 45 degree roofs
        let (ya = FACE_Y - 4, z0 = SH_TOP + 3, z1 = Z_PC - 4, h = min(z1 - z0, 2*(ya - FR_FRONT - 4)))
            yz_extrude([[ya, z0], [ya, z0 + h], [ya - h/2, z0 + h/2]], -UP_X2 - 1, 2*UP_X2 + 2);
    }
}

// ================================================================ table
module table() {
    difference() {
        translate([TABLE_X0, -TABLE_Y, -TABLE_T]) cube([FENCE_X - 0.5 - TABLE_X0, 2*TABLE_Y, TABLE_T]);
        // the guide's cone seat, then a plain hole for its tube
        translate([0, 0, -SEAT_H - 0.01]) cylinder(d1 = SEAT_D2, d2 = SEAT_D, h = SEAT_H + 0.02);
        translate([0, 0, -TABLE_T - 1]) cylinder(d = SEAT_D2, h = TABLE_T - SEAT_H + 1.01);
        // counterbored, oversize screw holes, heads below the paper; stepped bridges over the counterbores
        for (p = TABLE_SCREWS) translate([p[0], p[1], 0]) {
            translate([0, 0, -TABLE_T - 1]) cylinder(d = TABLE_HOLE, h = TABLE_T + 2);
            translate([0, 0, -CB_DEPTH]) cylinder(d = CB_D, h = CB_DEPTH + 1);
            translate([0, 0, -CB_DEPTH]) mirror([0, 0, 1]) bridge_steps(TABLE_HOLE) cylinder(d = CB_D, h = 2, center = true);
        }
        // spacing ticks along y: 2.5 mm dot pitch and 6.0 mm cell pitch, zero on the axis
        for (i = [-10:10]) translate([TABLE_X0 + 1, 2.5*i - 0.25, -0.4]) cube([4, 0.5, 1]);
        for (j = [-4:4]) translate([TABLE_X0 + 6, 6*j - 0.3, -0.4]) cube([j == 0 ? 8 : 4, 0.6, 1]);
        under_label("25", [TABLE_X0 + 10, -TABLE_Y + 6], -TABLE_T);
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
module coupler() {
    ceil_z = CP_FLOOR + CP_SLOT_H;
    difference() {
        cylinder(d = hexd(CP_AF), h = CP_LEN, $fn = 6);
        translate([0, 0, -1]) cylinder(d = 3.4, h = ceil_z + 1);                   // the push rod, up to the nut
        translate([0, 0, -0.01]) cylinder(d1 = 4.2, d2 = 3.4, h = 0.4);
        // rod nut, in from the side; the slot's ceiling is solid, and the rod's tip stops against it
        hull() for (x = [0, CP_AF]) translate([x, 0, CP_FLOOR]) cylinder(d = hexd(NUT_AF + NUT_CLR), h = CP_SLOT_H, $fn = 6);
        translate([0, 0, ceil_z + CP_MID]) cylinder(d = CP_PK_D, h = CP_PK_H + 1);  // the stylus head's pocket
        translate([0, 0, CP_LEN - 0.6]) cylinder(d1 = CP_PK_D, d2 = CP_PK_D + 1.2, h = 0.61);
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

module sleeves() for (k = [0, 1]) translate([k*9, 0, 0]) difference() {
    cylinder(d = STOP_D, h = STOP_H); translate([0, 0, -1]) cylinder(d = STOP_HOLE, h = STOP_H + 2); }
module stylus_shim() difference() { cylinder(d = 5.4, h = SHIM_T); translate([0, 0, -1]) cylinder(d = 3.5, h = SHIM_T + 2); }
module washers() for (k = [0:2]) translate([k*12, 0, 0]) difference() {
    cylinder(d = WASHER[0], h = WASHER[2]); translate([0, 0, -1]) cylinder(d = WASHER[1], h = WASHER[2] + 2); }
SHIMS = [2.5, 5, 10];
module shims() for (k = [0:len(SHIMS) - 1]) translate([k*14, 0, 0]) cube([SHIMS[k], 40, 2]);

// Small parts on one plate: two couplers, three guides, two stylus shims, two stop sleeves, three washers
module small_parts() {
    for (k = [0:1]) translate([k*12, 0, 0]) coupler();
    for (k = [0:2]) translate([k*12, 13, 0]) translate([0, 0, GD_TOP]) mirror([0, 0, 1]) guide(GD_FITS[k], k + 1);
    for (k = [0:1]) translate([27, k*8, 0]) stylus_shim();
    translate([36, 0, 0]) sleeves();
    translate([-6, 26, 0]) washers();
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
module rod_nut(lift = 0) translate([0, 0, cp_bot(lift) + CP_FLOOR]) hexnut();   // pulled down onto the slot's floor
module stop_sleeve() translate([0, 0, SOL_TOP]) difference() {
    cylinder(d = STOP_D, h = STOP_H); translate([0, 0, -1]) cylinder(d = STOP_HOLE, h = STOP_H + 2); }
module die_screw() translate([0, 0, DIE_FACE_Z]) socket_screw(DIE_L);
module die_nuts() { translate([0, 0, JAW_TOP]) hexnut(); translate([0, 0, JAW_TOP + CAR_T]) hexnut(); }
module carrier_screws() for (p = CAR_SCREWS) translate([p[0], p[1], JAW_TOP + CAR_T]) {
    cylinder(d = WASHER[0], h = WASHER[2]);
    translate([0, 0, WASHER[2]]) cylinder(d = HEAD_D, h = HEAD_H);
    translate([0, 0, WASHER[2] - 16]) cylinder(d = 3, h = 16);
    translate([0, 0, CAR_NUT_TOP - JAW_TOP - CAR_T - NUT_T]) hexnut();
}
module table_screws() for (p = TABLE_SCREWS) translate([p[0], p[1], 0]) {
    translate([0, 0, -CB_DEPTH]) cylinder(d = HEAD_D, h = HEAD_H);
    translate([0, 0, -CB_DEPTH - 8]) cylinder(d = 3, h = 8);
    translate([0, 0, TNUT_TOP - NUT_T]) hexnut();
}
module back_screws() for (k = [0, 1]) translate([(2*k - 1)*SOL_HOLE_X, 0, SOL_TOP - SOL_HOLE_DZ[k]]) {
    translate([0, BACK_Y - 6, 0]) rotate([-90, 0, 0]) cylinder(d = 3, h = 6);
    translate([0, BACK_Y, 0]) rotate([-90, 0, 0]) cylinder(d = HEAD_D, h = HEAD_H);
}
// jack screw, head down, its tip on the bottom plate; the captive nut in the shelf and the lock nut on top of it
module jack() translate([JACK_XY[0], JACK_XY[1], 0]) {
    translate([0, 0, SOL_BOT - 16 - HEAD_H]) socket_screw(16);
    translate([0, 0, SH_TOP - (SH_T - NUT_T - NUT_CLR)/2 - NUT_T]) rotate([0, 0, 30]) hexnut();
    translate([0, 0, SH_TOP]) hexnut();
}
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
module assembly(lift = REST_LIFT + STROKE_POS*(STROKE - REST_LIFT)) {
    color("SteelBlue")       frame();
    color("LightSteelBlue")  table();
    color("Orange")          guide();
    color("Orange")          carrier();
    color("Silver")          die_screw();
    color("Silver")          die_nuts();
    color("DarkGray")        carrier_screws();
    color("DarkGray")        table_screws();
    color("DarkGray")        back_screws();
    color("Silver")          jack();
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
if (PART == "small_parts")   small_parts();

if (PART == "assembly")  assembly();
if (PART == "section")   difference() { assembly(); translate([-100, -200, -200]) cube([300, 200, 400]); }
if (PART == "frame")     frame();
if (PART == "table")     table();
if (PART == "coupler")   coupler();
if (PART == "guide")     guide();
if (PART == "carrier")   carrier();
if (PART == "sleeves")   sleeves();
if (PART == "shims")     shims();
if (PART == "washers")   washers();

echo(str("v025: stroke ", STROKE - REST_LIFT, ", tip at full ", TIP_FULL, " (", TIP_FULL - PAPER, " over the paper and into the socket), at rest ", tip(REST_LIFT),
         " (guide bottom ", GD_BOT, "); coupler bottom at rest ", cp_bot(REST_LIFT), " (bore from ", Z_PC, "), top at full ", cp_bot(STROKE) + CP_LEN,
         "; solenoid top ", SOL_TOP, ", bottom ", SOL_BOT, "; shelf top ", SH_TOP, "; jack head bottom ", SOL_BOT - 16 - HEAD_H, ", base top ", Z_BASE,
         "; washer at rest ", SOL_BOT - 12 + REST_LIFT, " to ", SOL_BOT - 11 + REST_LIFT, ", at full ", SOL_BOT - 11 + STROKE,
         "; tail bottom at rest ", SOL_BOT - TAIL + REST_LIFT, "; die shank past lock nut ", DIE_FACE_Z + HEAD_H + DIE_L - (JAW_TOP + CAR_T + NUT_T),
         "; carrier screw tip ", JAW_TOP + CAR_T + WASHER[2] - 16, "; frame height ", JAW_TOP - Z_BASE + BASE_T));
