"""Render the build guide's step pictures from the latest test rig model into
concepts/test-rig/media/build/. The part being added in each step is orange.
Run after any change to the model: python3 tools/build_guide_images.py"""
import subprocess
import tempfile
from pathlib import Path

from PIL import Image, ImageChops

ROOT = Path(__file__).resolve().parent.parent
RIG = ROOT / "concepts" / "test-rig"
MODEL = sorted((RIG / "cad").glob("punch_rig_*.scad"))[-1]
OUT = RIG / "media" / "build"

# Scenes: (file name, camera rotation x/y/z, OpenSCAD body). New parts are DarkOrange, arrows red.
# ARROW defines arrow(from, to, w): a red arrow showing where a part moves.
ARROW = ('module arrow(a, b, w = 1) { v = b - a; L = norm(v); color("Red") translate(a)'
         ' rotate([0, acos(v[2]/L), atan2(v[1], v[0])]) { cylinder(d = w, h = L - 3*w); translate([0, 0, L - 3*w]) cylinder(d1 = 2.6*w, d2 = 0, h = 3*w); } }')
SOL = 'color("DimGray") sol_frame(); color("Chocolate") sol_coil();'
PLG = 'color("Silver") plunger(REST_LIFT); color("Silver") spring(REST_LIFT); color("DimGray") rubber_washer(); color("Goldenrod") stop_sleeve();'
CPN = 'translate([0, 0, rod_top(REST_LIFT)]) coupler(); rod_nut(REST_LIFT); clamp_screw(REST_LIFT); clamp_nut(REST_LIFT);'
PIN = 'pin(REST_LIFT);'
# cut away everything in front of y = 0, to show the guide and the pin
HALF = 'difference() { children(); translate([-200, -400, -200]) cube([400, 400, 400]); }'
NUTS = 'translate([JACK_XY[0], SH_Y0 - 12, SH_TOP - (SH_T - NUT_T - NUT_CLR)/2 - NUT_T]) rotate([0, 0, 30]) hexnut();'
STEPS = {
    # the jack screw's nut goes into its slot from the front of the shelf
    "3-frame-nuts": ((65, 0, 330), 'color("SteelBlue") frame(); color("DarkOrange") { ' + NUTS + ' }' +
                     'arrow([JACK_XY[0], SH_Y0 - 9, SH_TOP - 2], [JACK_XY[0], SH_Y0 + 3, SH_TOP - 2], 0.8);'),
    # the jack screw, with its knob, goes up through its nut from below
    "4-jack": ((70, 0, 330), 'color("SteelBlue") intersection() { frame(); translate([-60, -80, Z_BASE - 10]) cube([120, 160, SH_TOP - Z_BASE + 14]); }'
              'color("Silver") translate([JACK_XY[0], JACK_XY[1], SH_TOP - (SH_T - NUT_T - NUT_CLR)/2 - NUT_T]) rotate([0, 0, 30]) hexnut();'
              'color("DarkOrange") translate([0, 0, -8]) { translate([JACK_XY[0], JACK_XY[1], JACK_HEAD_Z]) socket_screw(JACK_L); jack_knob(); }'
              'arrow([JACK_XY[0] - 9, JACK_XY[1], JACK_HEAD_Z - 10], [JACK_XY[0] - 9, JACK_XY[1], JACK_HEAD_Z + 2], 0.8);'),
    # the rod's nut goes into the slot in the coupler's side; then the coupler screws down onto the push rod
    "5-coupler": ((70, 0, 330), SOL + PLG +
                 'translate([0, 0, 12]) { color("DarkOrange") translate([0, 0, rod_top(REST_LIFT)]) coupler();'
                 ' color("Gold") { clamp_screw(REST_LIFT); clamp_nut(REST_LIFT); translate([-12, 0, 0]) rod_nut(REST_LIFT); } }'
                 'arrow([-24, 0, rod_top(REST_LIFT) + 12 - NUT_T/2], [-15.5, 0, rod_top(REST_LIFT) + 12 - NUT_T/2], 0.7);'
                 'arrow([0, 0, rod_top(REST_LIFT) + 31], [0, 0, rod_top(REST_LIFT) + 19], 0.8);'),
    # the solenoid, with the coupler on, slides in from the front
    "6-slide-in": ((65, 0, 330), 'color("SteelBlue") frame(); color("Silver") { jack(); jack_knob(); } translate([0, -45, 0]) { color("DarkOrange") sol_frame(); color("Chocolate") sol_coil();' + PLG + ' color("Gold") { ' + CPN + ' } }'
                   'arrow([0, -80, SOL_TOP - 13], [0, -55, SOL_TOP - 13], 1.2);'),
    # the two clamp screws through the back plate
    "7-back-screws": ((65, 0, 205), 'color("SteelBlue") frame();' + SOL + 'color("Silver") plunger(REST_LIFT);'
                      'translate([0, 14, 0]) color("DarkOrange") back_screws();'
                      'for (k = [0, 1]) arrow([(2*k - 1)*SOL_HOLE_X, BACK_Y + 34, SOL_TOP - SOL_HOLE_DZ[k]], [(2*k - 1)*SOL_HOLE_X, BACK_Y + 24, SOL_TOP - SOL_HOLE_DZ[k]], 1);'),
    # the table from below and behind: the guide goes up into its hole, and the nut into the slot in
    # the back of the key, a corner first
    "8-table-nut": ((115, 0, 140), 'color("LightSteelBlue") table(); color("DarkOrange") translate([0, 0, -14]) guide();'
                    'color("Gold") translate([0, 13, 0]) table_nut();'
                    'arrow([0, 0, -36], [0, 0, -25], 0.8);'
                    'arrow([TNUT_X1 - 1.2, SCR_Y + 25, SCR_Z], [TNUT_X1 - 1.2, SCR_Y + 16, SCR_Z], 0.7);'),
    # the table, its nut inside, slides in from the left; the table screw goes in from the right
    "8-table": ((60, 0, 25), 'color("SteelBlue") frame();' + SOL + PLG + 'color("Silver") { ' + CPN + ' }'
               'color("DarkOrange") translate([-34, 0, 0]) { table(); guide(); color("Gold") table_nut(); }'
               'color("Gold") translate([16, 0, 0]) table_screw();'
               'arrow([-66, -22, 2], [-46, -22, 2], 1.2);'
               'arrow([SPINE_X3 + 40, SCR_Y, SCR_Z], [SPINE_X3 + 25, SCR_Y, SCR_Z], 1);'),
    # cut in half: the pin drops down through the jaw and the guide onto the push rod
    "9-guide": ((80, 0, 0), 'module half() ' + HALF + ' half() { color("SteelBlue") frame(); color("LightSteelBlue") table(); color("Silver") { ' + CPN + ' } color("Orange") guide(); }'
               'color("DarkOrange") translate([0, 0, 40]) ' + PIN +
               'arrow([8, 0, 52], [8, 0, 30], 0.8);'),
    # the pin is in; the clamp screw, seen from the front, is tightened with a hex driver
    "10-clamp": ((80, 0, 345), 'color("SteelBlue") frame(); color("LightSteelBlue") table();' + SOL + PLG +
                 'color("Gold") { translate([0, 0, rod_top(REST_LIFT)]) coupler(); rod_nut(REST_LIFT); clamp_nut(REST_LIFT); } color("Silver") pin(REST_LIFT);'
                 'color("DarkOrange") clamp_screw(REST_LIFT);'
                 'arrow([0, -50, rod_top(REST_LIFT) + CL_Z], [0, -22, rod_top(REST_LIFT) + CL_Z], 1.2);'),
    # the die: the screw hangs head down in the jaw's hole, its head on the table; the clip slides onto
    # the jaw from the front, the head into its channel; then two nuts go on top
    "11-die": ((65, 0, 300), 'color("SteelBlue") frame(); color("LightSteelBlue") table(); color("DimGray") table_screw();'
                 'color("Gold") translate([0, 0, -DIE_HEAD_Z]) die_screw();'
                 'color("DarkOrange") translate([0, -22, 0]) die_clip_in();'
                 'color("Gold") translate([0, 0, 12]) die_nuts(); color("DarkOrange") translate([0, 0, 9]) nut_lock_on();'
                 'arrow([0, -52, JAW_TOP + 7], [0, -36, JAW_TOP + 7], 1);'
                 'arrow([9, 0, JAW_TOP + 34], [9, 0, JAW_TOP + 22], 1);'),
    "12-finished": ((60, 0, 25), 'assembly();'),
}


def trim(path):
    im = Image.open(path).convert("RGB")
    bg = Image.new("RGB", im.size, im.getpixel((0, 0)))
    box = ImageChops.difference(im, bg).getbbox()
    if box:
        pad = 24
        im = im.crop((max(0, box[0] - pad), max(0, box[1] - pad), min(im.width, box[2] + pad), min(im.height, box[3] + pad)))
    im.save(path)


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    for old in OUT.glob("*.png"):
        old.unlink()
    with tempfile.TemporaryDirectory() as tmp:
        for name, ((rx, ry, rz), body) in STEPS.items():
            scad = Path(tmp) / f"{name}.scad"
            scad.write_text(f'include <{MODEL}>\nPART = "none";\n$fn = 48;\n{ARROW}\n{body}\n')
            png = OUT / f"{name}.png"
            subprocess.run(["openscad-nightly", "--backend=manifold", "--render", "--imgsize=1200,1000", "--viewall", "--autocenter",
                            f"--camera=0,0,0,{rx},{ry},{rz},0", "--colorscheme=Tomorrow", "-o", str(png), str(scad)],
                           check=True, capture_output=True)
            trim(png)
            print("wrote", png.relative_to(ROOT))


if __name__ == "__main__":
    main()
