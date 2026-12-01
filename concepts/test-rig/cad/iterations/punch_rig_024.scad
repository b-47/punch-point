// Punch Point braille punch test rig, version 024
//
// Version 024 makes the stylus and the die quick to change, and the dots narrower:
//   stylus  = an M3 x 16 filed to 1.5 mm, dropped head first into an open pocket in the coupler.
//             Nothing clamps it: the strike only pushes it down. A printed guide sits in a cone
//             in the table's skin and holds the shank in line. Lift the arm off and the guide out,
//             and the stylus comes out the top. The table stays on.
//   coupler = one loose size (8.4), holding only the rod nut. Printed rings under the head
//             raise the tip 1 mm each without turning anything.
//   die     = the hex socket in the head of an M3 x 16, head down through a nut in the arm,
//             locked by a nut on top. The printed die bolt's thread shook loose under the strikes.
// Bryan measured the M3 x 20 stylus on the 022 coupler at about 4 mm over the table at full
// stroke; the model said 4.6. The height chain below is unchanged.
//
// Version 022 goes back to BrailleRAP's layout, with the parts we have on hand:
//   stylus = steel. An M3 x 16 socket head screw, head down, its tip filed to a dome about 2 mm
//            across, like BrailleRAP's filed dog-point set screw. Its head sits in a recess under
//            the printed coupler's roof, and a nut on top clamps it there, as BrailleRAP locks its
//            stylus with a nut on the standoff. The coupler screws onto the push rod by a captive nut.
//   die    = a printed bolt with a coarse printed thread (2 mm a turn), screwed up into the arm
//            from below. Its wide flat end is the die face, printed on the bed so it is flat and
//            its hole crisp. Turning it sets the die height, as BrailleRAP's die screw does, and a
//            printed lock nut on top of the arm holds it.
//   fit    = three couplers, 8.4, 8.6 and 8.8 mm across flats, for the table's 9.2 mm tube.
//            Keep the one that slides freely with the least play, as BrailleRAP prints its
//            stylus guide in four sizes.
// Versions 015 to 021 printed the stylus or made it from a plain 3 mm screw end, and fought
// printed tolerances on both stylus and die.
//
// The frame is unchanged since version 014.
// One JF-0826B-class solenoid. Solenoid sizes from the seller's drawing, checked on ours.
// Coordinates (mm): punch axis x 0, y 0. z 0 = top of the paper table.
// A paper strip slides along y with its edge on the fence at x = FENCE_X.
PART = "assembly";  // assembly | section | frame | table | arm | coupler | guide | sleeves | shims | washers
                    // frame_print | table_print | arm_print | small_parts   (print orientation)
STROKE_POS = 0;     // 0 = rest, 1 = end of stroke (assembly / section only)
$fn = 48;

// ---------- solenoid (seller's drawing) ----------
SOL_W        = 22;         // frame width across the back face (x)
SOL_D        = 25;         // frame depth from the back face (y); plates at front and back, coil open at the sides
AXIS_TO_FACE = 12.5;       // plunger axis to the back face: central in the drawing; the boss slot takes +/-1.5
L_MIN        = 25;         // frame lengths along the plunger axis that the pocket takes
L_MAX        = 28;
DRAWING_LEN  = 27;         // the drawing's length: places the spine slots and the lips
SOL_LEN      = 26.6;          // the solenoid in the previews: ours measure 26.6 mm; collision checks vary it
PLATE_T      = 2;          // frame steel, previews only
STROKE       = 10;
TAIL_ROOM    = 29;         // bottom plate to the base; the base window gives 4 mm more
TAIL         = 20;         // plunger past the bottom plate at rest: 11 mm of spring, then 9 mm of slotted end
SOL_HOLE_X   = 5.75;       // the solenoid's M3 holes, measured on the real part: 11.5 mm apart across the back face
SOL_HOLE_Z   = [7.7, 21.5]; // and 13.8 apart along it: 7.3 and 21.1 from the push-rod end of a 26.6 mm frame,
                           // given here from the top of the drawing's 27 mm frame
SLOT_TRAVEL  = 1;          // spine slots run +/-1 mm along z, since the ledges set the height
SLOT_W       = 4.0;        // and are 4 mm wide: +/-0.5 mm across for an M3 screw

// ---------- stylus stack ----------
SO_AF      = 5.5;   // standoff across flats
SO_LEN     = 18;
ROD_IN     = 15.9;  // push rod past the top plate with the plunger pushed fully in, measured
WASHER     = [9, 3.4, 1.0];   // printed washers for the arm screws: outside, hole, thickness
STOP_H     = 6;     // printed stop sleeve round the push rod: the joining nut lands on it at rest.
STOP_D     = 5.4;   // It goes in the table's 5.8 hex tube. The push rod is threaded only 4 mm
STOP_HOLE  = 3.4;   // from its tip, so a stop nut can't sit low enough; the sleeve needs no thread
NUT_AF     = 5.5;
NUT_T      = 2.4;

// ---------- paper and die ----------
PAPER   = 0.25;     // 65 lb cover is about 0.23 mm; measure each stock
GAP     = 1.0;      // only sets the frame's stack height (SO_TOP_REST); kept so the printed frame doesn't change
DOT_H   = 0.5;
TIP_TOP = GAP - PAPER + DOT_H;  // stylus tip at the end of the stroke

