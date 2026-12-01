"""Rebuild concepts/test-rig/viewer/parts.js from the test rig model.

    python3 tools/build_rig_parts.py

Needs OpenSCAD. Exports each part as a binary STL in assembly coordinates, with the plunger at
rest on its stop sleeve, and packs them base64-encoded, so the viewer also works when opened
straight from a folder. Run it after changing the model.
"""
import base64, json, re, shutil, subprocess, tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RIG = ROOT / "concepts" / "test-rig"
MODEL = sorted((RIG / "cad").glob("punch_rig_*.scad"))[-1]
# part name: OpenSCAD call. The moving parts take the lift L (at rest here); the viewer moves them.
PARTS = {
    "frame": "frame();", "table": "table();", "table_screw": "table_screw();", "thumb_nut": "table_thumb_nut();",
    "guide": "guide();", "carrier": "carrier();", "die_screw": "die_screw();", "die_nuts": "die_nuts();",
    "carrier_screws": "carrier_screws();",
    "back_screws": "back_screws();", "jack": "jack();", "jack_knob": "jack_knob();",
    "sol_frame": "sol_frame();", "sol_coil": "sol_coil();", "stop_sleeve": "stop_sleeve();", "rubber_washer": "rubber_washer();",
    "plunger": "plunger(L);", "spring": "spring(L);", "coupler": "translate([0, 0, rod_top(L)]) coupler();",
    "rod_nut": "rod_nut(L);", "clamp_screw": "clamp_screw(L);", "clamp_nut": "clamp_nut(L);", "pin": "pin(L);",
}


def openscad():
    # The nightly build's Manifold backend is much faster; 2021.01 also works.
    if shutil.which("openscad-nightly"):
        return ["openscad-nightly", "--backend=manifold"]
    if shutil.which("openscad"):
        return ["openscad"]
    raise SystemExit("OpenSCAD not found")


def main():
    cmd = openscad()
    with tempfile.TemporaryDirectory() as tmp:
        def export(item):
            name, call = item
            scad = Path(tmp) / f"{name}.scad"
            scad.write_text(f'include <{MODEL}>\nPART = "none";\nL = REST_LIFT;\n{call}\n'
                            'echo(str("geom ", SOL_BOT, " ", REST_LIFT, " ", STROKE - REST_LIFT, " ", TIP_FULL));\n')
            out = Path(tmp) / f"{name}.stl"
            run = subprocess.run([*cmd, "--export-format=binstl", "-o", str(out), str(scad)], check=True, capture_output=True, text=True)
            return name, base64.b64encode(out.read_bytes()).decode(), run.stderr
        with ThreadPoolExecutor(8) as ex:
            results = list(ex.map(export, PARTS.items()))
    meshes = {name: data for name, data, _ in results}
    sol_bot, rest, stroke, tip_full = map(float, re.search(r"geom (\S+) (\S+) (\S+) (\S+)\"", results[0][2]).groups())
    # the spring runs from the bottom plate down to the plunger's washer, 11 mm below it at full rest
    geom = {"solBot": sol_bot, "springLen": 11 - rest, "stroke": stroke, "tipFull": tip_full}
    header = (f"// Part meshes for index.html: binary STLs exported from {MODEL.name}, plunger at rest,\n"
              "// in assembly coordinates by tools/build_rig_parts.py, base64-encoded so the page works from a folder.\n")
    (RIG / "viewer" / "parts.js").write_text(
        header + "window.RIG_GEOM = " + json.dumps(geom) + ";\n"
        + "window.RIG_PARTS = " + json.dumps(meshes, sort_keys=True) + ";\n")
    print(f"wrote parts.js from {MODEL.name}: {len(meshes)} parts; {geom}")


if __name__ == "__main__":
    main()
