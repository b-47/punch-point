// Punch Point braille punch test rig, version 033
//
// Version 032 with a new die holder (2026-12-04). The frame, table, guides and coupler are unchanged.
//   die     = in 031 the nuts on the die screw walked up its thread, a little at each strike, until
//             the screw dropped. A nut tightened onto plastic loses its grip within minutes, because
//             the plastic gives a few hundredths of a mm and the steel only stretched a few
//             thousandths. A loose nut on a screw that is struck turns a little at each blow. 032 only
//             held if its two nuts were tightened hard against each other, which is easy to get wrong.
//             Now no thread holds the die. A printed clip slides onto the jaw from the front, its top
//             arm resting on the jaw. The die screw's head slides into a ribbed channel in its lower
//             arm; the ribs grip the head, and the channel's roof is the stop a strike pushes it
//             against. The one nut on top only holds the clip where it was lined up. If it came off,
//             the clip and the die would stay put. Clips in sizes set the gap over the paper, as the
//             spacers did: 1.4, 1.6, 1.8 for the screw head, 1.0 for a die cap. The die
//             caps now cover the whole head, so the clip's ribs grip the cap. The washer, the second
//             nut and the wrench are gone.
//
// Version 032 was version 031 with fixes from the first dots (2026-12-04):
//   die     = it screwed itself out as it punched, even with two nuts on top. Its height was set by
//             where the screw sat in a nut in the carrier, so any turn of the screw moved the die, and
//             the nuts on top clamped plastic, which gives. Now the screw head bears up against a
//             printed spacer under the jaw, and the strike pushes it harder against that stop. Two
//             nuts on top, tightened against each other, only keep it from dropping. The screw can
//             turn without changing the height. The spacer's thickness sets the gap over the paper
//             (sizes 0.8 to 1.8); the jack still sets the pin. A round washer replaces the carrier,
//             and the carrier screws are gone.
//   printed dies = caps with a round hole (1.9, 2.1, 2.3) that press onto the die screw's head, to
//             compare with the head's 2.5 mm hex socket. They take a spacer 0.6 thinner.
//   guide   = the strike pushed it up out of its cone seat. It now goes into the table from below
//             and stops in a cone at the top, so a strike pushes it harder into its seat. Three crush
//             ribs hold it in while the table slides in. Bores 1.5 to 1.65: 1.7 to 2.0 all printed loose.
//   table nut = it spun. The 0.6 mm floor under its slot gave way. The floor is 0.9 now, with the
//             groove floor 0.15 under it, and the slot fits the nut 0.2 over its flats, not 0.3.
//
// Version 031 was version 030 with fixes found in a review before the first print:
//   table   = held by an M3 x 16 put in from the right, through the spine, into a nut in a slot in the
//             back of the table's key. In 030 the screw lay in a pocket open under the key, and as the
//             table slid in it dropped about 1.5 mm into the deck's notch for the coupler: its tip hit
//             the spine under the hole, 14 mm short of home. The nut's slot is closed underneath, and the
//             groove's back wall keeps the nut in. The thumb nut is gone.
//   plates  = the small parts were laid out too close: both couplers' fins were fused to a pin guide,
//             and a washer to the knob. Spread out; print_check.py now counts the parts on each plate.
//   back screws = a printed washer under each head: the slots are 4 mm wide, so a bare M3 head bore
//             on two 0.75 mm lips.
//   carrier screws = 5 mm spacers instead of 1 mm washers, so their tips stop inside the jaw instead of
//             hanging 3.5 mm into the paper slot.
//   guides  = a fourth size, 2.0 (four grooves), in case small holes print tight in silk PLA.
//   coupler = less play, at Bryan's request: it floated 0.5 mm sideways and 0.6 mm up and down on a nut
//             it slid onto, and along its open side it could move further. Now the nut goes into a hex
//             pocket inside it, and it screws onto the push rod through a closed hole in its floor:
//             0.25 mm of side play all round (about 0.2 as printed) and 0.2 mm up and down. The nut
//             can't turn or creep, and the floor under it is solid, so it bears on twice the area at
//             each landing. Then, also at Bryan's request, sturdier round the pin: 12 mm wide instead of
//             9.75, and the clamp nut drops in a corner first, so its slot is 5.8 wide instead of 6.7.
//             The walls beside the clamp nut are 3.1 mm instead of 1.5, and 1 mm of plastic covers the
//             clamp screw's hole instead of 0.7. The frame plate is unchanged.
//
// Version 030 was version 029 with two fixes found on review:
//   turning = nothing stopped the coupler turning on the push rod, and at full stroke it hit the deck
//             if it turned more than about 5 degrees. A fin on its back now runs between two ribs on
//             the back plate, with room for the 0.5 mm float. The ribs also point the clamp screw
//             to the front as the solenoid slides in.
//   landing = at rest the plunger lands through the nut, the coupler's floor and the stop sleeve.
//             That squeezed about 8 mm2 of floor under the nut, by our estimate up to about 300 N.
//             The solenoid's own rubber washer goes back in, under the sleeve, to cushion it, and
//             the floor is 2 mm thick (1.2). The sleeve is 1 mm shorter to make room for the washer;
//             a second sleeve, 1 mm taller, is for a rig without it.
//
// Version 029 was version 028 with the pin held, not loose:
//
//   pin     = a plain steel dowel pin, 1.5 x 16 mm, one end domed. Its foot stands on the push
//             rod's end, so the strike is steel on steel. A clamp screw holds it in the coupler,
//             so it rises and falls with the plunger and can't stay up or drop out.
//   coupler = new. It hangs on a nut screwed onto the rod's end and can slide 0.5 mm sideways on
//             it, so the guide alone sets where the pin is. BrailleRAP fixes its stylus rigidly to
//             the plunger and had to line up each solenoid by hand: if the plunger's axis was off
//             the guide's, the stylus jammed at the top. A sideways float removes that step.
//             The clamp screw (M3 x 16, into a nut) comes in from the front and pushes the pin
//             into a V. It prints standing, both nuts drop in, no supports.
//   stroke  = 7 mm (8.5 in 028): the coupler is taller, and with 7 mm the pin's tip stays inside
//             the guide at rest at every jack setting. The solenoid pulls hardest near the end of
//             its stroke, where the dot forms, so a shorter run-up costs little force.
//   guide   = about 8 mm long (10 in 028), still 1.7 / 1.8 / 1.9 and fitted 3 mm at each end.
//   deck    = a notch under the punch axis, open to the front, that the coupler rises into.
//   table   = the key's underside is 0.15 mm higher, clear of the coupler.
// The rest is as in 028 and 027:
//   spine   = 7 mm thick between the deck and the jaw (4 in 026): a strike bends it there, and at
//             4 mm the die lifted about 0.2 mm under 20 N.
//   knobs   = only the jack screw keeps one: its head is 3 mm above the base, where no driver
//             fits. Three crush ribs grip the head. The back and carrier screws take a 2.5 mm
//             hex driver.
//   frame   = a back plate printed flat on the bed, a spine on the right, and three arms: the die
//             jaw, the deck under the table, and a shelf for the jack screw.
//   height  = the solenoid stands on a jack screw (M3 x 16, head down, in a nut in the shelf) and is
//             clamped to the back plate by two M3 x 6 through vertical slots. A knob on the jack.
//   die     = (until 031) an M3 x 20, head down, in a printed carrier on the jaw, a nut under the
//             carrier and a lock nut on top. Two M3 x 16 held the carrier.
//
// Coordinates (mm): punch axis x 0, y 0. z 0 = top of the paper table. The paper slides along y
// through the slot, with its edge on the spine at x = FENCE_X. The solenoid's back face is at
// y = FACE_Y, against the back plate, whose outer face is the print bed.
PART = "assembly";  // assembly | section | frame | table | coupler | guide | die_clip | die_cap
                    // | knob | sleeves | shims | washers | none
                    // frame_print | table_print | coupler_print | small_parts | die_parts | reprint_033   (print orientation)
