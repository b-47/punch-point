// Punch Point three-punch head, version 001
//
// Replaces the single-punch test rig (concepts/test-rig, version 033). Three copies of the rig's
// punch stand in a row, as in concepts/six-punch-plan.md, design B: 24 mm apart along the line,
// each 2.5 mm further down the page, so one pin covers each dot row. A strip of paper slides along
// the line through the head.
//
// What changed from the rig, and why:
//   no adjustments = the rig had a jack screw for the pin, die clips in sizes for the gap, and a die
//             nudged into line by eye. Every one of them drifted or took trial and error. Here every
//             position comes from a printed face or a steel part, and nothing is turned to set it.
//   one frame = the deck that carries the pin guides, the bays that hold the solenoids and the roof
//             over the die bar are one print, on its back. The guide and the die of each punch lie
//             at the same height in the printer, so the printer lines them up, not the builder.
//   solenoid = its top plate stops against two ledges (the datum: plunger seated = tip 0.95 over
//             the paper face). A printed shim under it, picked once from its measured length,
//             fills the gap to the floor, so it can't move up or down. Two M3 x 6 through slots
//             hold it to the back plate and line it up across. No jack.
//   weight  = the deck is a 3 mm plate with a boss round each guide; the bays further forward have a
//             3 mm back plate with hollows behind it.
//   die bar = the three dies are the hex sockets of three M3 x 6 heads, in one printed bar. Each
//             screw goes up through the bar into a nut in a hex pocket and is tightened before the
//             bar goes in, with the hex key in its socket. The bar slides in from the front, under
//             the roof, onto two 45 degree ledges, and two M3 x 16 from the back pull it against the
//             back wall. A strike pushes it up 0.1 mm into the roof: plastic in compression, no
//             thread takes it. Nothing on it can turn, so nothing walks.
//   pins    = dropped in from the top through the roof, with the bar out.
// Unchanged from the rig: the pin (1.5 x 16 dowel), the coupler, the stop sleeve, the guides
// (version 032's, bores 1.5 to 1.65, now with the grip ribs on the guide: ribs in a hole that prints
// lying down come out ragged), the 7 mm stroke and the height chain at full stroke.
//
// Coordinates (mm): x along the line, y toward the back, z up. z 0 = the deck's top, which the
// paper lies on. Punch 1 is at x 0, y 0; punch k at x 24 (k-1), y -2.5 (k-1). The frame's back face
// is at y = BACK_Y and is the print bed.
PART = "assembly";  // assembly | exploded | section | frame | bar | coupler | guide | shim
                    // frame_print | bar_print | parts_print | none
STROKE_POS = 0;     // 0 = rest, 1 = end of stroke (assembly / section)
BAR_IN = 1;         // 1 = die bar home, 0 = pulled out to the front (assembly)
SOL_SHIFT = 0;      // solenoids pulled this far out to the front, with their couplers (slide-in checks)
SECTION_K = 0;      // section through this punch (0-based)
ONLY = "";          // assembly: only the part with this name (collision checks)
$fn = 48;

function hexd(af) = af / cos(30);

// ---------- punches ----------
N       = 3;
PITCH_X = 24;           // along the line: 4 cells
ROW_Y   = -2.5;         // each punch one dot row further down the page
function px(k) = PITCH_X * k;
function py(k) = ROW_Y * k;

// ---------- solenoid (JF-0826B, measured on the rig's) ----------
SOL_W      = 22;
SOL_D      = 25;
SOL_LEN    = 26.6;
FACE_Y     = 12.5;      // plunger axis to the back face
PLATE_T    = 2;
STROKE     = 10;
TAIL       = 20;
ROD_IN     = 15.9;      // push rod past the top plate, plunger fully in
SOL_HOLE_X = 5.75;
SOL_HOLE_DZ = [7.3, 21.1];   // M3 holes in the back face, down from the top face
POLE       = 3;

// ---------- hardware ----------
NUT_AF  = 5.5;
NUT_T   = 2.4;
NUT_CLR = 0.3;
HEAD_D  = 5.5;
HEAD_H  = 3.0;
SOCKET_AF = 2.5;
SOCKET_T  = 1.3;
PAPER   = 0.25;

// ---------- pin ----------
PIN_L = 16;
PIN_D = 1.5;

// ---------- coupler: the rig's (version 031 to 033), unchanged ----------
CP_FLOAT  = 0.25;
CP_SLACK  = 0.2;
CP_HEX    = NUT_AF + 2*CP_FLOAT;
CP_ROD_D  = 3 + 2*CP_FLOAT;
CP_FLOOR  = 2.0;
CP_SKIN   = 0.2;
CP_FLOAT_030 = 0.5;
CP_CAV_030   = hexd(NUT_AF) + 2*CP_FLOAT_030;
CP_R      = CP_CAV_030/2 + 1.2;
CP_HALF_W = 6.0;
CP_BOT    = -NUT_T - CP_FLOOR;
CL_D      = 3.4;
CL_Z      = 0.6 + CL_D/2 - 0.1;
CP_TOP    = CL_Z + CL_D/2 + 1.0;
CN_Y0     = -(CP_CAV_030/2 + 0.6);
CN_Y1     = CN_Y0 - (NUT_T + NUT_CLR);
CP_FRONT  = CN_Y1 - 5.0;
CL_L      = 16;
CP_BORE   = 2.0;
CP_BORE_Y = -(CP_BORE/2 - PIN_D/2) * sqrt(2);
CP_FUNNEL = 4.0;
CP_FIN_W  = 2.4;
CP_FIN_Y1 = FACE_Y - CP_FLOAT_030 - 0.5;
CP_FIN_TOP = 2.05;      // as on the rig, so the rig's coupler fits
STOP_D    = 6.4;
RUB_T     = 1.0;
RUB_D     = 7;
STOP_HOLE = 3.4;

