"""Small linear-elastic check: how far a part gives and how hard it is stressed under given forces.

Prints are treated as solid plastic with a reduced stiffness, so read the results as a comparison
between shapes and as an order of magnitude, not as a strength certificate.

Needs its own packages: uv sync --group fea. Run: .venv/bin/python cad/fea.py [lever | base | die_bar]
"""
import os
import tempfile
from math import cos, radians, sin

import gmsh
import numpy as np
import pyamg
import skfem as fem
from build123d import export_step
from scipy.sparse.linalg import cg
from skfem.helpers import ddot, sym_grad, trace

import params as P

PLA_E = 2300.0      # N/mm2: about 3500 for solid PLA, less for a part with infill
NU = 0.35


def mesh(shape, size):
    path = tempfile.mktemp(suffix=".step")
    export_step(shape, path)
    gmsh.initialize()
    gmsh.option.setNumber("General.Terminal", 0)
    gmsh.model.occ.importShapes(path)
    gmsh.model.occ.synchronize()
    gmsh.option.setNumber("Mesh.MeshSizeMax", size)
    gmsh.option.setNumber("Mesh.MeshSizeMin", size / 4)
    gmsh.option.setNumber("Mesh.MeshSizeFromCurvature", 8)
    gmsh.option.setNumber("Mesh.Algorithm3D", 10)
    gmsh.option.setNumber("General.NumThreads", 4)
    gmsh.model.mesh.generate(3)
    tags, xyz, _ = gmsh.model.mesh.getNodes()
    order = np.argsort(tags)
    index = np.zeros(int(tags.max()) + 1, dtype=np.int64)
    index[tags[order].astype(int)] = np.arange(len(tags))
    p = xyz.reshape(-1, 3)[order]
    _, _, conn = gmsh.model.mesh.getElements(3)
    t = index[np.concatenate([c for c in conn]).astype(int)].reshape(-1, 4)
    gmsh.finalize()
    os.unlink(path)
    used = np.unique(t)
    remap = np.full(len(p), -1)
    remap[used] = np.arange(len(used))
    return fem.MeshTet(p[used].T, remap[t].T)


def solve(shape, fixed, loads, size=2.5, E=PLA_E, probes=(), quarter=False):
    """`fixed`: function of (x, y, z) arrays, true where the surface is held.
    `loads`: list of (function picking surface points, (Fx, Fy, Fz) total newtons).
    `probes`: list of functions; returns the mean displacement of the surface points each picks.
    `quarter`: the shape is the x > 0, y > 0 quarter of a part that is the same all round."""
    m = mesh(shape, size)
    e = fem.ElementVector(fem.ElementTetP2())
    ib = fem.Basis(m, e, intorder=2)
    mu, lam = E / (2 * (1 + NU)), E * NU / ((1 + NU) * (1 - 2 * NU))

    @fem.BilinearForm
    def stiff(u, v, w):
        s = sym_grad(u)
        return 2 * mu * ddot(s, sym_grad(v)) + lam * trace(s) * trace(sym_grad(v))

    K = stiff.assemble(ib).tocsr()
    X = ib.doflocs
    surf = np.unique(ib.get_dofs(m.boundary_facets()).all())
    on_surface = np.zeros(X.shape[1], bool)
    on_surface[surf] = True
    f = np.zeros(X.shape[1])
    comp = np.zeros(X.shape[1], int)                       # which direction, x, y or z, each unknown is
    for c in range(3):
        comp[ib.nodal_dofs[c]] = c
        comp[ib.edge_dofs[c]] = c
    for pick, force in loads:
        hit = on_surface & pick(*X)
        for c in range(3):
            d = np.where(hit & (comp == c))[0]
            if force[c]:
                if len(d) == 0:
                    raise ValueError("a load picked no points")
                f[d] += force[c] / len(d)
    held = on_surface & fixed(*X)
    if not held.any():
        raise ValueError("nothing is held")
    if quarter:                                            # the two cut faces may only slide
        for c in range(2):
            held |= on_surface & (np.abs(X[c]) < 1e-6) & (comp == c)
    D = np.where(held)[0]
    I = np.setdiff1d(np.arange(K.shape[0]), D)
    A = K[I][:, I].tocsr()
    # rigid-body modes help the multigrid solver
    B = np.zeros((K.shape[0], 6))
    x, y, z = X - X.mean(axis=1, keepdims=True)
    for c in range(3):
        B[comp == c, c] = 1
    B[comp == 0, 3], B[comp == 1, 3] = -y[comp == 0], x[comp == 1]
    B[comp == 1, 4], B[comp == 2, 4] = -z[comp == 1], y[comp == 2]
    B[comp == 2, 5], B[comp == 0, 5] = -x[comp == 2], z[comp == 0]
    ml = pyamg.smoothed_aggregation_solver(A, B=B[I], max_coarse=500)
    u = np.zeros(K.shape[0])
    sol, info = cg(A, f[I], rtol=1e-6, maxiter=400, M=ml.aspreconditioner())
    u[I] = sol
    out = []
    for pick in probes:
        hit = on_surface & pick(*X)
        out.append(np.array([u[np.where(hit & (comp == c))[0]].mean() for c in range(3)]))
    # von Mises at element middles
    uh = ib.interpolate(u)
    g = uh.grad
    eps = 0.5 * (g + np.swapaxes(g, 0, 1))
    tr = eps[0, 0] + eps[1, 1] + eps[2, 2]
    s = 2 * mu * eps
    for i in range(3):
        s[i, i] += lam * tr
    vm = np.sqrt(0.5 * ((s[0, 0] - s[1, 1]) ** 2 + (s[1, 1] - s[2, 2]) ** 2 + (s[2, 2] - s[0, 0]) ** 2)
                 + 3 * (s[0, 1] ** 2 + s[1, 2] ** 2 + s[0, 2] ** 2)).mean(axis=1)
    centre = m.p[:, m.t].mean(axis=1)
    return dict(probes=out, vm=vm, centre=centre, dofs=K.shape[0], info=info, umax=np.abs(u).max(), mesh=m, u=u, basis=ib)


