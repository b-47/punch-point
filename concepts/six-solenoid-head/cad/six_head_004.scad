// Punch Point: six-solenoid braille head, version 004 (bench prototype)
//
// One whole braille cell per strike. Six JF-0826B solenoids hang in a ring, tail end up.
// When one fires, its plunger pulls the outer end of a lever down; the lever pivots on a
// 1.5 mm dowel, so its inner end (the nose) lifts a 1.5 x 16 mm steel pin up through the
// paper into a printed six-pocket die.
//
// The lever's tip under each pin is a round crown, so it pushes the pin's flat foot straight
// up at every lever angle (the contact rolls 0.4 mm across the foot), never at a slant.
// The die has shallow rounded cups, not holes, so the paper stretches into a dot instead of
// being sheared at a sharp edge.
//
// No pin-height adjustment: at full stroke each lever's top hits the flat underside of the
// guide (STOP_Z), so the pin tip ends at STOP_Z + PIN_L. Only the plunger is short of its end
// there, so the solenoid never sets the height.
//
// Coordinates (mm): cell centre at x 0, y 0; z 0 = paper face (top of the table and cap).
// x runs along a line of braille, y up the page. Dots 1-2-3 are the left column top to
// bottom, 4-5-6 the right column.
//
// Each station has its own frame: origin on the lever's pivot axis, +x out along the lever,
// z up. The nose is centred on y 0 (under the pin); the lever body is offset to +y so its
// bed face stays flat when printed on its side.

PART  = "assembly";          // assembly | section | deck | stand | cap | table | bridge | die
                             // lever | collar | none | plate_frame | plate_parts | plate_dies
FIRED = [1, 0, 0, 1, 1, 0];  // dots struck in the assembly view: "d" is 1-4-5
FITTED = [1, 1, 1, 1, 1, 1]; // stations with a solenoid in the assembly view
GUIDE_D = 1.55;              // cap variant: pin guide hole
DIE_D   = 2.1;               // die variant: cup width at the face
$fn = 40;

// ---------------------------------------------------------------- pins and cell
PITCH  = 2.5;
PIN_D  = 1.5;
PIN_L  = 16;
TIP_FULL = 1.0;              // pin tip at full stroke: 1.0 above the paper face, 0.4 into the die
PIN_STROKE = 3.5;           // the plunger then travels 7 of its 10 mm, as on the test rig
DOTS = [[-PITCH/2,  PITCH, 120], [-PITCH/2, 0, 180], [-PITCH/2, -PITCH, 240],
        [ PITCH/2,  PITCH,  60], [ PITCH/2, 0,   0], [ PITCH/2, -PITCH, 300]];

// ---------------------------------------------------------------- levers
L2 = 16;                     // pivot to pin (inner arm)
L1 = 32;                     // pivot to link (outer arm): pin force about 2x the solenoid's
LH = 6;                      // lever height
LW = 4.5;                    // lever body width
NW = 1.8;                    // nose width, where six levers meet under the cell
NOSE_L = 7;                  // nose length from its tip
// Crown under the pin: radius 3 about a point level with the pivot, so the contact point stays
// within 0.2 mm of the pin's axis over the whole swing. Lever top lowered around it, out to CROWN_END.
CROWN_R = 3;
CROWN_X = -L2 - 0.2;
CROWN_CUT = LH/2 - 0.6;
CROWN_END = -12;
YB = -NW/2 + LW/2;           // body centre line (y), offset from the nose
Y0 = -NW/2;                  // bed face of the printed lever
Y1 = Y0 + LW;
L_END = L1 + 3.5;
STOP_Z = TIP_FULL - PIN_L;   // -15: the guide's underside, and the lever top at full stroke
Z_AX = STOP_Z - LH/2;        // -18: pivot axis
PHI = asin(PIN_STROKE / L2); // lever angle at rest (outer end up)
XP = L1 * (1 + cos(PHI)) / 2;    // plunger axis, local x: the link swings 0.25 either side
PIV_HOLE  = 1.65;            // lever turns on the pivot dowel
LINK_HOLE = 1.4;             // link dowel pressed into the lever
DOWEL_L = 16;