// ---------- height chain ----------
TIP_TARGET = 0.95;      // pin tip at full stroke: 0.55 into the die's socket, as on the rig
ROD_FULL   = TIP_TARGET - PIN_L;
SOL_TOP    = ROD_FULL - ROD_IN;     // the top plate's face: stops against the ledges
SOL_BOT    = SOL_TOP - SOL_LEN;
STROKE_SET = 7;
STOP_H     = (ROD_FULL + CP_BOT) - SOL_TOP - STROKE_SET - RUB_T;
function rod_top(lift) = SOL_TOP + ROD_IN - STROKE + lift;
function cp_bot(lift)  = rod_top(lift) + CP_BOT;
function tip(lift)     = rod_top(lift) + PIN_L;
REST_LIFT = SOL_TOP + RUB_T + STOP_H - cp_bot(0);
CP_TOP_FULL = ROD_FULL + max(CP_TOP, CL_Z + HEAD_D/2);

// ---------- solenoid bay ----------
WALL_CLR = 0.3;         // the solenoid's sides to the walls; the back screws line it up across
WALL_T   = PITCH_X - SOL_W - 2*WALL_CLR;   // 1.4 between two bays
END_T    = 2.5;
X0       = -SOL_W/2 - WALL_CLR - END_T;
X1       = px(N - 1) + SOL_W/2 + WALL_CLR + END_T;
XL_IN    = -SOL_W/2 - WALL_CLR;
XR_IN    = px(N - 1) + SOL_W/2 + WALL_CLR;
BACK_T   = 3;           // plastic under each back screw's head: an M3 x 6 reaches 3 mm into the solenoid
BACK_Y   = FACE_Y + BACK_T;
function bf(k) = py(k) + FACE_Y;          // a bay's back face, where its solenoid's back sits
WALL_Y0  = py(N - 1) - SOL_D/2;           // the walls reach the front of the furthest-forward solenoid
ROOF_LEDGE_X = 7.5;     // the top-plate ledges, from here out to the walls: clear of the coupler
ROOF_LEDGE_T = 3;
FLOOR_X  = 6.0;         // the floor, from here out: clear of the plunger's washer (11 across)
FLOOR_T  = 4;
SHIMS    = [0.2, 0.4, 0.6];
SHIM_NOM = 0.4;         // for a 26.6 mm solenoid
SHIM_CLR = 0.05;        // left over, so it slides in
FLOOR_TOP = SOL_BOT - SHIM_NOM - SHIM_CLR;
SLOT_W   = 3.2;         // back screw slots: snug across, so they line the solenoid up with its guide
SLOT_H   = 4.0;         // and loose up and down, so the ledges, not the screws, set its height
// coupler ribs on each bay's back face
RIB_X0  = CP_FIN_W/2 + CP_FLOAT_030 + 0.3;
RIB_X1  = RIB_X0 + 2;
RIB_Z0  = ROD_FULL - STROKE_SET + CP_BOT - 0.5;
BASE_T  = 3;
Z_BASE  = SOL_BOT - TAIL + REST_LIFT - 1;   // 1 mm under the tail at rest
BASE_Y0 = -14;

// ---------- deck and pin guides (the rig's version 032 guide) ----------
GD_FITS  = [1.5, 1.55, 1.6, 1.65];
GD_BORE  = 1.6;
GD_BAND  = 3;
GD_RELIEF = 2.6;
GD_TUBE  = 6.0;
GD_TOPD  = 4.0;
GD_TOP   = -0.05;
GD_CONE_H = (GD_TUBE - GD_TOPD) / 2;
GD_BOT   = -8.25;       // the rig's: the guides it already has fit
TB_HOLE  = GD_TUBE + 0.4;
GD_RIB_D = TB_HOLE + 0.2;  // three ribs on the guide's tube, 0.1 into the deck's hole
DECK_BOT = GD_BOT;      // the coupler's top passes 1.85 under it at full stroke
DECK_Y0  = -14;         // 6 mm in front of the last guide
DECK_T   = 3;           // the deck plate; only round the guides and behind the fence is it full depth
BOSS_D   = TB_HOLE + 3.2;