DIE = "head";       // head = the screw head's hex socket is the die; cap = a printed round die on the head (previews)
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

// ---------- pin: a hardened or stainless dowel pin, the six-solenoid head's pin ----------
PIN_L     = 16;
PIN_D     = 1.5;

// ---------- coupler ----------
// Local z: 0 = the rod's end, where the pin's foot stands. An M3 nut goes into a hex pocket through
// a slot in the coupler's side (open toward -x), and the coupler screws onto the push rod: the rod
// comes up through a closed hole in the floor and threads into the nut. The pocket and the hole are
// CP_FLOAT bigger than the nut and the rod all round, and the pocket is CP_SLACK taller than the nut,
// so the coupler floats a little on the rod and the guide still sets where the pin goes. The rod in
// the closed hole keeps the nut from sliding back out of the slot, and the hex pocket keeps it from
// turning. The clamp screw comes in from -y (the front) and pushes the pin into a V.
CP_FLOAT  = 0.25;       // side play, all round; small printed holes come out about 0.05 smaller
CP_SLACK  = 0.2;        // up-and-down play over the nut
CP_HEX    = NUT_AF + 2*CP_FLOAT;   // the nut's pocket across flats; flats face +-y, a corner points +x
CP_ROD_D  = 3 + 2*CP_FLOAT;        // the rod's hole through the floor, closed
CP_FLOOR  = 2.0;        // under the nut: takes the landing at rest
CP_SKIN   = 0.2;        // one printed layer closing the pin's hole over the nut pocket
// The frame, the table, the guide and the coupler's outside were sized for version 030's coupler
// (0.5 mm float, 0.6 mm over the nut). They keep those sizes, so the frame plate didn't change.
CP_FLOAT_030 = 0.5;
CP_CAV_030   = hexd(NUT_AF) + 2*CP_FLOAT_030;
CP_R      = CP_CAV_030/2 + 1.2; // its back face (and, in 030, its half width)
CP_HALF_W = 6.0;        // half its width: wider than 030's 4.9 for thicker walls round the clamp; the
                        // frame's notch still clears it turned to the fin's stop
CP_BOT    = -NUT_T - CP_FLOOR;
CL_D      = 3.4;        // clamp screw hole
CL_Z      = 0.6 + CL_D/2 - 0.1; // clamp screw axis, 0.3 over the nut pocket's roof
CP_TOP    = CL_Z + CL_D/2 + 1.0;
CN_Y0     = -(CP_CAV_030/2 + 0.6);         // the clamp nut's pocket: 1.3 mm in front of the rod nut's
CN_Y1     = CN_Y0 - (NUT_T + NUT_CLR);
CP_FRONT  = CN_Y1 - 5.0;                   // 5 mm of wall in front of the clamp nut takes the screw's push
CL_L      = 16;         // clamp screw M3 x 16 (an M3 x 12 also reaches; an M3 x 10 is too short)
CP_BORE   = 2.0;        // the pin's hole; the clamp pushes the pin into a 90 degree V toward +y
CP_BORE_Y = -(CP_BORE/2 - PIN_D/2) * sqrt(2);   // so the clamped pin ends up on the coupler's axis
CP_FUNNEL = 4.0;        // catches the pin as it drops in
CP_FIN_W  = 2.4;        // the fin on the coupler's back that stops it turning
CP_FIN_Y1 = FACE_Y - CP_FLOAT_030 - 0.5;  // its back end, short of the back plate
STOP_D    = 6.4;        // stop sleeve round the push rod, under the coupler
RUB_T     = 1.0;        // the solenoid's rubber washer, under the sleeve (thickness not measured)
RUB_D     = 7;
STOP_HOLE = 3.4;

// ---------- height chain ----------
TIP_TARGET = 0.95;      // pin tip at full stroke: 0.7 over the paper, 0.7 into the die socket
ROD_FULL    = TIP_TARGET - PIN_L;   // the pin stands on the rod's end
SOL_TOP_NOM = ROD_FULL - ROD_IN;
JACK_RANGE  = 1.5;
SOL_TOP     = SOL_TOP_NOM + JACK;
SOL_BOT     = SOL_TOP - SOL_LEN;
SOL_BOT_NOM = SOL_TOP_NOM - SOL_LEN;
FRONT_Y     = FACE_Y - SOL_D;
STROKE_SET  = 7;        // from rest to full stroke, set by the stop sleeve
STOP_H      = (ROD_FULL + CP_BOT) - SOL_TOP_NOM - STROKE_SET - RUB_T;   // with the rubber washer under it
STOP_H_BARE = STOP_H + RUB_T;                                              // the spare, for a rig without the washer
// ribs on the back plate either side of the fin: room for the float plus 0.3 mm
RIB_X0  = CP_FIN_W/2 + CP_FLOAT_030 + 0.3;
RIB_X1  = RIB_X0 + 2;
RIB_Y0  = FACE_Y - 3.5;
RIB_Z0  = ROD_FULL - JACK_RANGE - STROKE_SET + CP_BOT - 0.5;   // under the fin at rest, jack at the bottom