// ---------------------------------------------------------------- solenoid (JF-0826B)
SOL_LEN = 26.6; SOL_W = 22; SOL_D = 25; FACE_X = 12.5; PLATE_T = 2;
TAIL = 20;                   // plunger end past the tail plate at rest
RET_Z = 11;                  // spring retainer washer (11 dia, 1 thick) above the tail plate at rest
STROKE = 10;
ROD_IN = 15.9;               // push rod past the rod plate with the plunger fully in
HOLE_Y = 5.75;               // back face M3 holes, 11.5 apart
HOLE_DZ = [7.3, 21.1];       // from the push-rod end (here the bottom)

// ---------------------------------------------------------------- collar on the plunger tail
CL_D = 6.5;                  // link dowel above the plunger end
CL_BORE = 7.6; CL_DEPTH = 7; CL_FLOOR = 1.5; CL_OD = 12;
CL_ARM_GAP = 0.3; CL_ARM_T = 2.2;
CL_WIN_X = 1.3; CL_WIN_Z = 0.9;
CL_ROOF = 1.6;
CL_BOSS = [3.6, 12];         // clamp boss, local x range
CL_SCREW_X = 7.6;
SOL_TOP = Z_AX + L1 * sin(PHI) - CL_D - TAIL;   // tail plate's outer face

// ---------------------------------------------------------------- fixed parts
CAP_T = 3;                   // cap and table: z -3 .. 0
DECK_TOP = -25; DECK_T = 3;
CHEEK_X = 4;                 // cheeks reach this far either side of the pivot: they keep the lever from twisting
CHEEK_GAP = 0.25;
SLOT_W = 1.6;                // dowel slot
STOP_R = 10;                 // stop plate (hex) under the guide: the levers' tops hit it out to here
STOP_T = 3;
CAP_W = 12; CAP_Y = 22;      // cap bar: x +-6, y +-22
PILLAR_Y = 19;               // bridge screws, through the bridge and cap into nuts in the pillars
TABLE_X = 28; TABLE_Y = 26;
BR_Y0 = 16; BR_Y1 = 22; BR_X = 10;     // bridge posts
BR_TOP = 17;                 // die screws are M3 x 16 from here; their tips stop 0.4 above the die face
BR_BEAM = 10;
DIE_T = 4; DIE_FACE = 0.6;   // die plate z 0.6 .. 4.6; 0.35 over 65 lb cover
DIE_X = 5; DIE_Y = 12; DIE_SCREW_Y = 9;
CUP_H = 0.6;                 // cup depth: the pin tip reaches 0.4 past the face, plus the paper
BR_HEAD_Z = 6;               // bridge screw heads sit this high in the posts
NUT_AF = 5.5; NUT_T = 2.4; NUT_POCKET = 5.9;
STAND_RING_T = 3;
STAND_RING_W = 9;            // radial width of the ring under the deck
STAND_PLATE_T = 2.5;         // + the solenoid's 2 mm plate: an M3 x 6 ends 1.5 inside, clear of the coil
STAND_W = 17;
DESK_Z = SOL_TOP - SOL_LEN - (ROD_IN) - 3;
PLATE_BOT = SOL_TOP - SOL_LEN + 3;   // plates without a leg stop here, under the lower screw holes
LEGS = [0, 2, 4];            // stations whose plates reach the desk
DECK_SCREW_R = 28;

// ---------------------------------------------------------------- station geometry
function u(i)     = [cos(DOTS[i][2]), sin(DOTS[i][2])];
function v(i)     = [-sin(DOTS[i][2]), cos(DOTS[i][2])];
function pin(i)   = [DOTS[i][0], DOTS[i][1]];
function pivot(i) = pin(i) + L2 * u(i);
// world point from station-local [x, y]
function wpt(i, p) = pivot(i) + p[0] * u(i) + p[1] * v(i);
module station(i) translate([pivot(i)[0], pivot(i)[1], Z_AX]) rotate([0, 0, DOTS[i][2]]) children();
function phi_of(f) = (1 - f) * PHI;
// pin foot height on a lever at angle phi
function foot_z(phi) = Z_AX + CROWN_X * sin(phi) + (LH/2 - CROWN_R) * cos(phi) + CROWN_R;
function plunger_end(phi) = Z_AX + L1 * sin(phi) - CL_D;