// ---------- printed geometry ----------
HEX_AF      = 5.8;  // guide bore; 5.7 to 6.0 depending on fit
NUT_BORE    = 6.9;  // round bore above the hex, where the lock nut travels
STYLUS_HOLE = 2.3;  // the printed stylus rises through the skin to the paper. It is coaxial with the hex tube, so it holds the stylus on the die: about 0.3 mm of play each side
SKIN        = 1.2;  // table skin round the die hole
TABLE_T     = 4.5;  // thick enough to sink an M3 socket head below the paper
DECK_T      = 3;
WALL        = 4;  // 4 so the table nut channels leave 1.6 mm outside them
SPINE_T     = 4;
SIDE_CLR    = 0.5;  // 23 mm pocket for a 22 mm frame
BOSS_D      = 11;
FENCE_X     = 20;   // fence to punch axis
TOWER_X2    = 32;
TOWER_Y     = 11;   // tower and fence run y -11 .. 11
ARM_Z0      = 5;
ARM_T       = 10;
ARM_W       = 18;
ARM_SCREW_L = 20;   // M3 x 20 socket heads with printed washers, into captive nuts in the tower
NUT_CLR     = 0.3;  // nut slot: across flats and height over the nut's own
NUT_CEIL    = -1.4; // nut slot ceiling: 6.4 mm of tower above it takes the screw's pull
NOSE_D      = 8;
TABLE_SCREW_L = 8;  // M3 x 8 socket heads; the holes also take M3 x 10
SIDE_DROP   = 4;    // the side slopes start 3 mm under the deck, so the table nuts sit in solid plastic
BASE_T      = 4;
CB_DEPTH    = 3.2;  // counterbore for M3 socket heads (3 mm tall)
CB_D        = 7.4;  // a 5.5 mm head with room to move +/-0.6 mm with the table
TABLE_HOLE  = 4.2;  // oversize: the table slides +/-0.6 mm to line the guide up with the plunger
SLOT_HALF   = 7;    // the boss slot in the deck is 14 mm wide
SLOT_BACK   = 7;    // and runs from the front to 7 mm behind the stylus axis
DECK_SLOPE  = 55;   // degrees: the slopes under the deck, steeper than the ~51 a layer can creep out
LEDGE_W     = 2;    // ledges reach in under the bottom plate's side edges
LIP_IN      = 8.5;  // lips reach 2.5 mm over the top plate's side edges
LIP_Y       = [-12.5, -6];
LIP_H       = 4;
LIP_GAP     = 0.2;  // over the drawing's 27 mm frame at the wall; 0.7 mm over the plate's edge
FRONT_EXT   = 0;    // side walls end at the solenoid's front face

// ---------- derived ----------
// The stylus stack is laid out for the longest body; a shorter one sits lower
// and its stylus screws further out of the standoff (6 mm at 28, 9 mm at 25).
SO_TOP_REST = TIP_TOP - 6 - STROKE;   // standoff top at rest with a 28 mm body
SOL_TOP_NOM = SO_TOP_REST - SO_LEN;
LEDGE_TOP   = SOL_TOP_NOM - L_MAX;    // the bottom plate sits here whatever the length
SOL_BOT     = LEDGE_TOP;
SOL_TOP     = SOL_BOT + SOL_LEN;      // previews
STYLUS_OUT  = TIP_TOP - STROKE - (SOL_TOP + SO_LEN);
BOSS_BOT    = SOL_TOP_NOM + 2;
FRAME_TOP   = LEDGE_TOP + DRAWING_LEN;   // the drawing's top plate: the frame is built around it
LIP_Z0      = FRAME_TOP + LIP_GAP;
DECK_TOP    = -TABLE_T;
DECK_BOT    = DECK_TOP - DECK_T;
TNUT_CEIL   = DECK_BOT + 1;   // table nut slots: ceiling 1 mm up into the deck, 2 mm of deck over it
BASE_TOP    = LEDGE_TOP - TAIL_ROOM;
NOSE_Z      = 0.4;                    // arm nose face above the table: 0.15 mm over 0.25 mm paper; a 4.6 mm nose
FACE_Y      = AXIS_TO_FACE;
FRONT_Y     = FACE_Y - SOL_D;
WALL_Y0     = FRONT_Y - FRONT_EXT;
SPINE_Y2    = FACE_Y + SPINE_T;
SIDE_IN     = SOL_W/2 + SIDE_CLR;
SIDE_OUT    = SIDE_IN + WALL;
WING        = TOWER_X2 - SIDE_OUT;
BASE_X0     = -32;
BASE_X1     = TOWER_X2 + 6;
BASE_Y0     = FRONT_Y - 12;

TABLE_X0 = -36;
TABLE_Y  = 28;
TABLE_SCREWS = [[-11, 1], [-11, 13], [11, 1], [11, 13]];   // behind the deck's front edge
ARM_SCREWS   = [[26, -5], [26, 5]];
BENCH_HOLES  = [[-27, BASE_Y0 + 4.5], [-27, SPINE_Y2 - 4], [TOWER_X2 + 1, BASE_Y0 + 4.5], [TOWER_X2 + 1, SPINE_Y2 - 4]];

function hexd(af) = af / cos(30);   // circumscribed diameter for a $fn = 6 cylinder

// Stepped bridge (from pc-case's joinery.scad), for a recess that opens onto the print bed with a
// smaller hole carrying on through its ceiling, such as a counterbore. Bridged straight, every line
// that crosses the hole ends in mid-air and hangs down into it. Instead, the first layer over the
// recess leaves a slot as wide as the hole right across the recess (its lines run along the slot and
// land on the recess wall at both ends), and the next leaves only the hole's own square, bridged
// across the slot. The round hole starts on top of that. Local frame: the ceiling at z = 0, the hole
// going +z, the slot along x. `w`: the hole's width. children(): the recess, reaching past z = 0.
// SUBTRACTIVE.
STEP_H = 0.2;   // one print layer
module bridge_steps(w, h = STEP_H) {   // h: step height, one print layer
    intersection() {
        translate([0, 0, h/2]) cube([1000, w, h + 0.02], center = true);
        children();
    }
    translate([0, 0, 1.5*h]) cube([w, w, h + 0.02], center = true);
}