# ------------------------------------------------------------------------------- the three cases
def lever(force=60.0):
    """One lever at its stop with `force` on the finger's tip, held by its axle."""
    import parts
    F, ratio = force, P.RATIO
    up = F * 3.5 / 9.5                                     # the finger levers itself against its hole
    mouth = lambda x, y, z: (x > 2.1) & (x < 5.0) & (abs(y) < 0.9) & (z < P.FINGER_AXIS + 0.05) & (z > P.FINGER_AXIS - 1.3)
    rear = lambda x, y, z: (x > 11.0) & (x < 15.0) & (abs(y) < 0.9) & (z > P.FINGER_AXIS + 0.05) & (z < P.FINGER_AXIS + 1.2)
    face = lambda x, y, z: (abs(z - P.ROD_Z) < 1.2) & (abs(y - P.ROD_W) < 1.2) & (abs(x - P.FACE_FULL) < 1.0)
    axle = lambda x, y, z: (x - P.ARM) ** 2 + (z - P.AXLE_Z) ** 2 < 1.15 ** 2
    nose = lambda x, y, z: (x < 2.3) & (z > P.FINGER_AXIS - 2)
    r = solve(parts.lever(), axle, [(mouth, (0, 0, -F - up)), (rear, (0, 0, up)), (face, (-F / ratio, 0, 0))], size=1.6, probes=[nose])
    return f"its nose gives {-r['probes'][0][2]:.3f} mm", r


def base(force=60.0):
    """All six stations at once, each with `force` on its finger. Held by the tops of its two posts."""
    import parts
    rod = force / P.RATIO
    couple = rod * P.SOL_AXIS / (P.SOL_HOLE_S[1] - P.SOL_HOLE_S[0])
    loads, seats = [], []
    for x0, y0, a in P.DOTS.values():
        ca, sa = cos(radians(a)), sin(radians(a))

        def at(x, y, x0=x0, y0=y0, ca=ca, sa=sa):
            return (x - x0) * ca + (y - y0) * sa, (y - y0) * ca - (x - x0) * sa

        def seat(x, y, z, at=at):
            s, w = at(x, y)
            return (abs(s - P.ARM) < P.NOTCH / 2 + 0.01) & (abs(z - P.NOTCH_FLOOR) < 0.01) & (abs(w - P.AXLE_W) < 8.6)

        def wall(x, y, z, at=at):                          # takes the push towards the middle
            s, w = at(x, y)
            return (abs(s - P.ARM + P.NOTCH / 2) < 0.02) & (z > P.NOTCH_FLOOR) & (z < P.NOTCH_FLOOR + 1.5) & (abs(w - P.AXLE_W) < 8.6)

        def screws(s0, at=at):
            def pick(x, y, z):
                s, w = at(x, y)
                return (abs(z - P.BASE_BOTTOM) < 0.01) & (abs(s - P.FRONT - s0) < 3.5) & (abs(w - P.ROD_W) < 9)
            return pick

        loads += [(seat, (0, 0, -force)), (wall, (-rod * ca, -rod * sa, 0)),
                  (screws(P.SOL_HOLE_S[0]), (rod * ca / 2, rod * sa / 2, -couple)),
                  (screws(P.SOL_HOLE_S[1]), (rod * ca / 2, rod * sa / 2, couple))]
        seats.append(seat)
    posts = lambda x, y, z: (abs(z + P.TAB_T) < 0.01) & (abs(x) < 6) & (abs(abs(y) - P.CLAMP_Y) < 4)
    r = solve(parts.base(), posts, loads, size=2.6, probes=seats)
    sink = [-p[2] for p in r["probes"]]
    return f"its axle seats sink {min(sink):.3f} to {max(sink):.3f} mm", r


def die_bar(force=30.0):
    """Six dots at once push the die up with `force` each. The real clamping lies between the two
    results: feet held all over, and feet that only bear on their outer edges."""
    import parts
    from build123d import Box, Pos
    part = parts.die_bar() & Pos(50, 50, 0) * Box(100, 100, 100)
    die = lambda x, y, z: (abs(z - P.DIE_GAP) < 0.01) & (x < 3.4) & (y < 5)
    head = lambda x, y, z: (abs(z - P.BAR_T + P.HEAD_SINK) < 0.35) & (x ** 2 + (y - P.CLAMP_Y) ** 2 < 2.9 ** 2)
    lifts = []
    for edge in (P.STRIP_Y - 0.01, 31.0):
        r = solve(part, lambda x, y, z: head(x, y, z) | ((abs(z) < 0.01) & (y > edge)), [(die, (0, 0, 6 * force / 4))],
                  size=2.4, probes=[die], quarter=True)
        lifts.append(r["probes"][0][2])
    return f"six dots lift the die {lifts[0]:.3f} to {lifts[1]:.3f} mm", r


if __name__ == "__main__":
    import sys
    for name in sys.argv[1:] or ("lever", "base", "die_bar"):
        text, r = globals()[name]()
        print(f"{name}: {text}; highest stress {r['vm'].max():.0f} MPa")