module box(a, b) translate(a) cube(b - a);
// Horizontal holes with a 45 deg roof, so they print without sagging.
module tear2d(d) hull() { circle(d = d); translate([d / 2 * sqrt(2), 0]) square(0.01, center = true); }
module tear_x(d, h, s = 1) rotate([0, 90, 0]) linear_extrude(h) rotate([0, 0, s > 0 ? 180 : 0]) tear2d(d);   // along +x, point to s*z
module tear_y(d, h) rotate([-90, 0, 0]) linear_extrude(h) rotate([0, 0, -90]) tear2d(d);                   // along +y, point to +z
module hexnut() cylinder(d = NUT_AF / cos(30), h = NUT_T, $fn = 6);

// ================================================================ moving parts
// Lever, station-local, unrotated (horizontal = full stroke).
module lever() {
    difference() {
        union() {
            box([-L2 + NOSE_L - 0.01, Y0, -LH/2], [L_END - LH/2, Y1, LH/2]);
            translate([L_END - LH/2, Y0, 0]) rotate([-90, 0, 0]) cylinder(d = LH, h = LW);
            // nose: cut down under the pin's foot, then the crown added back
            difference() {
                nose_shape();
                box([-L2 - 2, Y0 - 1, CROWN_CUT], [CROWN_END, Y1 + 1, LH]);
            }
            intersection() {
                nose_shape();
                translate([CROWN_X, 0, LH/2 - CROWN_R]) rotate([90, 0, 0]) cylinder(r = CROWN_R, h = 10, center = true, $fn = 96);
            }
        }
        rotate([-90, 0, 0]) translate([0, 0, Y0 - 1]) cylinder(d = PIV_HOLE, h = LW + 2);
        translate([L1, 0, 0]) rotate([-90, 0, 0]) translate([0, 0, Y0 - 1]) cylinder(d = LINK_HOLE, h = LW + 2);
    }
}
module nose_shape() hull() {
    box([-L2, Y0, -LH/2], [-L2 + NOSE_L, Y0 + NW, LH/2]);
    translate([-L2 + NW/2 - PIN_D/2, 0, -LH/2]) cylinder(d = NW, h = LH, $fn = 24);   // reaches just past the pin's foot
}
module lever_at(phi) rotate([0, -phi, 0]) lever();

module dowel(l = DOWEL_L) rotate([-90, 0, 0]) translate([0, 0, -l/2]) cylinder(d = PIN_D, h = l, $fn = 24);

module pin_part() {
    cylinder(d = PIN_D, h = PIN_L - PIN_D/2, $fn = 24);
    translate([0, 0, PIN_L - PIN_D/2]) sphere(d = PIN_D, $fn = 24);
}

// Collar: local z 0 = plunger end (the bore floor's underside), axis at the origin.
module collar() {
    difference() {
        union() {
            translate([0, 0, -CL_DEPTH]) cylinder(d = CL_OD, h = CL_DEPTH + CL_FLOOR);
            box([CL_BOSS[0], -4.5, -CL_DEPTH], [CL_BOSS[1], 4.5, 0]);
            for (s = [-1, 1]) {
                y_in = LW/2 + CL_ARM_GAP;
                box([-3.5, s > 0 ? y_in : -y_in - CL_ARM_T, 0], [3.5, s > 0 ? y_in + CL_ARM_T : -y_in, CL_D + CL_WIN_Z + CL_ROOF]);
            }
        }
        translate([0, 0, -CL_DEPTH - 1]) cylinder(d = CL_BORE, h = CL_DEPTH + 1);
        // windows for the link dowel
        box([-CL_WIN_X, -10, CL_D - CL_WIN_Z], [CL_WIN_X, 10, CL_D + CL_WIN_Z]);
        // clamp: slit, screw, nut
        box([0, -0.5, -CL_DEPTH - 1], [CL_BOSS[1] + 1, 0.5, 0.01]);
        translate([CL_SCREW_X, -6, -CL_DEPTH/2]) tear_y(3.4, 12);
        translate([CL_SCREW_X, 2.2, -CL_DEPTH/2]) rotate([-90, 0, 0]) rotate([0, 0, 30]) cylinder(d = NUT_POCKET / cos(30), h = 5, $fn = 6);
        translate([CL_SCREW_X, -4.5 - 1, -CL_DEPTH/2]) rotate([-90, 0, 0]) cylinder(d = 6, h = 2.5);
    }
}