// Extrude a (y, z) polygon along +x, starting at x0.
module yz_extrude(pts, x0, len) {
    multmatrix([[0, 0, 1, x0], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]])
        linear_extrude(height = len) polygon(pts);
}
// Extrude an (x, z) polygon along +y, starting at y0.
module xz_extrude(pts, y0, len) {
    multmatrix([[1, 0, 0, 0], [0, 0, 1, y0], [0, 1, 0, 0], [0, 0, 0, 1]])
        linear_extrude(height = len) polygon(pts);
}
// Window with a 45 degree peak, so it prints in a vertical wall without support.
function arch(a0, a1, z0, z1) = let (h = (a1 - a0) / 2)
    [[a0, z0], [a1, z0], [a1, z1 - h], [(a0 + a1) / 2, z1], [a0, z1 - h]];

// A captive nut's slot, flats facing y, from the hole's axis out along +x for `len`. Its ceiling
// is at z = 0, where the nut bears; `up` raises it, for bridge_steps. SUBTRACTIVE.
module nut_slot(af, t, len, up = 0) hull() for (x = [0, len])
    translate([x, 0, -t - NUT_CLR - 0.1]) cylinder(d = hexd(af + NUT_CLR), h = t + NUT_CLR + 0.1 + up, $fn = 6);
// The slot, with its ceiling stepped round a `hole` that carries on up through it. The slot
// opens at its outer end, so the ceiling bridges across it. SUBTRACTIVE.
module captive_nut(af, t, hole, len) {
    nut_slot(af, t, len);
    rotate([0, 0, 90]) bridge_steps(hole) rotate([0, 0, -90]) nut_slot(af, t, len, up = 1);
}