function rod_top(lift) = SOL_TOP + ROD_IN - STROKE + lift;
function cp_bot(lift)  = rod_top(lift) + CP_BOT;
function tip(lift)     = rod_top(lift) + PIN_L;
REST_LIFT = SOL_TOP + RUB_T + STOP_H - cp_bot(0);
TIP_FULL  = tip(STROKE);

// ---------- table ----------
TABLE_T  = 2.6;                  // the plate the paper lies on
TABLE_X0 = -25;
TABLE_Y  = 16;                   // y -16 to 16

// ---------- knobs ----------
KN_D     = 10.5;                   // pressed over a socket head: a cap with a hex key tip, then a ring
KN_CAP   = 1.2;
KN_BORE  = HEAD_D + 0.4;         // clear of the head; three ribs grip it
KN_RIB   = HEAD_D - 0.2;         // across the ribs: they crush onto the head
KN_KEY   = 2.3;                  // into the 2.5 mm socket

// ---------- frame ----------
BACK_T   = 3;                    // the back plate; M3 x 6 reach 3 mm into the solenoid, 2 mm short of the coil
BACK_Y   = FACE_Y + BACK_T;      // the frame's back face: the print bed
FENCE_X  = 20;                   // the spine's inner face: paper fence and table stop
SPINE_X2 = 24;
SPINE_X3 = 27;                   // thicker between the deck and the jaw, where a strike bends it
SPINE_Y0 = -9;                   // the spine's front face
DECK_TOP = -TABLE_T;             // the table plate sits here
GR_FLOOR = DECK_TOP - 6;         // the key groove's floor
DECK_BOT = GR_FLOOR - 2.5;       // the coupler's roof passes 0.85 under it with the jack at its top
DECK_X0  = -16;
DECK_Y0  = -12.5;
GR_B     = 8;                    // the groove's back wall, upright
GR_F     = 4;                    // its front wall at the floor, sloping 45 degrees forward to the deck top
KEY_CLR = 0.25;
KEY_X0 = DECK_X0 + 1;
// the coupler rises into a notch under the punch axis, open to the front. Its top, with the jack at
// the top of its travel, at full stroke:
CP_TOP_HIGH = ROD_FULL + JACK_RANGE + max(CP_TOP, CL_Z + HEAD_D/2);
NOTCH_TOP = CP_TOP_HIGH + 0.4;            // the coupler's ceiling: the key's underside
NOTCH_X   = CP_R + CP_FLOAT_030 + 2.2;      // half its width: room for the few degrees the fin lets it turn
NOTCH_Y1  = CP_R + CP_FLOAT_030 + 0.8;      // its back wall
KEY_BOT   = NOTCH_TOP;                      // the table's key stops here, clear of the coupler
CP_FIN_TOP = DECK_BOT - 0.4 - (ROD_FULL + JACK_RANGE);   // the coupler's fin stays under the deck at full stroke
JAW_BOT  = 5;                    // the die jaw over the paper slot
JAW_TOP  = 12;
JAW_X0   = -15;
JAW_Y0   = -9;
JAW_HOLE = 9.5;                  // the die, the pin guide and the pin come out through this
CAR_SCREWS = [[-10, 0], [10, 0]];  // holes and nut slots for version 031's carrier screws, now unused
CAR_NUT_TOP = 10;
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
// the table's screw: M3 x 16 along x, in from the right through the spine, into a nut in the key.
// The nut slides into a slot in the key's back face, with a hex corner toward the back: pushed home
// it sits on the screw's axis, and the groove's back wall keeps it within 0.3 mm of there. Its flats
// lie on the slot's floor and roof, and the end of the slot is a V round its front corners, so it
// can't turn. In 031 the floor under it was 0.6 mm and gave way: the nut spun.
SCR_Z    = KEY_BOT + 0.6 + (NUT_AF + NUT_CLR)/2;      // as in 031: the frame's hole is here
TNUT_SLOT = NUT_AF + 0.2;                               // the slot's height: 0.1 over each flat
TPAD_X0  = 10;                                          // from here to the key's end, the key reaches
TPAD_BOT = GR_FLOOR + 0.15;                             // down to 0.15 over the groove floor, so the
                                                        // floor under the nut is 0.9 and rests on the frame
SCR_Y    = GR_B - KEY_CLR - hexd(NUT_AF)/2 - 0.05;     // the nut's back corner just inside the key
TNUT_X1  = FENCE_X - 2;          // the nut's bearing face, 2 mm inside the key's end
TSCR_L   = 16;

// ---------- pin guide ----------
// It goes into the table from below, before the table slides in, and stops in a cone at the top, so
// the pin dragging it up at each strike pushes it into its seat. Three ribs in the table's hole grip
// its tube so it can't drop out. Its top sits 0.05 under the paper face.
GD_FITS  = [1.5, 1.55, 1.6, 1.65]; // one to four grooves; version 031's 1.7 to 2.0 all printed loose
GD_BORE  = 1.6;
GD_BAND  = 3;                    // the bore is fitted only this far in from each end
GD_RELIEF = 2.6;                 // and looser between, so less of it can bind or fill with strings
GD_TUBE  = 6.0;
GD_TOPD  = 4.0;                  // its top face; a 45 degree cone from there out to the tube
GD_TOP   = -0.05;
GD_CONE_H = (GD_TUBE - GD_TOPD) / 2;
GD_BOT   = ROD_FULL + JACK_RANGE + CP_TOP + 0.4;   // just clear of the coupler at full stroke, jack at the top
TB_HOLE  = GD_TUBE + 0.4;        // the table's hole for the tube, with three ribs that crush 0.1 a side
TB_RIB   = GD_TUBE - 0.2;