// Solenoid, station-local at the plunger axis: z 0 = tail plate's outer face, body below.
// Back face toward the centre (-x).
module sol_body() {
    difference() {
        box([-FACE_X, -SOL_W/2, -SOL_LEN], [SOL_D - FACE_X, SOL_W/2, 0]);
        box([-FACE_X + PLATE_T, -SOL_W/2 - 1, -SOL_LEN + PLATE_T], [SOL_D - FACE_X - PLATE_T, SOL_W/2 + 1, -PLATE_T]);
        translate([0, 0, -SOL_LEN - 1]) cylinder(d = 8, h = SOL_LEN + 2);
    }
    translate([0, 0, -SOL_LEN + PLATE_T]) difference() {
        cylinder(d = 19, h = SOL_LEN - 2 * PLATE_T);
        translate([0, 0, -1]) cylinder(d = 8, h = SOL_LEN);
    }
}
module plunger(travel) translate([0, 0, -travel]) {
    cylinder(d = 7.5, h = TAIL);
    translate([0, 0, RET_Z]) cylinder(d = 11, h = 1);
    translate([0, 0, -SOL_LEN - ROD_IN + STROKE]) cylinder(d = 3, h = SOL_LEN + ROD_IN - STROKE);
}

// ================================================================ fixed parts
// Deck with the pivot towers. Printed as drawn, deck on the bed.
module tower_blocks(i) station(i) translate([0, 0, -Z_AX]) {
    for (s = [0, 1]) {
        ya = s == 0 ? YB - DOWEL_L/2 - 1.2 : Y1 + CHEEK_GAP;
        yb = s == 0 ? Y0 - CHEEK_GAP : YB + DOWEL_L/2 + 1.2;
        box([-CHEEK_X, ya, DECK_TOP - 0.01], [CHEEK_X, yb, -CAP_T]);
    }
}
module lever_clear(i) station(i) translate([0, 0, -Z_AX])
    box([-L2 - 3, Y0 - CHEEK_GAP, DECK_TOP + 0.6], [L_END + 3, Y1 + CHEEK_GAP, -CAP_T + 1]);
module dowel_slot(i) station(i) translate([0, 0, -Z_AX])
    box([-SLOT_W/2, YB - DOWEL_L/2 - 0.1, Z_AX - PIN_D/2 - 0.05], [SLOT_W/2, YB + DOWEL_L/2 + 0.1, 1]);

module pillars() for (s = [-1, 1]) box([-5.5, s * PILLAR_Y - 4, DECK_TOP - 0.01], [5.5, s * PILLAR_Y + 4, -CAP_T]);
module pillar_holes() for (s = [-1, 1]) {
    translate([0, s * PILLAR_Y, DECK_TOP + 2]) cylinder(d = 3.4, h = 40);
    // nut slot from the outside (+-y), nut at about z -12.6
    // flats face x; a 45 deg roof so it prints without a bridge
    translate([0, s * PILLAR_Y, -12.6 - NUT_T / 2 - 0.15]) {
        rotate([0, 0, 30]) cylinder(d = NUT_POCKET / cos(30), h = NUT_T + 0.3, $fn = 6);
        translate([0, s > 0 ? 5 : 0, 0]) rotate([90, 0, 0])     // runs from the nut out through the pillar's outer face
            linear_extrude(5)
            let(w = NUT_POCKET/2 + 0.05) polygon([[-w, -0.02], [w, -0.02], [w, NUT_T + 0.3], [0, NUT_T + 0.3 + w], [-w, NUT_T + 0.3]]);
    }
}