// ================================================================ frame
module frame() {
    difference() {
        union() {
            // base, with windows wherever nothing stands on it
            translate([BASE_X0, BASE_Y0, BASE_TOP - BASE_T]) cube([BASE_X1 - BASE_X0, SPINE_Y2 - BASE_Y0, BASE_T]);
            // side walls locate the solenoid in x
            for (x0 = [-SIDE_OUT, SIDE_IN])
                translate([x0, WALL_Y0, BASE_TOP]) cube([WALL, FACE_Y - WALL_Y0, DECK_BOT - BASE_TOP]);
            // spine: the back datum; the solenoid's back face rests against it
            translate([-SIDE_OUT, FACE_Y, BASE_TOP]) cube([2*SIDE_OUT, SPINE_T, DECK_TOP - BASE_TOP]);
            // deck over the solenoid carries the table; it bridges the side walls when printed upright
            translate([-SIDE_OUT, FRONT_Y, DECK_BOT]) cube([2*SIDE_OUT, SPINE_Y2 - FRONT_Y, DECK_T]);
            // wing under the tower, on a 45 degree gusset across its full width: no bridge under it
            translate([SIDE_OUT - 0.01, -TOWER_Y, DECK_BOT]) cube([WING + 0.01, 2*TOWER_Y, DECK_T]);
            hull() {
                translate([SIDE_OUT - 0.01, -TOWER_Y, DECK_BOT - WING]) cube([0.01, 2*TOWER_Y, WING]);
                translate([SIDE_OUT, -TOWER_Y, DECK_BOT - 0.01]) cube([WING, 2*TOWER_Y, 0.01]);
            }
            // a slope under the deck behind the boss slot, from the back wall to the slot's back edge
            yz_extrude([[FACE_Y + 0.01, DECK_BOT + 0.01], [FACE_Y + 0.01, DECK_BOT - (FACE_Y - SLOT_BACK)*tan(DECK_SLOPE)],
                        [SLOT_BACK, DECK_BOT + 0.01]], -SIDE_IN - 0.01, 2*SIDE_IN + 0.02);
            // tower: its inner face is the paper fence, its top carries the arm
            translate([FENCE_X, -TOWER_Y, DECK_TOP]) cube([TOWER_X2 - FENCE_X, 2*TOWER_Y, ARM_Z0 - DECK_TOP]);
            for (s = [-1, 1]) {
                // ledges under the bottom plate's side edges take the strike reaction
                mirror([s < 0 ? 1 : 0, 0, 0])
                    xz_extrude([[SIDE_IN + 0.01, LEDGE_TOP], [SIDE_IN - LEDGE_W, LEDGE_TOP],
                                [SIDE_IN - LEDGE_W, LEDGE_TOP - 0.4], [SIDE_IN + 0.01, LEDGE_TOP - 0.4 - LEDGE_W]],
                               FRONT_Y, FACE_Y - FRONT_Y);
                // small lips over the top plate's front corners stop it jumping; 45 degree undersides
                mirror([s < 0 ? 1 : 0, 0, 0])
                    xz_extrude([[SIDE_IN + 0.01, LIP_Z0], [SIDE_IN + 0.01, LIP_Z0 + LIP_H], [LIP_IN, LIP_Z0 + LIP_H],
                                [LIP_IN, LIP_Z0 + SIDE_IN - LIP_IN]],
                               LIP_Y[0], LIP_Y[1] - LIP_Y[0]);
                // a block under the deck along each side wall, out to the boss slot, so the deck
                // beside the slot prints on it instead of hanging over the solenoid pocket. It holds
                // the front table nuts; its underside slopes up to the wall
                mirror([s < 0 ? 1 : 0, 0, 0])
                    xz_extrude([[SIDE_IN + 0.01, DECK_BOT + 0.01],
                                [SIDE_IN + 0.01, DECK_BOT - SIDE_DROP - (SIDE_IN - SLOT_HALF)*tan(DECK_SLOPE)],
                                [SLOT_HALF, DECK_BOT - SIDE_DROP], [SLOT_HALF, DECK_BOT + 0.01]],
                               FRONT_Y, FACE_Y - FRONT_Y);
            }
        }
        // slot for the guide boss, open to the front: the solenoid slides in with its stylus
        // already fitted. Square at the back, so the deck behind it bridges straight across
        translate([-SLOT_HALF, FRONT_Y - 1, DECK_BOT - 1]) cube([2*SLOT_HALF, SLOT_BACK - FRONT_Y + 1, DECK_T + 2]);
        // table screws: clearance holes down through captive M3 nuts. The front nuts slide in
        // from the boss slot and the back ones from the back face, clear of the wing. Every
        // slot is short: PrusaSlicer flags the bridge over a long one (floating bridge anchors)
        for (p = TABLE_SCREWS) translate([p[0], p[1], 0]) {
            translate([0, 0, TNUT_CEIL - 8]) cylinder(d = 3.4, h = DECK_TOP - TNUT_CEIL + 9);
            translate([0, 0, TNUT_CEIL]) rotate([0, 0, table_nut_dir(p)])
                captive_nut(NUT_AF, NUT_T, 3.4, p[1] < SLOT_BACK ? abs(p[0]) - SLOT_HALF + 1 : SPINE_Y2 + 1 - p[1]);
        }
        // arm screws: clearance holes down through captive M3 nuts, which slide in from the
        // tower's outer face. Flats face y, so a nut seats on the slot's pointed end, centred
        // under its hole. The slot is open at the outer face, so its ceiling bridges across y,
        // stepped round the screw hole
        for (p = ARM_SCREWS) translate([p[0], p[1], 0]) {
            translate([0, 0, NUT_CEIL - 8.6]) cylinder(d = 3.4, h = ARM_Z0 - NUT_CEIL + 9.6);
            translate([0, 0, NUT_CEIL]) captive_nut(NUT_AF, NUT_T, 3.4, TOWER_X2 + 1 - p[0]);
        }
        // slots for the two M3 x 6 screws into the solenoid's own threaded holes; both
        // diagonals, since the drawing shows one pair but not which way round it will face
        for (x = [-SOL_HOLE_X, SOL_HOLE_X], hz = SOL_HOLE_Z)
            hull() for (dz = [-SLOT_TRAVEL, SLOT_TRAVEL])
                translate([x, FACE_Y - 1, FRAME_TOP - hz + dz]) rotate([-90, 0, 0]) cylinder(d = SLOT_W, h = SPINE_T + 2);
        // side windows: wires out, plastic saved; walls stay solid where the ledges, lips and gussets attach
        yz_extrude(arch(-9, 9, BASE_TOP + 4, LEDGE_TOP - 3.5), -SIDE_OUT - 1, 2*SIDE_OUT + 2);
        yz_extrude(arch(-9, 9, LEDGE_TOP + 2, LIP_Z0 - 1.6), -SIDE_OUT - 1, 2*SIDE_OUT + 2);
        // back window under the solenoid: reach the plunger tail to push it up when lining things up
        xz_extrude(arch(-9, 9, BASE_TOP + 4, LEDGE_TOP - 4), FACE_Y - 1, SPINE_T + 2);
        // base windows: under the plunger (open to the front, so a long tail slides in with the
        // body) and either side, leaving the corners for bench screws
        for (w = [[-SIDE_IN, SIDE_IN, BASE_Y0 - 1, FACE_Y], [BASE_X0 + 4, -SIDE_OUT - 4, BASE_Y0 + 9, SPINE_Y2 - 8.5],
                  [SIDE_OUT + 4, BASE_X1 - 4, BASE_Y0 + 9, SPINE_Y2 - 8.5]])
            translate([w[0], w[2], BASE_TOP - BASE_T - 1]) cube([w[1] - w[0], w[3] - w[2], BASE_T + 2]);
        // bench screws
        for (p = BENCH_HOLES) translate([p[0], p[1], BASE_TOP - BASE_T - 1]) cylinder(d = 4.5, h = BASE_T + 2);
    }
}

// ================================================================ fence shims
// Lay one against the fence to move the paper 2.5 / 5 / 10 mm (one dot row,
// two dot rows, one braille line) away from it.
SHIMS = [2.5, 5, 10];
module washers() for (k = [0:2]) translate([k*12, 0, 0]) difference() {          // three, one spare
    cylinder(d = WASHER[0], h = WASHER[2]); translate([0, 0, -1]) cylinder(d = WASHER[1], h = WASHER[2] + 2); }
module shims() {
    for (k = [0:len(SHIMS) - 1]) translate([k*14, 0, 0]) cube([SHIMS[k], 40, 2]);   // side by side, 14 mm apart
}