// ---------- die ----------
// The die screw, an M3 x 20, hangs head down through the jaw's hole. A printed clip slides onto the jaw
// from the front: its lower arm under the jaw, its upright against the jaw's front face, its upper arm
// on top. The screw's head slides into a channel in the lower arm, open at the back, with two crush
// ribs along each side that grip the head. A strike pushes the head up against the channel's roof and
// the roof against the jaw: plastic in compression, no thread. Between strikes the ribs hold the head
// up and the upper arm holds the clip up. One nut on the upper arm only holds the clip where it was
// lined up with the pin: the clip slides along the jaw (x) and the head along the channel (y).
// The roof's thickness sets the gap over the paper, so the clip comes in sizes. Clip local frame =
// assembly frame with the clip pushed home and the die on the punch axis.
DIE_L    = 20;                   // M3 x 20: through both nuts with 4.5 mm to spare
SOCKET_AF = 2.5;
SOCKET_T  = 1.3;
CAP_F    = 0.6;                  // a printed die cap's floor, under the head
CAP_RING = HEAD_H - 0.2;         // its ring covers the head, short of the head's top, which bears on the roof
CAP_D    = HEAD_D + 0.4 + 2.0;   // 1 mm walls
CAP_HOLES = [1.9, 2.1, 2.3];     // round die holes, one to three notches; pin 1.5 + two papers is about 2.0
CL_HEAD  = [1.4, 1.6, 1.8];      // roof thickness for the head's socket as the die: gaps 0.6, 0.4, 0.2
CL_CAP   = [0.8, 1.0, 1.2];      // for a die cap (0.6 floor): gaps 0.6, 0.4, 0.2
CL_ROOF  = DIE == "cap" ? CL_CAP[1] : CL_HEAD[1];
CL_W     = 14;                   // the roof, along x: it bears on the jaw beside the 9.5 hole and in front
                                 // of and behind it
CL_ARM_W = 9.5;                  // the upright and the upper arm
CL_UP_T  = 1.6;                  // the upright, in front of the jaw
CL_Y0    = JAW_Y0 - CL_UP_T;     // its front face; it prints on this face
CL_Y1    = 7;                    // the arms' back ends, where the channel and slots open. The shank can't
                                 // go further back than 3.25 in the jaw's hole, so the head can't reach it