function deck_screw(k) = let(a = 30 + 120 * k) [DECK_SCREW_R * cos(a), DECK_SCREW_R * sin(a)];
module deck() {
    difference() {
        union() {
            translate([0, 0, DECK_TOP - DECK_T]) {
                difference() { cylinder(r = 24, h = DECK_T, $fn = 96); translate([0, 0, -1]) cylinder(r = 11, h = DECK_T + 2); }
                for (k = [0:5]) rotate([0, 0, 30 + 60 * k]) box([20, -5, 0], [DECK_SCREW_R + 4, 5, DECK_T]);
            }
            for (i = [0:5]) tower_blocks(i);
            pillars();
        }
        for (i = [0:5]) { lever_clear(i); dowel_slot(i); }
        pillar_holes();
        for (k = [0:2]) translate([deck_screw(k)[0], deck_screw(k)[1], DECK_TOP - DECK_T - 1]) cylinder(d = 3.4, h = DECK_T + 2);
        // dot numbers on the top of each lever's outer cheek, 0.6 deep
        for (i = [0:5]) station(i) translate([2.4, (Y1 + CHEEK_GAP + YB + DOWEL_L/2 + 1.2) / 2, -Z_AX - CAP_T - 0.6])
            linear_extrude(1) rotate([0, 0, 90]) text(str(i + 1), size = 3, halign = "center", valign = "center");
    }
}

// Stand: six plates the solenoids screw onto, joined by a ring under the deck. Printed upside down.
function plate_x() = XP - FACE_X;           // back face plane, station-local x
module stand_plate(i) station(i) translate([0, 0, -Z_AX])
    box([plate_x() - STAND_PLATE_T, YB - STAND_W/2, search(i, LEGS) == [] ? PLATE_BOT : DESK_Z], [plate_x(), YB + STAND_W/2, DECK_TOP - DECK_T]);
module stand_plate_top(i) station(i) translate([0, 0, -Z_AX])
    box([plate_x() - STAND_RING_W, YB - STAND_W/2, DECK_TOP - DECK_T - STAND_RING_T], [plate_x(), YB + STAND_W/2, DECK_TOP - DECK_T]);
module stand() {
    difference() {
        union() {
            for (i = [0:5]) stand_plate(i);
            order = [4, 3, 0, 1, 2, 5];    // stations by angle: 0, 60, 120, 180, 240, 300
            for (k = [0:5]) hull() { stand_plate_top(order[k]); stand_plate_top(order[(k + 1) % 6]); }
        }
        // solenoid screw holes, both diagonals
        for (i = [0:5]) station(i) translate([0, 0, -Z_AX]) for (y = [-HOLE_Y, HOLE_Y], dz = HOLE_DZ)
            translate([plate_x() - STAND_PLATE_T - 1, YB + y, SOL_TOP - SOL_LEN + dz]) tear_x(3.4, STAND_PLATE_T + 2, -1);
        // dot numbers on each plate's inner face, under the ring, 0.6 deep
        for (i = [0:5]) station(i) translate([plate_x() - STAND_PLATE_T + 0.6, YB, -Z_AX + DECK_TOP - DECK_T - STAND_RING_T - 5])
            rotate([90, 0, -90]) linear_extrude(1) text(str(i + 1), size = 5, halign = "center", valign = "center");
        // deck screws: nuts from below
        for (k = [0:2]) translate([deck_screw(k)[0], deck_screw(k)[1], 0]) {
            translate([0, 0, DECK_TOP - 20]) cylinder(d = 3.4, h = 20);
            translate([0, 0, DECK_TOP - DECK_T - STAND_RING_T - 1]) cylinder(d = NUT_POCKET / cos(30), h = 1 + NUT_T + 0.2, $fn = 6);
        }
    }
}

// Cap: the paper face over the cell, the pin guide and the lever stop, in one piece.
module cap(gd = GUIDE_D) {
    difference() {
        union() {
            box([-CAP_W/2, -CAP_Y, -CAP_T], [CAP_W/2, CAP_Y, 0]);
            // guide block, flaring out to the stop plate under it (45 deg or steeper, printed upside down)
            hull() {
                box([-4, -5.5, STOP_Z + STOP_T], [4, 5.5, -5]);
                translate([0, 0, STOP_Z]) rotate([0, 0, 30]) cylinder(r = STOP_R, h = STOP_T, $fn = 6);
            }
            box([-4, -5.5, -5.01], [4, 5.5, -CAP_T + 0.01]);
        }
        for (i = [0:5]) translate([pin(i)[0], pin(i)[1], STOP_Z - 1]) cylinder(d = gd, h = 20, $fn = 32);
        for (s = [-1, 1]) translate([0, s * PILLAR_Y, -10]) cylinder(d = 3.4, h = 20);
        // size mark on the end: one groove per step above 1.5
        if (gd > 1.52) for (k = [0 : round((gd - 1.5) / 0.05) - 1]) translate([-CAP_W/2 + 1.5 + k * 1.5, -CAP_Y - 1, -0.6]) cube([0.6, 1.6, 1]);
    }
}