// ---------- die bar ----------
// The bar's underside is the paper slot's ceiling. Each die screw's head stands 0.6 out of it, so
// the die face is DIE_FACE over the deck. Measured from the roof, which a strike pushes it against.
DIE_FACE = 0.4;         // as the rig's 16 clip: the gap over the paper face
BAR_BOT  = 1.0;         // the bar's underside, pushed up: the paper slot is 1 mm, 0.4 under the dies
CB_TOP   = DIE_FACE + HEAD_H;          // the counterbore's ceiling: each head's underside bears on it
DIE_L    = 6;           // M3 x 6: its end is level with the bar's top
NUT_POCKET = NUT_T + 0.2;
BAR_TOP  = DIE_FACE + HEAD_H + DIE_L;  // 9.4
BAR_T    = BAR_TOP - BAR_BOT;
ROOF_BOT = BAR_TOP;
ROOF_T   = 5;
ROOF_TOP = ROOF_BOT + ROOF_T;
BAR_DROP = 0.1;         // the bar rests on its ledges this far under the roof
FENCE_Y  = 7;           // the back wall: paper fence below the bar, the bar's stop above
BAR_Y0   = -11;         // the bar's front, and the roof's
BAR_X0   = XL_IN + 0.05;
BAR_X1   = XR_IN - 0.05;
BAR_CH   = 3;           // 45 degree chamfers under its ends, resting on matching ledges
LEDGE_H  = BAR_BOT + BAR_CH - BAR_DROP + (BAR_X0 - XL_IN);   // the ledges' top, at the end walls
CB_D     = HEAD_D + 0.4;   // the head's counterbore: clear; the shank's hole centers the screw
SHANK_D  = 3.1;
BS_X     = [for (k = [0:N - 2]) px(k) + PITCH_X/2];   // the bar's back screws, between the dies
BS_Z     = (BAR_BOT + BAR_TOP)/2;
BS_L     = 16;
BS_NUT_Y1 = FENCE_Y - 3;   // the nut bears on 3 mm of bar behind it
BS_NUT_Y0 = BS_NUT_Y1 - NUT_T - NUT_CLR;

// ---------- frame lightening and marks ----------
TICK_Y0 = DECK_Y0 + 0.8;

// ================================================================ helpers
module box(a, b) translate(a) cube([b[0] - a[0], b[1] - a[1], b[2] - a[2]]);
// a 2D teardrop pointing -y: holes along z print lying down, -y up
module tear2d(d) hull() { circle(d = d); translate([0, -d/2 * sqrt(2)]) square(0.01, center = true); }
module zhole(d, z0, z1) translate([0, 0, z0]) linear_extrude(height = z1 - z0) tear2d(d);
module xz_extrude(pts, y0, len)
    multmatrix([[1, 0, 0, 0], [0, 0, 1, y0], [0, 1, 0, 0], [0, 0, 0, 1]]) linear_extrude(height = len) polygon(pts);
// a hole along y, round (y is vertical in the frame's print)
module yhole_round(d, y0, y1) translate([0, y0, 0]) rotate([-90, 0, 0]) cylinder(d = d, h = y1 - y0);
// stepped bridge over a counterbore on the bed, so a smaller hole can go on up through its ceiling
module bridge_steps(w, d, h = 0.2) {
    intersection() { translate([0, 0, h/2]) cube([1000, w, h + 0.02], center = true); cylinder(d = d, h = h + 0.01); }
    translate([0, 0, 1.5*h]) cube([w, w, h + 0.02], center = true);
}