// ================================================================ version 024 parts
// ---------- stylus: an M3 x 16 socket head screw, head down, tip filed to 1.5 mm ----------
STY_L     = 16;     // shank length under the head
STY_FILE  = 0.3;    // what filing the dome takes off the tip
STY_TIP_D = 1.5;    // the filed tip: a braille dot is about 1.5 mm across
STY_TIP_L = 1.5;    // how far up the shank the filing goes
HEAD_D    = 5.5;
HEAD_H    = 3.0;
SHIMS24   = [1.0, 1.0];   // printed rings under the stylus head: each raises the tip 1 mm

// ---------- coupler: rides loose in the table's hex tube, holds the rod nut; the stylus sits in it ----------
TUBE_AF   = 9.2;    // the table's hex tube
CP_AF     = 8.4;    // one size, loose in the tube: the guide in the table now holds the stylus in line,
                    // so the coupler only has to keep from turning
CP_FLOOR  = 1.2;    // under the rod nut, with a 3.4 hole the push rod passes through
CP_SLOT_H = NUT_T + NUT_CLR + 0.1;   // side slot for the rod nut, entered from the +x corner
CP_MID    = 1.0;    // between the nut and the stylus head, with a 3.4 hole
CP_PK_D   = 5.9;    // pocket for the stylus head, open at the top: the screw drops in head first
CP_PK_H   = HEAD_H;
CP_LEN    = CP_FLOOR + CP_SLOT_H + CP_MID + CP_PK_H;
CP_P      = 0.5;    // the rod's tip above the nut. 0 to 1.0: at 1.0 it is level with the pocket floor.
                    // The build guide sets it one turn (0.5) back from level. Each turn changes it by 0.5.
CP_SHIM   = 0;      // a shim under the head, in the previews
STOP2_H   = 3.5;    // stop sleeve over the push rod, under the coupler (unchanged since 022)

function rod_top(lift) = SOL_TOP + ROD_IN - STROKE + lift;
function nut_top(lift) = rod_top(lift) - CP_P;              // the strike pushes the nut up against the slot's ceiling
function cp_bot(lift)  = nut_top(lift) - CP_SLOT_H - CP_FLOOR;
function pk_floor(lift) = cp_bot(lift) + CP_FLOOR + CP_SLOT_H + CP_MID;
function head_top(lift) = pk_floor(lift) + CP_SHIM + HEAD_H;
function tip(lift)     = head_top(lift) + STY_L - STY_FILE;
REST_LIFT = SOL_TOP + STOP2_H - cp_bot(0);
TIP_FULL  = tip(STROKE);

module coupler24(af = CP_AF) {
    ceil_z = CP_FLOOR + CP_SLOT_H;
    difference() {
        cylinder(d = hexd(af), h = CP_LEN, $fn = 6);
        translate([0, 0, -1]) cylinder(d = 3.4, h = CP_LEN);                         // the push rod
        translate([0, 0, -0.01]) cylinder(d1 = 4.2, d2 = 3.4, h = 0.4);              // lead-in for the rod
        translate([0, 0, ceil_z]) captive_nut(NUT_AF, NUT_T, 3.4, af);               // rod nut, in from the side
        translate([0, 0, ceil_z + CP_MID]) cylinder(d = CP_PK_D, h = CP_PK_H + 1);   // the stylus head's pocket
        translate([0, 0, CP_LEN - 0.6]) cylinder(d1 = CP_PK_D, d2 = CP_PK_D + 1.2, h = 0.61);   // its lead-in
    }
}

// ---------- stylus guide: lifts out of the table, so the stylus can come out the top ----------
// A cone sits in a matching seat in the table's skin, so the guide centres itself each time it
// goes back. Its tube keeps the stylus shank in its bore all the way down to the stroke's rest.
GD_FITS  = [3.2, 3.3, 3.4];  // bore sizes, for the 3 mm shank: printed holes come out about 0.2 small
GD_BORE  = 3.3;              // the one in the previews
SEAT_D   = 8.8;              // the seat in the table: 8.8 at the paper to 6.8 at the skin's underside
SEAT_D2  = 6.8;
GD_D     = SEAT_D - 0.2;     // the guide's cone is 0.2 smaller, so it sits about 0.1 under the paper
GD_TUBE  = 6.0;              // tube under the cone, down inside the hex tube
GD_BOT   = -9;               // the tube's bottom. The stylus tip is above it at rest, and the coupler's
                             // top stays below it at full stroke
CONE_K   = (SEAT_D - SEAT_D2) / SKIN;   // diameter lost per mm of depth
GD_TOP   = -(SEAT_D - GD_D)/CONE_K + 0.03;   // where that leaves its top, 0.03 up so the model shows play
GD_CONE_H = (GD_D - GD_TUBE) / CONE_K;
module guide24(bore = GD_BORE, marks = 0) {
    // modelled in place: top at GD_TOP
    difference() {
        union() {
            translate([0, 0, GD_TOP - GD_CONE_H]) cylinder(d1 = GD_TUBE, d2 = GD_D, h = GD_CONE_H);
            translate([0, 0, GD_BOT]) cylinder(d = GD_TUBE, h = GD_TOP - GD_CONE_H - GD_BOT + 0.01);
        }
        translate([0, 0, GD_BOT - 1]) cylinder(d = bore, h = GD_TOP - GD_BOT + 2);
        translate([0, 0, GD_BOT - 0.01]) cylinder(d1 = bore + 1.4, d2 = bore, h = 0.7);   // the tip finds its way in from below
        translate([0, 0, GD_TOP - 0.3]) cylinder(d1 = bore, d2 = bore + 0.6, h = 0.31);  // rounded at the paper
        translate([GD_D/2, 0, GD_TOP]) cube([1.6, 1.2, 1.2], center = true);           // a notch to lift it out with a fingernail
        // size marks: one, two or three grooves round the tube's bottom
        if (marks > 0) for (k = [1:marks]) translate([0, 0, GD_BOT + 0.8*k + 0.4]) difference() {
            cylinder(d = GD_TUBE + 1, h = 0.4); translate([0, 0, -1]) cylinder(d = GD_TUBE - 0.6, h = 3); }
    }
}