// Table: the paper face around the cap. It rests on the towers; the bridge feet hold it down.
module table() {
    difference() {
        box([-TABLE_X, -TABLE_Y, -CAP_T], [TABLE_X, TABLE_Y, 0]);
        box([-CAP_W/2 - 0.2, -CAP_Y - 0.2, -CAP_T - 1], [CAP_W/2 + 0.2, CAP_Y + 0.2, 1]);
        // cell marks every 6 mm along the strip's edges, 0.4 deep
        for (k = [-5:5], s = [-1, 1]) if (k != 0) translate([k * 6 - 0.3, s > 0 ? BR_Y0 - 3 : -BR_Y0, -0.4]) cube([0.6, 3, 1]);
    }
}

// Bridge over the paper, holding the die. Two posts on the cap and table, a beam between them.
module bridge() {
    difference() {
        union() {
            for (s = [-1, 1]) box([-BR_X, s > 0 ? BR_Y0 : -BR_Y1, 0], [BR_X, s > 0 ? BR_Y1 : -BR_Y0, BR_TOP]);
            box([-BR_BEAM/2, -BR_Y1, DIE_FACE + DIE_T], [BR_BEAM/2, BR_Y1, BR_TOP]);
        }
        for (s = [-1, 1]) {
            translate([0, s * PILLAR_Y, -1]) cylinder(d = 3.4, h = 40);
            translate([0, s * PILLAR_Y, BR_HEAD_Z]) cylinder(d = 5.8, h = 40);
        }
        for (s = [-1, 1]) translate([0, s * DIE_SCREW_Y, 0]) cylinder(d = 4.4, h = 40);
    }
}

// Die plate, face down on the bed. Each pocket is a shallow spherical cup with a solid floor;
// screws come down into its two nuts.
module cup(dd) let(rs = (dd * dd / 4 + CUP_H * CUP_H) / (2 * CUP_H))
    translate([0, 0, CUP_H - rs]) sphere(r = rs, $fn = 64);
module die(dd = DIE_D) {
    difference() {
        box([-DIE_X, -DIE_Y, DIE_FACE], [DIE_X, DIE_Y, DIE_FACE + DIE_T]);
        for (i = [0:5]) translate([pin(i)[0], pin(i)[1], DIE_FACE]) cup(dd);
        for (s = [-1, 1]) translate([0, s * DIE_SCREW_Y, 0]) {
            translate([0, 0, DIE_FACE + 0.3]) cylinder(d = 3.4, h = 10);
            translate([0, 0, DIE_FACE + DIE_T - NUT_T - 0.2]) rotate([0, 0, 30]) cylinder(d = NUT_POCKET / cos(30), h = 5, $fn = 6);
        }
        for (k = [0 : round((dd - 1.9) / 0.1) - 1]) translate([DIE_X - 1, -DIE_Y + 1.5 + k * 1.5, DIE_FACE + DIE_T - 0.6]) cube([2, 0.6, 1]);
    }
}

module paper() box([-40, -15.5, 0], [40, 15.5, 0.23]);