CL_ADJ   = 2;                    // the die can move this far forward of the axis; back, to the hole's edge
CL_CLR   = 0.1;                  // the clip's opening over the jaw's 7 mm
CL_UA_T  = 2.5;                  // the upper arm's floor, on top of the jaw: the lower nut bears on it
// Two nuts lock the die screw. A nut can only loosen by turning on the screw, and in 031 each strike let
// it turn a little until the screw dropped. Here the lower nut is snugged down by hand, then a printed
// lock drops over it: a plate with a 12-point hole that fits the nut at any 30 degrees, held from
// turning between two rails on the upper arm. The upper nut is then tightened hard down onto the lower
// one, steel on steel, which locks the screw to it. Neither nut can turn, so the screw can't move. The
// lock slides along the rails, so the die can still be lined up. One tool: pliers on the upper nut.
CL_UA_W  = 12;                   // the upper arm's width, with the rails
CL_RAIL  = [1.2, 1.6];           // the rails along its edges: width, height
NL_T     = 1.6;                  // the lock: as thick as the rails, under the lower nut's top
NL_W     = CL_UA_W - 2*CL_RAIL[0] - 0.2;
NL_L     = 10;
NL_HOLE  = NUT_AF + 0.15;        // the 12-point hole across flats
CL_GRIP  = 2.0;                  // the channel's walls reach this far down the head (or cap); the rest shows
CL_WALL  = 2.0;                  // the channel's side walls
CL_RIB   = 0.15;                 // each rib reaches this far into the head (knob: 0.1); heads are 5.3 to 5.5
CL_CAP_RIB = 0.15;               // and into a cap
function cl_chan(cap) = (cap ? CAP_D : HEAD_D) + 0.4;           // the channel's width
function cl_die_h(cap) = HEAD_H + (cap ? CAP_F : 0);             // roof to die face
function cl_face(roof, cap) = JAW_BOT - roof - cl_die_h(cap);   // die face height in the assembly
DIE_FACE_Z = cl_face(CL_ROOF, DIE == "cap");                    // as modeled: 0.4
WASHER   = [9, 3.4, 1.0];            // under each back screw's head: the slots leave only 0.75 mm lips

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
            // ribs that keep the coupler from turning, from above the solenoid up to the deck; their
            // front ends are cut at 45 degrees to lead the fin in
            for (s = [-1, 1]) hull() {
                box([s > 0 ? RIB_X0 + 1 : -RIB_X1, RIB_Y0, RIB_Z0], [s > 0 ? RIB_X1 : -RIB_X0 - 1, FACE_Y + 0.01, DECK_BOT + 0.01]);
                box([s > 0 ? RIB_X0 : -RIB_X1, RIB_Y0 + 1, RIB_Z0], [s > 0 ? RIB_X1 : -RIB_X0, FACE_Y + 0.01, DECK_BOT + 0.01]);
            }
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
        // the notch the coupler rises into: the deck's floor and its front part are cut away under
        // the punch axis, so it prints as two prongs with nothing bridging. The table's key stops above it.
        box([-NOTCH_X, DECK_Y0 - 1, DECK_BOT - 1], [NOTCH_X, NOTCH_Y1, DECK_TOP + 1]);
        // the table screw, out through the spine
        xhole(3.4, FENCE_X - 1, SPINE_X3 + 1, SCR_Y, SCR_Z);
        // the jaw's hole, for the die screw and, with the die out, the pin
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
            intersection() {
                translate([KEY_X0, 0, 0]) rotate([90, 0, 90]) linear_extrude(height = FENCE_X - KEY_X0)
                    offset(delta = -KEY_CLR) polygon(groove_pts(-0.5));
                union() {
                    translate([KEY_X0 - 1, -50, KEY_BOT]) cube([100, 100, 50]);
                    // under the nut, past the coupler's notch, the key reaches nearer the groove floor
                    translate([TPAD_X0, -50, TPAD_BOT]) cube([100, 100, 50]);
                }
            }
        }
        // the guide's hole: a cone at the top that it stops in, then the hole for its tube, ribbed
        // (3.9 across at the paper face, so the guide's 4.0 top stops 0.05 under it)
        translate([0, 0, 0.01]) mirror([0, 0, 1]) cylinder(d1 = GD_TOPD + 2*GD_TOP - 0.02, d2 = TB_HOLE, h = (TB_HOLE - GD_TOPD - 2*GD_TOP + 0.02)/2);
        difference() {
            translate([0, 0, GR_FLOOR - 1]) cylinder(d = TB_HOLE, h = -GR_FLOOR + GD_TOP - GD_CONE_H + 1);
            for (k = [0:2]) rotate([0, 0, k*120 + 90]) translate([TB_RIB/2, -0.4, GR_FLOOR - 2]) cube([1, 0.8, 20]);
        }
        // the screw's nut, slid in from the key's back face, a hex corner first; closed underneath
        hull() for (y = [SCR_Y, GR_B + 1]) translate([TNUT_X1 - NUT_T - NUT_CLR, y, SCR_Z]) rotate([0, 90, 0]) rotate([0, 0, 90])
            cylinder(d = hexd(TNUT_SLOT), h = NUT_T + NUT_CLR, $fn = 6);
        // the screw's hole, from the key's end through the nut and on, for an M3 x 16 or x 20; its
        // roof is pointed toward the key's underside, which is up as the table prints
        translate([FENCE_X + 1, SCR_Y, SCR_Z]) rotate([0, -90, 0]) linear_extrude(height = FENCE_X + 1 - 6) hull() {
            circle(d = 3.4); translate([-3.4/2 * sqrt(2), 0]) square(0.01, center = true); }
        // spacing ticks along y: 2.5 mm dot pitch and 6.0 mm cell pitch, zero on the axis
        for (i = [-6:6]) translate([TABLE_X0 + 1, 2.5*i - 0.25, -0.4]) cube([4, 0.5, 1]);
        for (j = [-2:2]) translate([TABLE_X0 + 6, 6*j - 0.3, -0.4]) cube([j == 0 ? 8 : 4, 0.6, 1]);
        under_label("32", [TABLE_X0 + 12, -TABLE_Y + 5], -TABLE_T);
    }
}
module under_label(s, xy, z) translate([xy[0], xy[1], z - 0.01]) mirror([1, 0, 0])
    linear_extrude(height = 0.61) text(s, size = 4, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");

// ================================================================ pin guide
// It prints top down, so the cones between the fitted ends and the looser middle are 45 degrees, and
// so is the cone at its top, which widens away from the bed.
module guide(bore = GD_BORE, marks = 0) {
    rk = (GD_RELIEF - bore) / 2;   // the cones' height at 45 degrees
    difference() {
        union() {
            translate([0, 0, GD_TOP - GD_CONE_H]) cylinder(d1 = GD_TUBE, d2 = GD_TOPD, h = GD_CONE_H);
            translate([0, 0, GD_BOT]) cylinder(d = GD_TUBE, h = GD_TOP - GD_CONE_H - GD_BOT + 0.01);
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

// ================================================================ coupler
// Local z: 0 = the rod's end, where the pin's foot stands. Prints standing, as modeled: the nut
// pocket's roof is a short bridge, closed by one layer over the pin's hole (a bridge with a small hole
// in it sags into the hole), the clamp nut drops into an open pocket, the screw hole has a pointed roof
// cut flat.
// A hole along y with a pointed roof, from y0 to y1, at height z, cut flat at z + cap. SUBTRACTIVE.
module yhole(d, y0, y1, z, cap) intersection() {
    translate([0, y1, z]) rotate([90, 0, 0]) linear_extrude(height = y1 - y0) hull() {
        circle(d = d); translate([0, d/2 * sqrt(2)]) square(0.01, center = true); }
    translate([-d, y0 - 1, z - d]) cube([2*d, y1 - y0 + 2, d + cap]);
}
// skin = true is the coupler as printed; the default shows it assembled, the skin punched by the pin.
module coupler(skin = false) {
    difference() {
        union() {
            hull() for (x = [-CP_HALF_W + 1, CP_HALF_W - 1], y = [CP_FRONT + 1, CP_R - 1]) translate([x, y, CP_BOT]) cylinder(r = 1, h = CP_TOP - CP_BOT);
            // the fin that runs between the back plate's ribs
            translate([-CP_FIN_W/2, CP_R - 1, CP_BOT]) cube([CP_FIN_W, CP_FIN_Y1 - CP_R + 1, CP_FIN_TOP - CP_BOT]);
        }
        // the rod's nut: a hex pocket, flats toward +-y, and the slot it goes in through, open toward
        // -x. Pushed in, the nut's corner sits in the pocket's +x corner, on the coupler's axis.
        hull() {
            translate([0, 0, -NUT_T]) cylinder(d = hexd(CP_HEX), h = NUT_T + CP_SLACK, $fn = 6);
            translate([-CP_HALF_W - 1, -CP_HEX/2, -NUT_T]) cube([0.01, CP_HEX, NUT_T + CP_SLACK]);
        }
        // the rod's hole through the floor, closed all round
        translate([0, 0, CP_BOT - 1]) cylinder(d = CP_ROD_D, h = CP_FLOOR + 1.01);
        // the pin's hole, with its V toward +y, from one layer over the nut pocket's roof to the top;
        // a funnel on top. That layer prints as a plain bridge over the pocket; the pin punches through it.
        translate([0, CP_BORE_Y, skin ? CP_SLACK + CP_SKIN : 0]) linear_extrude(height = CP_TOP + 1) hull() {
            circle(d = CP_BORE, $fn = 24); translate([0, CP_BORE/2 * sqrt(2)]) square(0.01, center = true); }
        translate([0, CP_BORE_Y, CP_TOP - (CP_FUNNEL - CP_BORE)/2]) cylinder(d1 = CP_BORE, d2 = CP_FUNNEL, h = (CP_FUNNEL - CP_BORE)/2 + 0.01);
        // the clamp screw, from the front face to the pin
        yhole(CL_D, CP_FRONT - 1, CP_BORE_Y, CL_Z, CL_D/2);   // roof cut flat 0.2 over the screw: 1 mm of plastic above it
        // the clamp nut, dropped in from the top, a corner down: flats to the sides, so the slot is only
        // as wide as the nut across flats and the walls beside it stay thick
        hull() for (z = [CL_Z, CP_TOP + 4]) translate([0, CN_Y0, z]) rotate([90, 0, 0]) rotate([0, 0, 90])
            cylinder(d = hexd(NUT_AF + NUT_CLR), h = CN_Y0 - CN_Y1, $fn = 6);
    }
}

// ================================================================ die
// The clip, in assembly coordinates with it pushed home and the die on the axis. Prints on the upright's
// front face: the arms, the channel and its ribs all stand straight up off it, so nothing overhangs.
// The roof's thickness, in tenths of a mm, is cut into that face.
module die_clip(roof = CL_ROOF, cap = DIE == "cap") {
    ch    = cl_chan(cap);
    rbot  = JAW_BOT - roof;                    // the roof's underside: the head's top bears on it
    bbot  = cl_face(roof, cap) + 1.0;          // the channel walls' bottom: 1 mm of the die shows below
    reach = 0.2 + (cap ? CL_CAP_RIB : CL_RIB); // a rib's height off the channel wall
    top   = JAW_TOP + CL_CLR + CL_UA_T;
    uw    = max(CL_ARM_W, ch + 2*CL_WALL);
    difference() {
        union() {
            box([-CL_W/2, CL_Y0, rbot], [CL_W/2, CL_Y1, JAW_BOT]);                          // lower arm: the roof
            box([-ch/2 - CL_WALL, CL_Y0, bbot], [ch/2 + CL_WALL, CL_Y1, rbot + 0.01]);      // the channel's walls
            box([-uw/2, CL_Y0, rbot], [uw/2, JAW_Y0, top]);                                 // upright
            box([-CL_UA_W/2, CL_Y0, JAW_TOP + CL_CLR], [CL_UA_W/2, CL_Y1, top]);            // upper arm
            for (sx = [-1, 1]) box([sx > 0 ? CL_UA_W/2 - CL_RAIL[0] : -CL_UA_W/2, CL_Y0, top - 0.01],
                                   [sx > 0 ? CL_UA_W/2 : -CL_UA_W/2 + CL_RAIL[0], CL_Y1, top + CL_RAIL[1]]);   // the lock's rails
        }
        // the channel: closed at the front, round there, open at the back with a flared mouth
        difference() {
            hull() {
                translate([0, -CL_ADJ, bbot - 1]) cylinder(d = ch, h = rbot - bbot + 1);
                box([-ch/2, CL_Y1 - 0.8, bbot - 1], [ch/2, CL_Y1 + 1, rbot]);
            }
            // two crush ribs along each side, tapered at the mouth
            for (sx = [-1, 1], z = [bbot + 0.5, rbot - 0.5]) hull() {
                box([sx*(ch/2 + 0.01), -CL_ADJ, z - 0.4], [sx*(ch/2 - reach), CL_Y1 - 1.2, z + 0.4]);
                box([sx*(ch/2 + 0.01), -CL_ADJ, z - 0.4], [sx*(ch/2 - 0.01), CL_Y1 - 0.3, z + 0.4]);
            }
        }
        hull() {
            box([-ch/2, CL_Y1 - 0.8, bbot - 1], [ch/2, CL_Y1 - 0.79, rbot]);
            box([-ch/2 - 0.6, CL_Y1 + 0.01, bbot - 1], [ch/2 + 0.6, CL_Y1 + 0.02, rbot]);
        }
        // the shank's slots through the roof and the upper arm
        for (z = [[rbot - 1, JAW_BOT + 1], [JAW_TOP - 1, top + 1]]) hull() {
            translate([0, -CL_ADJ, z[0]]) cylinder(d = 3.4, h = z[1] - z[0]);
            box([-1.7, CL_Y1, z[0]], [1.7, CL_Y1 + 1, z[1]]);
        }
        // the size, cut into the front face
        translate([0, CL_Y0 + 0.4, (rbot + top)/2]) rotate([90, 0, 0]) linear_extrude(height = 0.41)
            text(str(round(roof*10)), size = 4, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
    }
}
// The nut lock, local z 0 = its underside, on the upper arm, centered on the screw. Prints flat.
module nut_lock() difference() {
    translate([-NL_W/2, -NL_L/2, 0]) cube([NL_W, NL_L, NL_T]);
    for (a = [0, 30]) rotate([0, 0, a]) translate([0, 0, -1]) cylinder(d = hexd(NL_HOLE), h = NL_T + 2, $fn = 6);
}
module clip_print(roof, cap) translate([0, 0, -CL_Y0]) rotate([90, 0, 0]) die_clip(roof, cap);
// A printed die: a cup pressed onto the die screw's head from below, a round hole in its floor. Local
// z 0 = its face. Prints face down, so the hole is on the bed face. Notches on its rim give the size.
module die_cap(hole = CAP_HOLES[1], marks = 0) difference() {
    cylinder(d = CAP_D, h = CAP_F + CAP_RING);
    translate([0, 0, -1]) cylinder(d = hole, h = CAP_F + 2, $fn = 48);
    translate([0, 0, CAP_F]) difference() {
        cylinder(d = HEAD_D + 0.4, h = CAP_RING + 1);
        for (k = [0:2]) rotate([0, 0, k*120 + 30]) translate([KN_RIB/2, -0.4, -1]) cube([1, 0.8, CAP_RING + 3]);
    }
    translate([0, 0, CAP_F + CAP_RING - 0.4]) cylinder(d1 = HEAD_D + 0.4, d2 = HEAD_D + 1.0, h = 0.41);
    if (marks > 0) for (k = [1:marks]) rotate([0, 0, 90 + 25*(k - 2)]) translate([CAP_D/2, 0, CAP_F + CAP_RING - 0.6]) cube([1.2, 0.8, 2], center = true);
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

module ring(w) difference() { cylinder(d = w[0], h = w[2]); translate([0, 0, -1]) cylinder(d = w[1], h = w[2] + 2); }
module sleeve(h) difference() { cylinder(d = STOP_D, h = h); translate([0, 0, -1]) cylinder(d = STOP_HOLE, h = h + 2); }
module sleeves() for (k = [0, 1]) translate([k*(STOP_D + 3), 0, 0]) sleeve(k == 0 ? STOP_H : STOP_H_BARE);
module washers() for (k = [0:1]) translate([k*12, 0, 0]) ring(WASHER);
SHIMS = [2.5, 5, 10];
module shims() for (k = [0:len(SHIMS) - 1]) translate([k*14, 0, 0]) cube([SHIMS[k], 40, 2]);

// The coupler in print orientation: standing, its floor on the bed
module coupler_print() translate([0, 0, -CP_BOT]) coupler(skin = true);
// Small parts on one plate, at least 3 mm apart: one coupler, four guides, two stop
// sleeves, two back-screw washers and the jack screw's knob.
// Columns along x: the coupler (x -6 to 6, y -12 to 11.5), the sleeves over the washers, the knob;
// the guides in a row behind.
module guides_print() for (k = [0:3]) translate([k*12, 0, 0]) translate([0, 0, GD_TOP]) mirror([0, 0, 1]) guide(GD_FITS[k], k + 1);
module small_parts() {
    coupler_print();
    translate([0, 20, 0]) guides_print();
    for (k = [0:1]) translate([16.5 + 12*k, 0, 0]) {
        translate([0, -8, 0]) sleeve(k == 0 ? STOP_H : STOP_H_BARE);
        translate([0, 4, 0]) ring(WASHER);
    }
    translate([47.5, 0, 0]) knob();
}
// The die parts: the head's three clips (1.4, 1.6, 1.8), the cap's 1.0 clip and three die caps. The caps
// are tested on 65 lb cardstock only (test plan, tests 1 and 6), so the 0.8 and 1.2 cap clips are left off.
module die_parts() {
    for (i = [0:3]) translate([(i % 2)*17, floor(i/2)*17, 0]) clip_print(i < 3 ? CL_HEAD[i] : CL_CAP[1], i == 3);
    for (k = [0:2]) translate([38, -9 + 11*k, 0]) die_cap(CAP_HOLES[k], k + 1);
    translate([38, 26, 0]) nut_lock();
}
// What a version 031 rig needs to run: the table, the guides and the 16 die clip and the nut lock. The other clips and the
// die caps are on the die parts plate, for later (Bryan asked to cut the print time: 26 min, not 42).
module reprint_033() {
    rotate([180, 0, 0]) table();
    translate([-20, -30, 0]) guides_print();
    translate([32, -12, 0]) clip_print(CL_HEAD[1], false);
    translate([47, -12, 0]) nut_lock();
}

// ================================================================ hardware (previews)
module hexnut() difference() { cylinder(d = hexd(NUT_AF), h = NUT_T, $fn = 6); translate([0, 0, -1]) cylinder(d = 2.5, h = NUT_T + 2); }
module socket_screw(L) difference() {   // head down, at z 0 to HEAD_H, shank up
    union() { cylinder(d = HEAD_D, h = HEAD_H); translate([0, 0, HEAD_H]) cylinder(d = 3, h = L); }
    translate([0, 0, -0.01]) cylinder(d = hexd(SOCKET_AF), h = SOCKET_T + 0.01, $fn = 6);
}
module pin(lift = 0) translate([0, 0, rod_top(lift)]) {   // standing on the rod's end, domed end up
    cylinder(d = PIN_D, h = PIN_L - PIN_D/2, $fn = 24);
    translate([0, 0, PIN_L - PIN_D/2]) sphere(d = PIN_D, $fn = 24);
}
module rod_nut(lift = 0) translate([0, 0, rod_top(lift) - NUT_T]) hexnut();   // level with the rod's end, on the coupler's floor
// the clamp screw, its end on the pin, and its nut against the front of its pocket
module clamp_screw(lift = 0) translate([0, -PIN_D/2 - HEAD_H - CL_L, rod_top(lift) + CL_Z]) rotate([-90, 0, 0]) socket_screw(CL_L);
module clamp_nut(lift = 0) translate([0, CN_Y1, rod_top(lift) + CL_Z]) rotate([-90, 0, 0]) rotate([0, 0, 90]) hexnut();
module rubber_washer() translate([0, 0, SOL_TOP]) difference() {
    cylinder(d = RUB_D, h = RUB_T); translate([0, 0, -1]) cylinder(d = 3.2, h = RUB_T + 2); }
module stop_sleeve() translate([0, 0, SOL_TOP + RUB_T]) difference() {
    cylinder(d = STOP_D, h = STOP_H); translate([0, 0, -1]) cylinder(d = STOP_HOLE, h = STOP_H + 2); }
// the die screw, head down, its head against the clip's roof; with DIE = "cap", a printed die on the head
DIE_HEAD_Z = JAW_BOT - CL_ROOF - HEAD_H;
module die_screw() translate([0, 0, DIE_HEAD_Z]) socket_screw(DIE_L);
module die_cap_on() if (DIE == "cap") translate([0, 0, DIE_HEAD_Z - CAP_F]) die_cap();
module die_clip_in() die_clip();
// the nut on the clip's upper arm
module die_nuts() for (k = [0, 1]) translate([0, 0, JAW_TOP + CL_CLR + CL_UA_T + k*NUT_T]) rotate([0, 0, 30]) hexnut();
module nut_lock_on() translate([0, 0, JAW_TOP + CL_CLR + CL_UA_T]) nut_lock();
// back screws: M3 x 6 through the plate, a printed washer under each head; they reach 2 mm into the
// solenoid, its plate's thickness
module back_screws() for (k = [0, 1]) translate([(2*k - 1)*SOL_HOLE_X, BACK_Y, SOL_TOP - SOL_HOLE_DZ[k]]) {
    rotate([-90, 0, 0]) ring(WASHER);
    translate([0, WASHER[2] + HEAD_H, 0]) rotate([90, 0, 0]) socket_screw(6);
}
// jack screw, head down, its tip on the bottom plate; its nut in the shelf
JACK_HEAD_Z = SOL_BOT - JACK_L - HEAD_H;
module jack() translate([JACK_XY[0], JACK_XY[1], 0]) {
    translate([0, 0, JACK_HEAD_Z]) socket_screw(JACK_L);
    translate([0, 0, SH_TOP - (SH_T - NUT_T - NUT_CLR)/2 - NUT_T]) rotate([0, 0, 30]) hexnut();
}
module jack_knob() translate([JACK_XY[0], JACK_XY[1], JACK_HEAD_Z - KN_CAP]) knob();
// the table's screw, in from the right with the table home, and its nut, slid in with the table
module table_screw() translate([SPINE_X3 + HEAD_H, SCR_Y, SCR_Z]) rotate([0, -90, 0]) socket_screw(TSCR_L);
module table_nut() translate([TNUT_X1 - NUT_T, SCR_Y, SCR_Z]) rotate([0, 90, 0]) rotate([0, 0, 90]) hexnut();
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
        color("Silver")          table_nut();
    }
    if (TABLE_IN == 1) color("DarkGray") table_screw();
    color("Orange")          guide();
    color("Orange")          die_clip_in();
    color("Orange")          die_cap_on();
    color("Silver")          die_screw();
    color("Silver")          die_nuts();
    color("Orange")          nut_lock_on();
    color("DarkGray")        back_screws();
    color("Silver")          jack();
    color("Orange")          jack_knob();
    color("DimGray")         sol_frame();
    color("Chocolate")       sol_coil();
    color("Silver")          plunger(lift);
    color("Silver")          spring(lift);
    color("DimGray")         rubber_washer();
    color("Goldenrod")       stop_sleeve();
    color("Gold")            translate([0, 0, rod_top(lift)]) coupler();
    color("Silver")          rod_nut(lift);
    color("DarkGray")        clamp_screw(lift);
    color("Silver")          clamp_nut(lift);
    color("Gainsboro")       pin(lift);
    color("White", 0.9)      paper();
}

// print orientation
if (PART == "frame_print")   translate([0, 0, BACK_Y]) rotate([-90, 0, 0]) frame();   // back face on the bed
if (PART == "table_print")   rotate([180, 0, 0]) table();
if (PART == "coupler_print") coupler_print();
if (PART == "small_parts")   small_parts();
if (PART == "die_parts")     die_parts();
if (PART == "reprint_033")   reprint_033();

if (PART == "assembly")  assembly();
if (PART == "section")   difference() { assembly(); translate([-100, -200, -200]) cube([300, 200, 400]); }
if (PART == "frame")     frame();
if (PART == "table")     table();
if (PART == "coupler")   coupler();
if (PART == "guide")     guide();
if (PART == "die_clip")  die_clip();
if (PART == "die_cap")   die_cap();
if (PART == "knob")      knob();
if (PART == "sleeves")   sleeves();
if (PART == "shims")     shims();
if (PART == "washers")   washers();

echo(str("v033: stroke ", STROKE - REST_LIFT, ", tip at full ", TIP_FULL, ", at rest ", tip(REST_LIFT),
         " (guide ", GD_BOT, " to ", GD_TOP, ", lower band to ", GD_BOT + GD_BAND, ")",
         "; coupler ", CP_BOT, " to ", CP_TOP, " from the rod end, top at full ", rod_top(STROKE) + CP_TOP, " (notch top ", NOTCH_TOP, ", key bottom ", KEY_BOT, ")",
         "; coupler side play ", CP_FLOAT, " (nut pocket ", CP_HEX, " across flats, rod hole ", CP_ROD_D, "), over the nut ", CP_SLACK,
         "; clamp screw z ", CL_Z, ", head under/front ", -PIN_D/2 - CL_L, "/", -PIN_D/2 - CL_L - HEAD_H, ", nut ", CN_Y1, " to ", CN_Y0, ", front face ", CP_FRONT,
         "; stop sleeve ", STOP_H, " (bare ", STOP_H_BARE, "), coupler bottom at rest ", cp_bot(REST_LIFT),
         "; fin top ", CP_FIN_TOP, " to ", CP_FIN_Y1, ", ribs x ", RIB_X0, " to ", RIB_X1, ", y from ", RIB_Y0, ", z ", RIB_Z0, " to ", DECK_BOT, "; notch half width ", NOTCH_X,
         "; solenoid top ", SOL_TOP, ", bottom ", SOL_BOT, "; shelf ", SH_BOT, " to ", SH_TOP, "; jack head ", JACK_HEAD_Z, " to ", JACK_HEAD_Z + HEAD_H,
         ", knob bottom ", JACK_HEAD_Z - KN_CAP, "; tail bottom at rest ", SOL_BOT - TAIL + REST_LIFT, ", base top ", Z_BASE,
         "; die (", DIE, ") face ", DIE_FACE_Z, " under roof ", CL_ROOF, " (head top ", JAW_BOT - CL_ROOF, ", clip walls from ", DIE_FACE_Z + 1, ", upper arm ", JAW_TOP + CL_CLR, " to ", JAW_TOP + CL_CLR + CL_UA_T, "), screw end past the upper nut ", DIE_HEAD_Z + HEAD_H + DIE_L - (JAW_TOP + CL_CLR + CL_UA_T + 2*NUT_T),
         ", clip faces for roofs ", [for (r = CL_HEAD) cl_face(r, false)], " head, ", [for (r = CL_CAP) cl_face(r, true)], " cap",
         "; guide ", GD_BOT, " to ", GD_TOP, ", bores ", GD_FITS, "; table nut slot floor ", SCR_Z - TNUT_SLOT/2 - TPAD_BOT, ", 0.15 over the groove floor",
         "; back screws reach ", BACK_Y + WASHER[2] - 6, " (solenoid face ", FACE_Y, ", its plate's inside ", FACE_Y - PLATE_T, ")",
         "; table screw y ", SCR_Y, " z ", SCR_Z, ", nut slot ", SCR_Z - TNUT_SLOT/2, " to ", SCR_Z + TNUT_SLOT/2,
         " (key bottom ", KEY_BOT, ", table underside ", DECK_TOP, "), tip x ", SPINE_X3 - TSCR_L, " (nut ", TNUT_X1 - NUT_T, " to ", TNUT_X1, ")",
         "; frame height ", JAW_TOP - Z_BASE + BASE_T));