// ---------- table: holds the paper, guides the coupler, seats the stylus guide ----------
TABLE22_X0 = -21;
TABLE22_Y  = 17;
BOSS22_D   = 12.6;
module table24() {
    difference() {
        union() {
            translate([TABLE22_X0, -TABLE22_Y, -TABLE_T]) cube([FENCE_X - 0.5 - TABLE22_X0, 2*TABLE22_Y, TABLE_T]);
            translate([0, 0, BOSS_BOT]) cylinder(d = BOSS22_D, h = -TABLE_T - BOSS_BOT + 0.01);
        }
        // hex tube for the coupler, straight up to the skin: the coupler can't turn
        translate([0, 0, BOSS_BOT - 1]) cylinder(d = hexd(TUBE_AF), h = -SKIN - BOSS_BOT + 1, $fn = 6);
        translate([0, 0, BOSS_BOT - 0.01]) cylinder(d1 = hexd(TUBE_AF) + 1.4, d2 = hexd(TUBE_AF), h = 0.7, $fn = 6);
        // the guide's seat through the skin
        translate([0, 0, -SKIN - 0.01]) cylinder(d1 = SEAT_D2, d2 = SEAT_D, h = SKIN + 0.02);
        translate([0, 0, -SKIN - 1]) cylinder(d = SEAT_D2, h = 1.02);
        // counterbored, oversize screw holes, heads below the paper; stepped bridges over the counterbores
        for (p = TABLE_SCREWS) translate([p[0], p[1], 0]) {
            translate([0, 0, -TABLE_T - 1]) cylinder(d = TABLE_HOLE, h = TABLE_T + 2);
            translate([0, 0, -CB_DEPTH]) cylinder(d = CB_D, h = CB_DEPTH + 1);
            translate([0, 0, -CB_DEPTH]) mirror([0, 0, 1]) bridge_steps(TABLE_HOLE) cylinder(d = CB_D, h = 2, center = true);
        }
        // spacing ticks along y: 2.5 mm dot pitch and 6.0 mm cell pitch, zero on the axis
        for (i = [-6:6]) translate([TABLE22_X0 + 1, 2.5*i - 0.25, -0.4]) cube([4, 0.5, 1]);
        for (j = [-2:2]) translate([TABLE22_X0 + 6, 6*j - 0.3, -0.4]) cube([j == 0 ? 8 : 4, 0.6, 1]);
        under_label("24", [TABLE22_X0 + 9, -TABLE22_Y + 6], -TABLE_T);
    }
}
// Text cut 0.6 mm into a downward face, reading the right way round from below
module under_label(s, xy, z) translate([xy[0], xy[1], z - 0.01]) mirror([1, 0, 0])
    linear_extrude(height = 0.61) text(s, size = 4, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");

// ---------- die: the hex socket in the head of an M3 x 16 socket head screw, head down ----------
// The screw goes up through a nut held in the arm's underside, and a second nut on top of the arm
// locks it. Steel nuts don't shake loose the way the printed die bolt's thread did.
DIE_L      = 16;
DIE_FACE_Z = PAPER;        // the head's underside sits on the paper
SOCKET_AF  = 2.5;          // the hex socket in an M3 socket head
SOCKET_T   = 1.3;          // its depth, at least (ISO 4762)
ARM_NUT_H  = NUT_T + 0.2;  // the nut pocket in the arm's underside
module die_screw() translate([0, 0, DIE_FACE_Z]) {
    difference() {
        cylinder(d = HEAD_D, h = HEAD_H);
        translate([0, 0, -0.01]) cylinder(d = hexd(SOCKET_AF), h = SOCKET_T + 0.01, $fn = 6);
    }
    translate([0, 0, HEAD_H]) cylinder(d = 3, h = DIE_L);
}
module die_nuts() {
    translate([0, 0, ARM_Z0]) hexnut();            // in the arm's pocket
    translate([0, 0, ARM_Z0 + ARM_T]) hexnut();    // the lock nut on top
}

// ---------- die arm ----------
module arm24() {
    difference() {
        hull() {   // rounded over the die, square at the tower
            translate([0, 0, ARM_Z0]) cylinder(d = ARM_W, h = ARM_T);
            translate([TOWER_X2 - 1, -ARM_W/2, ARM_Z0]) cube([1, ARM_W, ARM_T]);
        }
        translate([0, 0, ARM_Z0 - 1]) cylinder(d = 3.4, h = ARM_T + 2);    // the die screw
        // its nut, pushed up into a pocket in the underside. The arm prints top down, so the pocket
        // opens upward on the printer and nothing bridges
        translate([0, 0, ARM_Z0 - 0.01]) cylinder(d = hexd(NUT_AF + NUT_CLR), h = ARM_NUT_H + 0.01, $fn = 6);
        // oversize holes: slide the arm +/-1.1 mm to centre the die on the stylus
        for (p = ARM_SCREWS) translate([p[0], p[1], ARM_Z0 - 1]) cylinder(d = 5.2, h = ARM_T + 2);
    }
}

module sleeves() for (k = [0, 1]) translate([k*9, 0, 0]) difference() {   // two, one spare
    cylinder(d = STOP_D, h = STOP2_H); translate([0, 0, -1]) cylinder(d = STOP_HOLE, h = STOP2_H + 2); }
module stylus_shim(t) difference() { cylinder(d = 5.4, h = t); translate([0, 0, -1]) cylinder(d = 3.5, h = t + 2); }

// Version 024's small parts: two couplers (one spare), three guides (3.2, 3.3, 3.4 bores,
// marked by 1, 2 or 3 grooves) and the two shims. Guides print cone down.
module small_parts() {
    for (k = [0:1]) translate([k*12, 0, 0]) coupler24();
    for (k = [0:2]) translate([k*12, 13, 0]) translate([0, 0, GD_TOP]) mirror([0, 0, 1]) guide24(GD_FITS[k], k + 1);
    for (k = [0:1]) translate([27, k*7, 0]) stylus_shim(SHIMS24[k]);
}

// ================================================================ hardware (for previews)
module hexnut() difference() { cylinder(d = hexd(NUT_AF), h = NUT_T, $fn = 6); translate([0, 0, -1]) cylinder(d = 2.5, h = NUT_T + 2); }
// The stylus screw, its last 1.5 mm filed to 1.5 mm across and domed
module stylus_screw(lift = 0) {
    ht = head_top(lift);
    t  = tip(lift);
    translate([0, 0, ht - HEAD_H]) difference() { cylinder(d = HEAD_D, h = HEAD_H); translate([0, 0, -0.01]) cylinder(d = 2.9, h = 1.5, $fn = 6); }
    translate([0, 0, ht]) cylinder(d = 3, h = t - STY_TIP_L - 0.5 - ht);
    translate([0, 0, t - STY_TIP_L - 0.5]) cylinder(d1 = 3, d2 = STY_TIP_D, h = 0.5);
    translate([0, 0, t - STY_TIP_L]) cylinder(d = STY_TIP_D, h = STY_TIP_L - STY_TIP_D/2);
    translate([0, 0, t - STY_TIP_D/2]) intersection() { sphere(d = STY_TIP_D); cylinder(d = STY_TIP_D, h = 1); }
}
module rod_nut(lift = 0) translate([0, 0, nut_top(lift) - NUT_T]) hexnut();
module coupler_stack(lift = 0) {   // coupler with its rod nut and the stylus screw sitting in it
    translate([0, 0, cp_bot(lift)]) coupler24(); rod_nut(lift); stylus_screw(lift);
    if (CP_SHIM > 0) translate([0, 0, pk_floor(lift)]) stylus_shim(CP_SHIM);
}
module stop_sleeve() translate([0, 0, SOL_TOP]) difference() {
    cylinder(d = STOP_D, h = STOP2_H); translate([0, 0, -1]) cylinder(d = STOP_HOLE, h = STOP2_H + 2); }
// ================================================================ hardware (for previews)
module sol_frame() {   // steel box: plates at the back and front, end plates top and bottom, coil open at the sides
    for (y0 = [FACE_Y - PLATE_T, FRONT_Y])
        difference() {
            translate([-SOL_W/2, y0, SOL_BOT]) cube([SOL_W, PLATE_T, SOL_LEN]);
            for (k = [0, 1])   // M3 holes on one diagonal, as drawn
                translate([(2*k - 1)*SOL_HOLE_X, y0 - 1, SOL_TOP - SOL_HOLE_Z[k]]) rotate([-90, 0, 0]) cylinder(d = 3, h = PLATE_T + 2);
        }
    difference() {
        union() {
            translate([-SOL_W/2, FRONT_Y, SOL_TOP - PLATE_T]) cube([SOL_W, SOL_D, PLATE_T]);
            translate([-SOL_W/2, FRONT_Y, SOL_BOT]) cube([SOL_W, SOL_D, PLATE_T]);
        }
        translate([0, 0, SOL_TOP - PLATE_T - 1]) cylinder(d = 3.4, h = PLATE_T + 2);   // push rod
        translate([0, 0, SOL_BOT - 1]) cylinder(d = 8, h = PLATE_T + 2);              // plunger
    }
}
module sol_coil() {
    difference() {
        translate([0, 0, SOL_BOT + PLATE_T]) cylinder(d = 19, h = SOL_LEN - 2*PLATE_T);
        translate([0, 0, SOL_BOT]) cylinder(d = 8, h = SOL_LEN - PLATE_T - POLE);   // plunger bore
        translate([0, 0, SOL_BOT]) cylinder(d = 3.4, h = SOL_LEN + 1);              // push rod hole in the pole
    }
}
// At rest the plunger face sits one stroke below the pole piece; energised, it closes that gap.
// Below the frame: a spring to a washer 11 mm down, then the slotted end, 20 mm in all.
POLE = 3;
module plunger(lift = 0) translate([0, 0, lift]) {
    face = SOL_TOP - PLATE_T - POLE - STROKE;
    translate([0, 0, SOL_BOT - TAIL]) cylinder(d = 7.5, h = face - (SOL_BOT - TAIL));
    translate([0, 0, SOL_BOT - 11 - 1]) cylinder(d = 11, h = 1);                    // washer and e-clip
    translate([0, 0, face]) cylinder(d = 3, h = SOL_TOP + ROD_IN - STROKE - face);   // push rod through the pole
}
module spring(lift = 0) {   // the return spring between the bottom plate and the washer
    top = SOL_BOT;
    bot = SOL_BOT - 11 + lift;
    turns = 5;
    for (i = [0:turns*8 - 1]) hull() for (j = [i, i + 1])
        translate([4.5*cos(j*45), 4.5*sin(j*45), bot + (top - bot)*j/(turns*8)]) sphere(d = 0.8, $fn = 6);
}
// M3 x 6 socket head screws and washers through the back wall into the solenoid's holes
module back_screws() for (k = [0, 1]) translate([(2*k - 1)*SOL_HOLE_X, 0, FRAME_TOP - SOL_HOLE_Z[k]]) {
    translate([0, SPINE_Y2 + 0.5 - 6, 0]) rotate([-90, 0, 0]) cylinder(d = 3, h = 6);     // shank
    translate([0, SPINE_Y2, 0]) rotate([-90, 0, 0]) cylinder(d = 7, h = 0.5);           // washer
    translate([0, SPINE_Y2 + 0.5, 0]) rotate([-90, 0, 0]) cylinder(d = 5.5, h = 3);      // head
}
// The moving die and the nuts on the push rod. Names kept from the standoff layout, for the viewer.
// Which way each table nut's slot runs: front ones in toward the boss slot, back ones out the back
function table_nut_dir(p) = p[1] < SLOT_BACK ? (p[0] > 0 ? 180 : 0) : 90;
// M3 x 8 socket heads through the table into captive nuts under the deck
module table_screws() for (p = TABLE_SCREWS) translate([p[0], p[1], 0]) {
    translate([0, 0, -CB_DEPTH - TABLE_SCREW_L]) cylinder(d = 3, h = TABLE_SCREW_L);
    translate([0, 0, -CB_DEPTH]) cylinder(d = 5.5, h = 3);
    translate([0, 0, TNUT_CEIL - NUT_T]) rotate([0, 0, table_nut_dir(p)]) difference() {
        cylinder(d = hexd(NUT_AF), h = NUT_T, $fn = 6);
        translate([0, 0, -1]) cylinder(d = 2.5, h = NUT_T + 2);
    }
}
// M3 x 20 socket head screws and washers through the arm into the captive nuts
module arm_screws() for (p = ARM_SCREWS) translate([p[0], p[1], 0]) {
    top = ARM_Z0 + ARM_T;
    translate([0, 0, top + WASHER[2] - ARM_SCREW_L]) cylinder(d = 3, h = ARM_SCREW_L);  // shank
    translate([0, 0, top]) cylinder(d = WASHER[0], h = WASHER[2]);                 // printed washer
    translate([0, 0, top + WASHER[2]]) cylinder(d = 5.5, h = 3);                   // head
    translate([0, 0, NUT_CEIL - NUT_T]) difference() {                            // captive nut
        cylinder(d = hexd(NUT_AF), h = NUT_T, $fn = 6);
        translate([0, 0, -1]) cylinder(d = 2.5, h = NUT_T + 2);
    }
}
module paper() translate([-21, -TABLE22_Y, 0]) cube([FENCE_X + 21, 2*TABLE22_Y, PAPER]);

// ================================================================ assembly
module assembly(lift = REST_LIFT + STROKE_POS*(STROKE - REST_LIFT)) {
    color("SteelBlue")        frame();
    color("LightSteelBlue")   table24();
    color("Orange")           guide24();
    color("SteelBlue")        arm24();
    color("Silver")           die_screw();
    color("Silver")           die_nuts();
    color("DimGray")          sol_frame();
    color("Chocolate")        sol_coil();
    color("Silver")           plunger(lift);
    color("Silver")           spring(lift);
    color("DarkGray")         back_screws();
    color("DarkGray")         arm_screws();
    color("DarkGray")         table_screws();
    color("Goldenrod")        stop_sleeve();
    color("Gold")             translate([0, 0, cp_bot(lift)]) coupler24();
    color("Silver")           rod_nut(lift);
    color("Gainsboro")        stylus_screw(lift);
    color("White", 0.9)       paper();
}

// print orientation
if (PART == "frame_print")   frame();
if (PART == "table_print")   rotate([180, 0, 0]) table24();
if (PART == "arm_print")     translate([0, 0, ARM_Z0 + ARM_T]) rotate([180, 0, 0]) arm24();
if (PART == "small_parts")   small_parts();

if (PART == "assembly")   assembly();
if (PART == "section")    difference() { assembly(); translate([-100, -200, -200]) cube([300, 200, 400]); }
if (PART == "frame")      frame();
if (PART == "table")      table24();
if (PART == "arm")        arm24();
if (PART == "coupler")    coupler24();
if (PART == "guide")      guide24();
if (PART == "sleeves")    sleeves();
if (PART == "shims")      shims();
if (PART == "washers")    washers();

echo(str("v024: stroke ", STROKE - REST_LIFT, ", stylus tip at full stroke ", TIP_FULL, " (", TIP_FULL - PAPER, " over the paper, ",
         TIP_FULL - DIE_FACE_Z, " into the die socket, which is ", SOCKET_T, " deep), at rest ", tip(REST_LIFT), " (guide bottom ", GD_BOT, ")",
         ", coupler ", CP_LEN, " long, bottom at rest ", cp_bot(REST_LIFT), " (tube from ", BOSS_BOT, "), coupler top at full stroke ",
         cp_bot(STROKE) + CP_LEN, ", head top at full ", head_top(STROKE), ", rod thread in the nut and up ", NUT_T + CP_P,
         ", tip range at full for CP_P 0..1: ", TIP_FULL + CP_P, " to ", TIP_FULL + CP_P - 1,
         ", die screw shank past the lock nut ", DIE_FACE_Z + HEAD_H + DIE_L - (ARM_Z0 + ARM_T + NUT_T),
         ", guide cone ", GD_CONE_H, " tall"));