// ================================================================ assembly
module moving(i, show_sol = true) {
    phi = phi_of(FIRED[i]);
    station(i) {
        color("Goldenrod") lever_at(phi);
        color("Silver") translate([0, YB, 0]) dowel();
        color("Silver") rotate([0, -phi, 0]) translate([L1, YB, 0]) dowel();
        if (FITTED[i] && show_sol) {
            pe = plunger_end(phi);
            travel = plunger_end(PHI) - pe;
            translate([XP, YB, -Z_AX]) {
                color("SteelBlue") translate([0, 0, pe]) collar();
                translate([0, 0, SOL_TOP]) {
                    color("DimGray") sol_body();
                    color("Silver") plunger(travel);
                }
            }
        }
    }
    color("Gainsboro") translate([pin(i)[0], pin(i)[1], foot_z(phi)]) pin_part();
}
module fixed(show_top = true) {
    color("LightSteelBlue") deck();
    color("SlateGray") stand();
    color("Tan") cap();
    if (show_top) {
        color("Wheat") table();
        color("CadetBlue") bridge();
        color("DarkSlateGray") die();
        color("White", 0.8) paper();
    }
}

if (PART == "assembly") { fixed(); for (i = [0:5]) moving(i); }
if (PART == "section") intersection() {
    union() { fixed(); for (i = [0:5]) moving(i); }
    box([-100, -100, -100], [100, 0.01, 100]);
}
if (PART == "deck")   deck();
if (PART == "stand")  stand();
if (PART == "cap")    cap();
if (PART == "table")  table();
if (PART == "bridge") bridge();
if (PART == "die")    die();
if (PART == "lever")  lever();
if (PART == "collar") collar();

echo("GEOM", PHI = PHI, XP = XP, SOL_TOP = SOL_TOP, DESK_Z = DESK_Z, STOP_Z = STOP_Z,
     tip_rest = foot_z(PHI) + PIN_L, tip_full = foot_z(0) + PIN_L,
     plunger_travel = plunger_end(PHI) - plunger_end(0));
for (i = [0:5]) echo("STATION", i + 1, pivot = pivot(i), plunger = wpt(i, [XP, YB]), r_plunger = norm(wpt(i, [XP, YB])));

// ---------------------------------------------------------------- one placed part, for the check scripts
MI = 0; MF = 0; MC = "lever";
if (PART == "one") {
    phi = phi_of(MF);
    if (MC == "pin") translate([pin(MI)[0], pin(MI)[1], foot_z(phi)]) pin_part();
    else station(MI) {
        if (MC == "lever")  lever_at(phi);
        if (MC == "pivot")  translate([0, YB, 0]) dowel();
        if (MC == "link")   rotate([0, -phi, 0]) translate([L1, YB, 0]) dowel();
        if (MC == "collar") translate([XP, YB, -Z_AX + plunger_end(phi)]) collar();
        if (MC == "sol")    translate([XP, YB, -Z_AX + SOL_TOP]) sol_body();
        if (MC == "plunger") translate([XP, YB, -Z_AX + SOL_TOP]) plunger(plunger_end(PHI) - plunger_end(phi));
    }
}

// ================================================================ print plates (print orientation, on z 0)
// Upside down without mirroring: turn 180 deg about x.
module upside(top) translate([0, 0, top]) rotate([180, 0, 0]) children();
// Lever on its side: its bed face (y = Y0) down, holes vertical.
module lever_print() translate([0, 0, -Y0]) rotate([90, 0, 0]) lever();
module collar_print() translate([0, 0, CL_DEPTH]) collar();

module plate_frame() {
    translate([-48, 0, -(DECK_TOP - DECK_T)]) deck();
    translate([48, 0, 0]) upside(DECK_TOP - DECK_T) stand();
}
module plate_parts() {
    // table and bridge, paper side down
    translate([-62, 60, 0]) upside(0) table();
    translate([-14, 66, 0]) upside(BR_TOP) bridge();
    // caps in three guide sizes, paper side down
    for (k = [0:2]) translate([10 + k * 21, 66, 0]) upside(0) cap(1.5 + 0.05 * k);
    // six levers on their sides
    for (k = [0:5]) translate([-60 + (k % 2) * 58, 10 - floor(k / 2) * 11, 0]) lever_print();
    // two collars
    for (k = [0:1]) translate([70 + k * 22, 10, 0]) collar_print();
}
if (PART == "plate_frame") plate_frame();
// dies in three cup widths, face down, sliced at 0.1 mm layers so the cups come out smooth
module plate_dies() for (k = [0:2]) translate([k * 14, 0, -DIE_FACE]) die(2.0 + 0.1 * k);
if (PART == "plate_parts") plate_parts();
if (PART == "plate_dies")  plate_dies();
