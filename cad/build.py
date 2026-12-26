"""One command for everything the model produces.

    uv run cad/build.py                checks, then print files, pictures and the 3D view's data
    uv run cad/build.py check          only the checks
    uv run cad/build.py check print    checks, then only print/*.stl
    uv run cad/build.py pictures       only docs/img
    uv run cad/build.py viewer         only viewer/head.js
    uv run cad/build.py step           build/head.step, the whole head for another CAD program
"""
import os
import subprocess
import sys
from concurrent.futures import ProcessPoolExecutor, ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)

# die bars to print: cup width, paper gap. The first is the one to start with.
BARS = [(2.1, 1.05), (2.1, 0.90), (2.1, 1.20), (2.0, 1.05), (2.2, 1.05)]
PRINTED = ["coupon", "base", "block", "lever", "leg", "rod_cap"]


def _run(args):
    r = subprocess.run([sys.executable, "-W", "ignore", *args], cwd=ROOT, capture_output=True, text=True)
    return " ".join(args[1:]) or args[0], r.returncode, r.stdout, r.stderr


def check():
    """Every check in its own process. Returns True if all of them pass."""
    import checks
    import printable
    jobs = [["cad/checks.py", c] for c in checks.ALL] + [["cad/printable.py", p] for p in printable.PARTS]
    good = True
    with ThreadPoolExecutor(6) as ex:
        for name, code, out, err in ex.map(_run, jobs):
            print(f"{'ok  ' if code == 0 else 'FAIL'}  {name}")
            if code:
                good = False
                print(out[-3000:], err[-1500:])
    return good


def _stl(job):
    import parts
    from build123d import export_stl
    name, args, path = job
    export_stl(parts.for_print(name, getattr(parts, name)(*args)), path, tolerance=0.01, angular_tolerance=0.3 if name == "die_bar" else 0.15)
    return os.path.relpath(path, ROOT)


def print_files():
    out = os.path.join(ROOT, "print")
    os.makedirs(out, exist_ok=True)
    jobs = [(n, (), os.path.join(out, n + ".stl")) for n in PRINTED]
    jobs += [("die_bar", b, os.path.join(out, f"die_bar_cup{b[0]:.1f}_gap{b[1]:.2f}.stl")) for b in BARS]
    keep = {j[2] for j in jobs}
    for f in os.listdir(out):                            # a file whose part or size is gone
        if f.endswith(".stl") and os.path.join(out, f) not in keep:
            os.remove(os.path.join(out, f))
    with ProcessPoolExecutor(6) as ex:
        for p in ex.map(_stl, jobs):
            print(p)


def pictures():
    subprocess.run([sys.executable, "-W", "ignore", "cad/pictures.py"], cwd=ROOT, check=True)


def viewer():
    subprocess.run([sys.executable, "-W", "ignore", "cad/viewer_data.py"], cwd=ROOT, check=True)


def step():
    import assembly
    from build123d import Color, Compound, export_step
    kids = []
    for i in assembly.head():
        s = i.placed()
        s.label, s.color = i.name, Color(assembly.COLOURS[i.kind])
        kids.append(s)
    os.makedirs(os.path.join(ROOT, "build"), exist_ok=True)
    export_step(Compound(label="six_solenoid_head", children=kids), os.path.join(ROOT, "build", "head.step"))
    print("build/head.step")


if __name__ == "__main__":
    sys.path.insert(0, HERE)
    todo = dict(check=check, print=print_files, pictures=pictures, viewer=viewer, step=step)
    want = sys.argv[1:] or ["check", "print", "pictures", "viewer"]
    for w in want:
        if todo[w]() is False:
            sys.exit("Fix the failed checks first; nothing was written.")