// ================================================================ frame
module bay_solid(k) translate([px(k), 0, 0]) {
    x0 = k == 0     ? X0 - px(k) : -PITCH_X/2;
    x1 = k == N - 1 ? X1 - px(k) :  PITCH_X/2;
    // back plate
    box([x0, bf(k), Z_BASE - 0.01], [x1, BACK_Y, DECK_BOT + 0.01]);
    // the top plate's ledges, and the floor under the shim
    for (s = [-1, 1]) {
        box([s > 0 ? ROOF_LEDGE_X : -SOL_W/2 - WALL_CLR - 0.01, py(k) - SOL_D/2, SOL_TOP],
            [s > 0 ? SOL_W/2 + WALL_CLR + 0.01 : -ROOF_LEDGE_X, bf(k) + 0.01, SOL_TOP + ROOF_LEDGE_T]);
        box([s > 0 ? FLOOR_X : -SOL_W/2 - WALL_CLR - 0.01, py(k) - SOL_D/2, FLOOR_TOP - FLOOR_T],
            [s > 0 ? SOL_W/2 + WALL_CLR + 0.01 : -FLOOR_X, bf(k) + 0.01, FLOOR_TOP]);
    }
    // ribs either side of the coupler's fin, their fronts cut at 45 degrees to lead it in
    for (s = [-1, 1]) hull() {
        box([s > 0 ? RIB_X0 + 1 : -RIB_X1, bf(k) - 3.5, RIB_Z0], [s > 0 ? RIB_X1 : -RIB_X0 - 1, bf(k) + 0.01, DECK_BOT + 0.01]);
        box([s > 0 ? RIB_X0 : -RIB_X1, bf(k) - 2.5, RIB_Z0], [s > 0 ? RIB_X1 : -RIB_X0, bf(k) + 0.01, DECK_BOT + 0.01]);
    }
}
module walls() {
    box([X0, -SOL_D/2, Z_BASE - 0.01], [XL_IN, BACK_Y, -DECK_T + 0.01]);
    box([XR_IN, WALL_Y0, Z_BASE - 0.01], [X1, BACK_Y, -DECK_T + 0.01]);
    for (k = [0:N - 2]) box([px(k) + SOL_W/2 + WALL_CLR, py(k + 1) - SOL_D/2, Z_BASE - 0.01],
                            [px(k) + SOL_W/2 + WALL_CLR + WALL_T, BACK_Y, -DECK_T + 0.01]);
}
// the hole a guide goes up into: a cone it stops in at the top, then a plain hole. Both print lying
// down without a teardrop: the cone is 45 degrees, and the hole's top bridges across. The guide's
// own ribs grip the hole.
module guide_hole() {
    top_d = GD_TOPD + 2*GD_TOP - 0.02;
    ch = (TB_HOLE - top_d)/2;
    translate([0, 0, -ch]) cylinder(d1 = TB_HOLE, d2 = top_d, h = ch + 0.01);
    translate([0, 0, -ch + 0.01]) cylinder(d1 = top_d, d2 = top_d, h = 0.03);
    translate([0, 0, DECK_BOT - 1]) cylinder(d = TB_HOLE, h = -DECK_BOT + 1 - ch + 0.02);
}
module frame() {
    difference() {
        union() {
            // base: a ring
            difference() {
                box([X0, BASE_Y0, Z_BASE - BASE_T], [X1, BACK_Y, Z_BASE]);
                // a window under each bay, its front pointed so it prints lying down
                for (k = [0:N - 1]) translate([px(k), 0, Z_BASE - BASE_T - 1]) linear_extrude(height = BASE_T + 2)
                    polygon([[-8, BACK_Y - 6], [8, BACK_Y - 6], [8, BASE_Y0 + 13], [0, BASE_Y0 + 5], [-8, BASE_Y0 + 13]]);
            }
            for (k = [0:N - 1]) bay_solid(k);
            walls();
            // deck: a plate, full depth behind the fence, and a boss round each guide with a keel back
            // to the fence, so it prints lying down without overhangs
            box([X0, DECK_Y0, -DECK_T], [X1, BACK_Y, 0]);
            box([X0, FENCE_Y, DECK_BOT], [X1, BACK_Y, 0]);
            for (k = [0:N - 1]) hull() {
                translate([px(k), py(k), DECK_BOT]) cylinder(d = BOSS_D, h = DECK_BOT < -DECK_T ? -DECK_T - DECK_BOT + 0.01 : 0.01);
                box([px(k) - 0.5, FENCE_Y, DECK_BOT], [px(k) + 0.5, FENCE_Y + 0.01, -DECK_T + 0.01]);
            }
            // back wall, from the deck to the roof: the paper's fence and the bar's stop
            box([X0, FENCE_Y, -0.01], [X1, BACK_Y, ROOF_TOP]);
            // roof
            box([X0, BAR_Y0, ROOF_BOT], [X1, BACK_Y, ROOF_TOP]);
            // end walls over the paper slot, with the bar's ledges
            box([X0, BAR_Y0, BAR_BOT], [XL_IN, FENCE_Y + 0.01, ROOF_BOT + 0.01]);
            box([XR_IN, BAR_Y0, BAR_BOT], [X1, FENCE_Y + 0.01, ROOF_BOT + 0.01]);
            xz_extrude([[XL_IN - 0.01, BAR_BOT], [XL_IN - 0.01, LEDGE_H], [BAR_X0 + BAR_CH - BAR_DROP, BAR_BOT]], BAR_Y0, FENCE_Y - BAR_Y0 + 0.01);
            xz_extrude([[XR_IN + 0.01, BAR_BOT], [XR_IN + 0.01, LEDGE_H], [BAR_X1 - BAR_CH + BAR_DROP, BAR_BOT]], BAR_Y0, FENCE_Y - BAR_Y0 + 0.01);
        }
        for (k = [0:N - 1]) translate([px(k), py(k), 0]) {
            guide_hole();
            // the pin goes in from the top, through the roof
            zhole(3.5, ROOF_BOT - 1, ROOF_TOP + 1);
        }
        // back screws for the solenoids: slots, both diagonals (either side may face the plate)
        for (k = [0:N - 1], sx = [-1, 1], dz = SOL_HOLE_DZ) translate([px(k) + sx*SOL_HOLE_X, 0, SOL_TOP - dz])
            hull() for (t = [-1, 1]) translate([0, 0, t*(SLOT_H - SLOT_W)/2]) yhole_round(SLOT_W, bf(k) - 1, BACK_Y + 1);
        // where a bay sits forward of the back face, its plate is 3 mm with hollows behind, open to the
        // bed, split by a rib on the axis so their ceilings bridge 10 mm. The screw heads sit in them.
        for (k = [0:N - 1]) if (bf(k) + BACK_T < BACK_Y - 0.01) {
            yc = bf(k) + BACK_T;
            for (sx = [-1, 1]) translate([px(k), 0, 0]) {
                xa = sx > 0 ? 0.75 : -SOL_W/2 - WALL_CLR;
                xb = sx > 0 ? SOL_W/2 + WALL_CLR : -0.75;
                box([xa, yc, Z_BASE + 3], [xb, BACK_Y + 1, DECK_BOT - 2]);
                // two bridging layers over each slot, so the ceiling bridges across them
                for (dz = SOL_HOLE_DZ) translate([0, 0, SOL_TOP - dz]) {
                    box([xa, yc - 0.2, -SLOT_H/2], [xb, yc + 0.01, SLOT_H/2]);
                    box([sx*SOL_HOLE_X - SLOT_W/2, yc - 0.4, -SLOT_H/2], [sx*SOL_HOLE_X + SLOT_W/2, yc + 0.01, SLOT_H/2]);
                }
            }
        }
        // the die bar's back screws, through the back wall
        for (x = BS_X) translate([x, 0, BS_Z]) yhole_round(3.4, FENCE_Y - 1, BACK_Y + 1);
        // marks along the deck's front: every 2.5 mm (dot pitch) and every 6 mm (cell pitch) from punch 1
        for (i = [ceil((X0 + 1)/2.5):floor((X1 - 1)/2.5)]) translate([2.5*i - 0.25, TICK_Y0, -0.4]) cube([0.5, 1.5, 1]);
        for (i = [ceil((X0 + 1)/6):floor((X1 - 1)/6)]) translate([6*i - 0.3, TICK_Y0 + 2, -0.4]) cube([0.6, i % 4 == 0 ? 4 : 2, 1]);
        // windows in the back plate under the floors, out of the strike's path (bays without hollows)
        for (k = [0:N - 1]) if (bf(k) + BACK_T >= BACK_Y - 0.01) box([px(k) - 8, bf(k) - 1, Z_BASE + 3], [px(k) + 8, BACK_Y + 1, FLOOR_TOP - FLOOR_T - 3]);
    }
}

