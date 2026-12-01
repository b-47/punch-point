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
NUTS = ('for (p = CAR_SCREWS) translate([p[0], JAW_Y0 - 12, CAR_NUT_TOP - NUT_T]) hexnut();'
        'translate([JACK_XY[0], SH_Y0 - 12, SH_TOP - (SH_T - NUT_T - NUT_CLR)/2 - NUT_T]) rotate([0, 0, 30]) hexnut();')
STEPS = {
    # a dowel pin as bought, flat ends, beside the same pin with one end rounded into a dome
    "1-pin": ((80, 0, 0), 'color("DimGray") translate([-5, 0, 0]) cylinder(d = PIN_D, h = PIN_L, $fn = 24);'
             ' color("DarkOrange") translate([5, 0, -rod_top(REST_LIFT)]) ' + PIN +
             'arrow([-3, 0, 10], [3, 0, 10], 0.4);'),
    # the three nuts drop into their slots from the front of the frame
    "3-frame-nuts": ((65, 0, 330), 'color("SteelBlue") frame(); color("DarkOrange") { ' + NUTS + ' }' +
                     'for (p = CAR_SCREWS) arrow([p[0], JAW_Y0 - 9, CAR_NUT_TOP - 1.2], [p[0], JAW_Y0 + 3, CAR_NUT_TOP - 1.2], 0.8);'
                     'arrow([JACK_XY[0], SH_Y0 - 9, SH_TOP - 2], [JACK_XY[0], SH_Y0 + 3, SH_TOP - 2], 0.8);'),
    # the jack screw, with its knob, goes up through its nut from below
    "4-jack": ((70, 0, 330), 'color("SteelBlue") intersection() { frame(); translate([-60, -80, Z_BASE - 10]) cube([120, 160, SH_TOP - Z_BASE + 14]); }'
              'color("DarkOrange") translate([0, 0, -8]) { jack(); jack_knob(); }'
              'arrow([JACK_XY[0] - 9, JACK_XY[1], JACK_HEAD_Z - 10], [JACK_XY[0] - 9, JACK_XY[1], JACK_HEAD_Z + 2], 0.8);'),
    # the nut is on the push rod, level with its end; the coupler, its clamp nut and screw in, slides
    # onto it from the right, its open side first
    "5-coupler": ((70, 0, 330), SOL + PLG + 'color("Gold") rod_nut(REST_LIFT);'
                 'translate([22, 0, 6]) { color("DarkOrange") translate([0, 0, rod_top(REST_LIFT)]) coupler();'
                 ' color("Gold") { clamp_screw(REST_LIFT); clamp_nut(REST_LIFT); } }'
                 'arrow([24, 0, rod_top(REST_LIFT) + 16], [6, 0, rod_top(REST_LIFT) + 16], 0.8);'),
    # the solenoid, with the coupler on, slides in from the front
    "6-slide-in": ((65, 0, 330), 'color("SteelBlue") frame(); color("Silver") { jack(); jack_knob(); } translate([0, -45, 0]) { color("DarkOrange") sol_frame(); color("Chocolate") sol_coil();' + PLG + ' color("Gold") { ' + CPN + ' } }'
                   'arrow([0, -80, SOL_TOP - 13], [0, -55, SOL_TOP - 13], 1.2);'),
    # the two clamp screws through the back plate
    "7-back-screws": ((65, 0, 205), 'color("SteelBlue") frame();' + SOL + 'color("Silver") plunger(REST_LIFT);'
                      'translate([0, 14, 0]) color("DarkOrange") back_screws();'
                      'for (k = [0, 1]) arrow([(2*k - 1)*SOL_HOLE_X, BACK_Y + 34, SOL_TOP - SOL_HOLE_DZ[k]], [(2*k - 1)*SOL_HOLE_X, BACK_Y + 24, SOL_TOP - SOL_HOLE_DZ[k]], 1);'),
    # the table, its screw in the key, slides in from the left; the thumb nut goes on at the right
    "8-table": ((60, 0, 25), 'color("SteelBlue") frame();' + SOL + PLG + 'color("Silver") { ' + CPN + ' }'
               'color("DarkOrange") translate([-34, 0, 0]) { table(); table_screw(); }'
               'color("Gold") translate([14, 0, 0]) table_thumb_nut();'
               'arrow([-66, -22, 2], [-46, -22, 2], 1.2);'
               'arrow([SPINE_X2 + 30, 0, SCR_Z + 10], [SPINE_X2 + 18, 0, SCR_Z + 10], 1);'),
    # cut in half: the guide sits in the cone in the table; the pin drops down through the jaw and
    # the guide onto the push rod
    "9-guide": ((80, 0, 0), 'module half() ' + HALF + ' half() { color("SteelBlue") frame(); color("LightSteelBlue") table(); color("Silver") { ' + CPN + ' } color("DarkOrange") guide(); }'
               'color("Gold") translate([0, 0, 40]) ' + PIN +
               'arrow([8, 0, 52], [8, 0, 30], 0.8);'),
    # the pin is in; the clamp screw, seen from the front, is tightened with a hex driver
    "10-clamp": ((80, 0, 345), 'color("SteelBlue") frame(); color("LightSteelBlue") table(); color("Orange") guide();' + SOL + PLG +
                 'color("Gold") { translate([0, 0, rod_top(REST_LIFT)]) coupler(); rod_nut(REST_LIFT); clamp_nut(REST_LIFT); } color("Silver") pin(REST_LIFT);'
                 'color("DarkOrange") clamp_screw(REST_LIFT);'
                 'arrow([0, -50, rod_top(REST_LIFT) + CL_Z], [0, -22, rod_top(REST_LIFT) + CL_Z], 1.2);'),
    # the carrier: the die screw up through its nut, the lock nut on top, two knob screws and washers into the jaw
    "11-carrier": ((60, 0, 25), 'color("SteelBlue") frame(); color("LightSteelBlue") table(); color("DimGray") { table_screw(); table_thumb_nut(); }'
                 'color("DarkOrange") translate([0, 0, 14]) carrier();'
                 'color("Gold") translate([0, 0, 14]) { die_screw(); die_nuts(); }'
                 'color("Gold") translate([0, 0, 30]) carrier_screws();'
                 'arrow([-17, 0, JAW_TOP + 50], [-17, 0, JAW_TOP + 22], 1);'
                 'arrow([0, -16, JAW_TOP + 32], [0, -16, JAW_TOP + 18], 1);'),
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