// ================================================================ die bar
// Assembly coordinates, pushed up against the roof. Prints on its underside, so the counterbores
// are on the bed and come out round and true.
module bar() {
    difference() {
        xz_extrude([[BAR_X0, BAR_BOT + BAR_CH], [BAR_X0 + BAR_CH, BAR_BOT], [BAR_X1 - BAR_CH, BAR_BOT],
                    [BAR_X1, BAR_BOT + BAR_CH], [BAR_X1, BAR_TOP], [BAR_X0, BAR_TOP]], BAR_Y0, FENCE_Y - BAR_Y0);
        for (k = [0:N - 1]) translate([px(k), py(k), 0]) {
            translate([0, 0, BAR_BOT - 1]) cylinder(d = CB_D, h = CB_TOP - BAR_BOT + 1);
            translate([0, 0, CB_TOP]) bridge_steps(SHANK_D, CB_D);
            translate([0, 0, CB_TOP]) cylinder(d = SHANK_D, h = BAR_TOP - CB_TOP);
            translate([0, 0, BAR_TOP - NUT_POCKET]) rotate([0, 0, 30]) cylinder(d = hexd(NUT_AF + NUT_CLR), h = NUT_POCKET + 1, $fn = 6);
        }
        // back screws: a nut dropped into a slot from the top, a corner down, and the screw's hole
        for (x = BS_X) {
            hull() for (z = [BS_Z, BAR_TOP + 4]) translate([x, BS_NUT_Y1, z]) rotate([90, 0, 0]) rotate([0, 0, 90])
                cylinder(d = hexd(NUT_AF + NUT_CLR), h = BS_NUT_Y1 - BS_NUT_Y0, $fn = 6);
            translate([x, FENCE_Y + 1, BS_Z]) rotate([90, 0, 0]) linear_extrude(height = FENCE_Y + 1 - (BACK_Y - BS_L - 1)) hull() {
                circle(d = 3.4); translate([0, 3.4/2 * sqrt(2)]) square(0.01, center = true); }
        }
        // version, under the top
        translate([(BS_X[0] + px(0))/2 + 1, -8, BAR_TOP - 0.4]) linear_extrude(height = 1)
            text("001", size = 3.5, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
    }
}

// ================================================================ pin guide (the rig's, version 032, with ribs)
module guide(bore = GD_BORE, marks = 0) {
    rk = (GD_RELIEF - bore) / 2;
    difference() {
        union() {
            translate([0, 0, GD_TOP - GD_CONE_H]) cylinder(d1 = GD_TUBE, d2 = GD_TOPD, h = GD_CONE_H);
            translate([0, 0, GD_BOT]) cylinder(d = GD_TUBE, h = GD_TOP - GD_CONE_H - GD_BOT + 0.01);
            // ribs that grip the deck's hole, tapered at the top end, which goes in first
            rt = GD_TOP - GD_CONE_H - 0.5;
            for (j = [0:2]) rotate([0, 0, j*120 + 90]) hull() {
                translate([GD_TUBE/2 - 0.3, -0.4, GD_BOT]) cube([GD_RIB_D/2 - GD_TUBE/2 + 0.3, 0.8, rt - 0.6 - GD_BOT]);
                translate([GD_TUBE/2 - 0.3, -0.4, GD_BOT]) cube([0.3, 0.8, rt - GD_BOT]);
            }
        }
        translate([0, 0, GD_BOT - 1]) cylinder(d = bore, h = GD_TOP - GD_BOT + 2, $fn = 48);
        translate([0, 0, GD_BOT + GD_BAND]) cylinder(d1 = bore, d2 = GD_RELIEF, h = rk + 0.01, $fn = 48);
        translate([0, 0, GD_BOT + GD_BAND + rk]) cylinder(d = GD_RELIEF, h = GD_TOP - GD_BOT - 2*GD_BAND - 2*rk, $fn = 48);
        translate([0, 0, GD_TOP - GD_BAND - rk - 0.01]) cylinder(d1 = GD_RELIEF, d2 = bore, h = rk + 0.01, $fn = 48);
        translate([0, 0, GD_BOT - 0.01]) cylinder(d1 = bore + 1.4, d2 = bore, h = 0.7);
        translate([0, 0, GD_TOP - 0.3]) cylinder(d1 = bore, d2 = bore + 0.6, h = 0.31);
        if (marks > 0) for (k = [1:marks]) translate([0, 0, GD_BOT + 0.8*k + 0.4]) difference() {
            cylinder(d = GD_TUBE + 1, h = 0.4); translate([0, 0, -1]) cylinder(d = GD_TUBE - 0.6, h = 3); }
    }
}

// ================================================================ coupler (the rig's, version 031)
module yhole(d, y0, y1, z, cap) intersection() {
    translate([0, y1, z]) rotate([90, 0, 0]) linear_extrude(height = y1 - y0) hull() {
        circle(d = d); translate([0, d/2 * sqrt(2)]) square(0.01, center = true); }
    translate([-d, y0 - 1, z - d]) cube([2*d, y1 - y0 + 2, d + cap]);
}
module coupler(skin = false) {
    difference() {
        union() {
            hull() for (x = [-CP_HALF_W + 1, CP_HALF_W - 1], y = [CP_FRONT + 1, CP_R - 1]) translate([x, y, CP_BOT]) cylinder(r = 1, h = CP_TOP - CP_BOT);
            translate([-CP_FIN_W/2, CP_R - 1, CP_BOT]) cube([CP_FIN_W, CP_FIN_Y1 - CP_R + 1, CP_FIN_TOP - CP_BOT]);
        }
        hull() {
            translate([0, 0, -NUT_T]) cylinder(d = hexd(CP_HEX), h = NUT_T + CP_SLACK, $fn = 6);
            translate([-CP_HALF_W - 1, -CP_HEX/2, -NUT_T]) cube([0.01, CP_HEX, NUT_T + CP_SLACK]);
        }
        translate([0, 0, CP_BOT - 1]) cylinder(d = CP_ROD_D, h = CP_FLOOR + 1.01);
        translate([0, CP_BORE_Y, skin ? CP_SLACK + CP_SKIN : 0]) linear_extrude(height = CP_TOP + 1) hull() {
            circle(d = CP_BORE, $fn = 24); translate([0, CP_BORE/2 * sqrt(2)]) square(0.01, center = true); }
        translate([0, CP_BORE_Y, CP_TOP - (CP_FUNNEL - CP_BORE)/2]) cylinder(d1 = CP_BORE, d2 = CP_FUNNEL, h = (CP_FUNNEL - CP_BORE)/2 + 0.01);
        yhole(CL_D, CP_FRONT - 1, CP_BORE_Y, CL_Z, CL_D/2);
        hull() for (z = [CL_Z, CP_TOP + 4]) translate([0, CN_Y0, z]) rotate([90, 0, 0]) rotate([0, 0, 90])
            cylinder(d = hexd(NUT_AF + NUT_CLR), h = CN_Y0 - CN_Y1, $fn = 6);
    }
}

// ================================================================ shim and sleeve
// The shim goes under the solenoid's bottom plate, on the floor: two strips joined at the back,
// open at the front for the plunger's tail. Local z 0 = its underside, y as in the bay.
module shim(t = SHIM_NOM) {
    marks = round(t / 0.2);
    difference() {
        union() {
            for (s = [-1, 1]) box([s > 0 ? FLOOR_X + 0.3 : -SOL_W/2 + 0.2, -SOL_D/2 + 0.3, 0], [s > 0 ? SOL_W/2 - 0.2 : -FLOOR_X - 0.3, SOL_D/2 - 0.3, t]);
            box([-SOL_W/2 + 0.2, SOL_D/2 - 3.3, 0], [SOL_W/2 - 0.2, SOL_D/2 - 0.3, t]);
        }
        // its size: one notch per 0.2 mm in the front of the right strip
        for (j = [1:marks]) translate([SOL_W/2 - 0.2 - 1.2*j, -SOL_D/2, -1]) cube([0.6, 1.5, t + 2]);
    }
}
module sleeve(h) difference() { cylinder(d = STOP_D, h = h); translate([0, 0, -1]) cylinder(d = STOP_HOLE, h = h + 2); }

// ================================================================ hardware (previews)
module hexnut() difference() { cylinder(d = hexd(NUT_AF), h = NUT_T, $fn = 6); translate([0, 0, -1]) cylinder(d = 2.5, h = NUT_T + 2); }
module socket_screw(L) difference() {   // head down, z 0 to HEAD_H, shank up
    union() { cylinder(d = HEAD_D, h = HEAD_H); translate([0, 0, HEAD_H]) cylinder(d = 3, h = L); }
    translate([0, 0, -0.01]) cylinder(d = hexd(SOCKET_AF), h = SOCKET_T + 0.01, $fn = 6);
}
module pin(lift) translate([0, 0, rod_top(lift)]) {
    cylinder(d = PIN_D, h = PIN_L - PIN_D/2, $fn = 24);
    translate([0, 0, PIN_L - PIN_D/2]) sphere(d = PIN_D, $fn = 24);
}
module sol_frame() {
    for (y0 = [FACE_Y - PLATE_T, FACE_Y - SOL_D]) difference() {
        translate([-SOL_W/2, y0, SOL_BOT]) cube([SOL_W, PLATE_T, SOL_LEN]);
        for (k = [0, 1]) translate([(2*k - 1)*SOL_HOLE_X, y0 - 1, SOL_TOP - SOL_HOLE_DZ[k]]) rotate([-90, 0, 0]) cylinder(d = 3, h = PLATE_T + 2);
    }
    difference() {
        union() {
            translate([-SOL_W/2, FACE_Y - SOL_D, SOL_TOP - PLATE_T]) cube([SOL_W, SOL_D, PLATE_T]);
            translate([-SOL_W/2, FACE_Y - SOL_D, SOL_BOT]) cube([SOL_W, SOL_D, PLATE_T]);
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
module plunger(lift) translate([0, 0, lift]) {
    face = SOL_TOP - PLATE_T - POLE - STROKE;
    translate([0, 0, SOL_BOT - TAIL]) cylinder(d = 7.5, h = face - (SOL_BOT - TAIL));
    translate([0, 0, SOL_BOT - 12]) cylinder(d = 11, h = 1);
    translate([0, 0, face]) cylinder(d = 3, h = SOL_TOP + ROD_IN - STROKE - face);
}
module spring(lift) {
    top = SOL_BOT; bot = SOL_BOT - 11 + lift;
    for (i = [0:39]) hull() for (j = [i, i + 1])
        translate([4.5*cos(j*45), 4.5*sin(j*45), bot + (top - bot)*j/40]) sphere(d = 0.8, $fn = 6);
}
module clamp_screw(lift) translate([0, -PIN_D/2 - HEAD_H - CL_L, rod_top(lift) + CL_Z]) rotate([-90, 0, 0]) socket_screw(CL_L);
module clamp_nut(lift) translate([0, CN_Y1, rod_top(lift) + CL_Z]) rotate([-90, 0, 0]) rotate([0, 0, 90]) hexnut();
module rod_nut(lift) translate([0, 0, rod_top(lift) - NUT_T]) hexnut();
module rubber_washer() translate([0, 0, SOL_TOP]) difference() { cylinder(d = RUB_D, h = RUB_T); translate([0, 0, -1]) cylinder(d = 3.2, h = RUB_T + 2); }
module stop_sleeve() translate([0, 0, SOL_TOP + RUB_T]) sleeve(STOP_H);
module back_screws(k) for (j = [0, 1]) translate([(2*j - 1)*SOL_HOLE_X, bf(k) + BACK_T + HEAD_H, SOL_TOP - SOL_HOLE_DZ[j]]) rotate([90, 0, 0]) socket_screw(6);
module die_screw() translate([0, 0, DIE_FACE]) socket_screw(DIE_L);
module die_nut() translate([0, 0, BAR_TOP - NUT_POCKET]) rotate([0, 0, 30]) hexnut();
module bar_screws() for (x = BS_X) {
    translate([x, BACK_Y + HEAD_H, BS_Z]) rotate([90, 0, 0]) socket_screw(BS_L);
    translate([x, BS_NUT_Y1, BS_Z]) rotate([90, 0, 0]) rotate([0, 0, 90]) hexnut();
}

// one punch: everything that moves with or sits in a bay, in the punch's own x, y
module punch(k, lift) {
  translate([0, -SOL_SHIFT, 0]) {
    part(str("sol_frame", k)) color("DimGray") clip() sol_frame();
    part(str("sol_coil", k)) color("Chocolate") clip() sol_coil();
    part(str("plunger", k)) color("Silver") clip() plunger(lift);
    part(str("spring", k)) color("Silver") clip() spring(lift);
    part(str("shim", k)) color("Orange") clip() translate([0, 0, FLOOR_TOP]) shim();
    part(str("rubber_washer", k)) color("DimGray") clip() rubber_washer();
    part(str("stop_sleeve", k)) color("Goldenrod") clip() stop_sleeve();
    part(str("coupler", k)) color("Gold") clip() translate([0, 0, rod_top(lift)]) coupler();
    part(str("rod_nut", k)) color("Silver") clip() rod_nut(lift);
    part(str("clamp_screw", k)) color("DarkGray") clip() clamp_screw(lift);
    part(str("clamp_nut", k)) color("Silver") clip() clamp_nut(lift);
  }
    part(str("pin", k)) color("Gainsboro") clip() pin(lift);
    part(str("guide", k)) color("Orange") clip() guide();
}
module paper() translate([X0 - 10, FENCE_Y - 26, 0]) cube([X1 - X0 + 20, 26, PAPER]);

BAR_SHIFT = (1 - BAR_IN) * 25;
CLIP = PART == "section";
// cuts every part at the section plane, each keeping its own colour
module part(name) if (ONLY == "" || ONLY == name) children();
$ox = 0;   // x of the current translation, so clip() cuts at the same place everywhere
module clip() if (CLIP) intersection() { children(); translate([px(SECTION_K) - $ox, -200, -200]) mirror([1, 0, 0]) cube([400, 400, 400]); } else children();
module assembly(lift = REST_LIFT + STROKE_POS*(STROKE - REST_LIFT)) {
    part("frame") color("SteelBlue") clip() frame();
    translate([0, -BAR_SHIFT, STROKE_POS == 1 ? 0 : -BAR_DROP]) {
        part("bar") color("LightSteelBlue") clip() bar();
        for (k = [0:N - 1]) translate([px(k), py(k), 0]) let($ox = px(k)) { part(str("die_screw", k)) color("Silver") clip() die_screw(); part(str("die_nut", k)) color("Silver") clip() die_nut(); }
        part("bar_screws") color("DarkGray") clip() bar_screws();
    }
    for (k = [0:N - 1]) translate([px(k), py(k), 0]) let($ox = px(k)) punch(k, lift);
    for (k = [0:N - 1]) translate([px(k), 0, 0]) let($ox = px(k)) part(str("back_screws", k)) color("DarkGray") clip() back_screws(k);
    part("paper") color("White", 0.9) clip() paper();
}

// ================================================================ print layouts
module frame_print() translate([0, 0, BACK_Y]) rotate([-90, 0, 0]) frame();     // back face on the bed
module bar_print() translate([0, 0, -BAR_BOT]) bar();                             // underside on the bed
module coupler_print() translate([0, 0, -CP_BOT]) coupler(skin = true);
// Parts for two more punches: two couplers and two stop sleeves, a set of four guides, and a
// shim of each size for each of three solenoids.
module parts_print() {
    for (j = [0, 1]) translate([j*16, 0, 0]) coupler_print();
    for (j = [0, 1]) translate([36 + j*10, -6, 0]) sleeve(STOP_H);
    for (j = [0:3]) translate([j*10, 22, 0]) translate([0, 0, GD_TOP]) mirror([0, 0, 1]) guide(GD_FITS[j], j + 1);
    for (j = [0:2], r = [0:2]) translate([66 + j*26, -6 + r*28, 0]) shim(SHIMS[j]);
}


// For the pictures: punch 1's parts pulled out the front, its pin over the roof, its guide under the
// deck, the die bar out to the front, the screws behind.
module exploded(lift = REST_LIFT) {
    color("SteelBlue") frame();
    translate([0, -45, 6]) {
        color("LightSteelBlue") bar();
        for (k = [0:N - 1]) translate([px(k), py(k), 0]) { color("Silver") die_screw(); color("Silver") die_nut(); }
    }
    color("DarkGray") translate([0, 25, 0]) for (x = BS_X) translate([x, BACK_Y + HEAD_H, BS_Z]) rotate([90, 0, 0]) socket_screw(BS_L);
    // punch 1 out to the front
    translate([0, -55, 0]) {
        color("DimGray") sol_frame(); color("Chocolate") sol_coil(); color("Silver") plunger(lift); color("Silver") spring(lift);
        color("DimGray") rubber_washer(); color("Goldenrod") stop_sleeve();
        color("Gold") translate([0, 0, rod_top(lift)]) coupler();
        color("Silver") rod_nut(lift); color("DarkGray") clamp_screw(lift); color("Silver") clamp_nut(lift);
        color("Orange") translate([0, 0, FLOOR_TOP - 8]) shim();
    }
    color("Orange") translate([0, -30, -14]) guide();
    color("Gainsboro") translate([0, 0, 30]) pin(lift);
    color("DarkGray") translate([0, 20, 0]) back_screws(0);
    // punches 2 and 3 in place
    for (k = [1:N - 1]) translate([px(k), py(k), 0]) punch(k, lift);
    for (k = [1:N - 1]) translate([px(k), 0, 0]) color("DarkGray") back_screws(k);
}
if (PART == "exploded") exploded();
if (PART == "assembly") assembly();
if (PART == "section") assembly();
if (PART == "frame")   frame();
if (PART == "bar")     bar();
if (PART == "coupler") coupler();
if (PART == "guide")   guide();
if (PART == "shim")    shim();
if (PART == "frame_print") frame_print();
if (PART == "bar_print")   bar_print();
if (PART == "parts_print") parts_print();

echo(str("v001: tip at full ", tip(STROKE), ", at rest ", tip(REST_LIFT), " (guide ", GD_BOT, " to ", GD_TOP, ", lower band to ", GD_BOT + GD_BAND, ")",
         "; stroke ", STROKE - REST_LIFT, ", stop sleeve ", STOP_H,
         "; coupler top at full ", CP_TOP_FULL, " (deck bottom ", DECK_BOT, "), bottom at rest ", cp_bot(REST_LIFT),
         "; fin top at full ", ROD_FULL + CP_FIN_TOP, ", ribs z ", RIB_Z0, " to ", DECK_BOT,
         "; solenoid top ", SOL_TOP, " (ledges to ", SOL_TOP + ROOF_LEDGE_T, "), bottom ", SOL_BOT, ", floor ", FLOOR_TOP, " (shim ", SHIM_NOM, " + ", SHIM_CLR, ")",
         "; tail at rest ", SOL_BOT - TAIL + REST_LIFT, ", base top ", Z_BASE,
         "; die face ", DIE_FACE, " (", DIE_FACE - PAPER, " over the paper), tip into the die ", tip(STROKE) - DIE_FACE,
         "; bar ", BAR_BOT, " to ", BAR_TOP, " (", BAR_T, "), x ", BAR_X0, " to ", BAR_X1, ", y ", BAR_Y0, " to ", FENCE_Y, ", roof ", ROOF_BOT, " to ", ROOF_TOP,
         "; bar screw tip y ", BACK_Y - BS_L, ", its nut ", BS_NUT_Y0, " to ", BS_NUT_Y1,
         "; frame x ", X0, " to ", X1, ", y ", min(DECK_Y0, BASE_Y0), " to ", BACK_Y, ", z ", Z_BASE - BASE_T, " to ", ROOF_TOP,
         "; walls ", WALL_T, ", bay back faces ", [for (k = [0:N - 1]) bf(k)]));
