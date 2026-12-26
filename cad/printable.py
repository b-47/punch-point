"""Will it print without support? Layer by layer, in the print orientation: each bit of a layer that
isn't on the layer below has to be a short overhang or a bridge that lands at both ends. Also: is the
part steady on the bed, and is anything thinner than one line? (From the furniture and pc-case
projects, where these rules caught real failures on the same printer.)

Run: .venv/bin/python cad/printable.py [part ...]
"""
import numpy as np

import params as P

OVERHANG_OK = 1.2      # mm a layer may reach past the one below, once. Slopes also have to pass
SLOPE_SPAN = 5         # layers: no more than OVERHANG_OK + ~51 deg past the layer this far down
BRIDGE_MAX = 12.0      # mm between anchors, PLA
EDGE_OK = 0.35         # mm a free outline may stand past the layer below: further out it hangs in the
                       # air unless it lands on support at both ends
MIN_FEATURE = 0.4      # mm: anything narrower is thinner than one nozzle line
SLENDER_MAX = 4.0      # height over the narrowest width of the first layer: above it a part wobbles
ISLAND_MIN = 6.0       # mm2: a smaller patch of first layer gets knocked off


def _layers(mesh, layer_h):
    import shapely
    from shapely import affinity
    zs = np.arange(layer_h / 2, mesh.bounds[1][2], layer_h)
    out = []
    for z, sec in zip(zs, mesh.section_multiplane([0, 0, 0], [0, 0, 1], zs)):
        if sec is None:
            out.append((z, shapely.Polygon()))
            continue
        t = sec.metadata["to_3D"]
        polys = [affinity.affine_transform(p, [t[0, 0], t[0, 1], t[1, 0], t[1, 1], t[0, 3], t[1, 3]])
                 for p in sec.polygons_full]
        out.append((z, shapely.union_all(polys) if polys else shapely.Polygon()))
    return out


def printability(mesh, layer_h=0.2):
    """Unsupported regions that are neither short overhangs nor properly anchored bridges, and
    slivers narrower than one extrusion line (the slicer drops them or prints a wisp)."""
    import shapely
    from shapely.geometry import LineString, Point
    bad = []
    layers = _layers(mesh, layer_h)
    for z, here in layers:
        if here.is_empty:
            continue
        opened = here.buffer(-MIN_FEATURE / 2, join_style=2).buffer(MIN_FEATURE / 2 + 0.02, join_style=2)
        thin = here.difference(opened)
        for g in getattr(thin, "geoms", [thin]):
            if g.area >= 0.3:
                bad.append(dict(z=round(float(z), 1), area=round(g.area, 1), bbox=[round(v, 1) for v in g.bounds],
                                reach=f"sliver < {MIN_FEATURE}"))
    dirs = [(np.cos(a), np.sin(a)) for a in np.radians(np.arange(0, 180, 15))]
    bridged = {}       # layer -> regions that passed as bridges: new support the slope rule measures from
    for k in range(1, len(layers)):
        (z0, below), (z, here) = layers[k - 1], layers[k]
        if here.is_empty:
            continue
        kd = max(0, k - SLOPE_SPAN)
        creep = layers[kd][1].buffer((k - kd) * layer_h * 1.25 + OVERHANG_OK)
        for j in range(kd + 1, k):       # (a stepped bridge's layers each start a new base)
            if j in bridged:
                creep = creep.union(bridged[j].buffer((k - j) * layer_h * 1.25 + OVERHANG_OK))
        loose = here.difference(below.buffer(layer_h + 0.05))
        for c in getattr(loose, "geoms", [loose]):
            if c.area < 0.5:
                continue
            near = below.intersection(c.envelope.buffer(BRIDGE_MAX + 1))
            # the slicer lays the layer's outline first: where that outline crosses the region
            # between two supported points (a slot mouth, a seam edge), it bridges, and the
            # infill then lands on it. Where it stands out past EDGE_OK and doesn't land at both
            # ends, it hangs, whatever the infill does. A hole's rim counts too, so
            # this looks at c.boundary, not only c.exterior.
            rim = shapely.line_merge(c.boundary.intersection(here.boundary.buffer(0.05)))
            hang = 0
            for seg in getattr(rim, "geoms", [rim]):
                if seg.geom_type != "LineString" or seg.length == 0:
                    continue
                reach = max(below.distance(Point(q)) for q in seg.segmentize(0.5).coords)
                if reach <= EDGE_OK:
                    continue                               # an edge that creeps, close to support
                if not seg.is_ring and seg.length <= BRIDGE_MAX and \
                        all(below.distance(Point(q)) < 0.6 for q in (seg.coords[0], seg.coords[-1])):
                    near = near.union(seg.buffer(0.1))     # it bridges from support to support
                else:
                    hang = max(hang, reach)
            if hang:
                bad.append(dict(z=round(float(z), 1), area=round(c.area, 1), bbox=[round(v, 1) for v in c.bounds],
                                reach=f"edge {hang:.1f} past the layer below, landing nowhere"))
                continue
            # sample the region: its boundary + a grid inside. The boundary is taken 0.15 mm in: a
            # point exactly on a free edge (a hole's rim) leaves the material at once on any ray
            # toward the hole, even where the lines run along that edge and land at both ends
            inner = c.buffer(-0.15)
            if inner.is_empty:
                inner = c
            pts = [Point(p) for g in getattr(inner, "geoms", [inner]) for p in np.asarray(g.exterior.segmentize(0.8).coords)]
            x0, y0, x1, y1 = c.bounds
            for gx in np.arange(x0, x1, 1.0):
                for gy in np.arange(y0, y1, 1.0):
                    pt = Point(gx, gy)
                    if inner.contains(pt):
                        pts.append(pt)
            far = [p for p in pts if near.distance(p) > OVERHANG_OK or not creep.contains(p)]
            if not far:
                continue                                   # a short overhang all round

            def spans(p, d):                               # bridge length through p along d
                # the line runs inside this layer's material: if it leaves it (a hole through the
                # middle of the bridge, say) before it reaches support, that end hangs in the air.
                # Every counterbore printed facing the bed has its hole in the middle of its
                # bridged ceiling; without this rule its strands would dangle into the hole.
                ends = []
                for sgn in (1, -1):
                    ray = LineString([(p.x, p.y), (p.x + sgn * d[0] * BRIDGE_MAX, p.y + sgn * d[1] * BRIDGE_MAX)])
                    inside = ray.intersection(here)
                    run = min(getattr(inside, "geoms", [inside]), key=lambda g: g.distance(p), default=None)
                    if run is None or run.is_empty or run.distance(p) > 0.05:
                        return None
                    hit = run.intersection(near)
                    if hit.is_empty:
                        return None
                    ends.append(p.distance(hit))
                return sum(ends)
            ok = False
            for d in dirs:
                lens = [spans(p, d) for p in far]
                if all(v is not None and v <= BRIDGE_MAX for v in lens):
                    ok = True
                    bridged[k] = c if k not in bridged else bridged[k].union(c)
                    break
            if not ok:
                worst = max(near.distance(p) for p in far)
                bad.append(dict(z=round(float(z), 1), area=round(c.area, 1),
                                bbox=[round(v, 1) for v in c.bounds], reach=round(worst, 1)))
    return bad


def bed_stance(mesh, layer_h=0.2):
    """How each body of a part sits on the bed: centre of mass over its first layer (a part
    turned onto the wrong face fails this), nothing tall on a narrow base, no tiny first-layer
    islands. Returns (failures, warnings)."""
    import shapely
    from shapely import affinity
    from shapely.geometry import Point
    bad, warn = [], []
    for b in mesh.split(only_watertight=False):
        if abs(b.volume) < 50:
            continue
        sec = b.section_multiplane([0, 0, 0], [0, 0, 1], [layer_h / 2])[0]
        if sec is None:
            bad.append(f"body at {np.round(b.bounds[0], 1).tolist()} doesn't touch the bed")
            continue
        t = sec.metadata["to_3D"]
        fl = shapely.union_all([affinity.affine_transform(q, [t[0, 0], t[0, 1], t[1, 0], t[1, 1], t[0, 3], t[1, 3]])
                                for q in sec.polygons_full])
        hull = fl.convex_hull
        com = b.center_mass[:2]
        where = f"body at {np.round(b.bounds[0][:2], 1).tolist()}"
        if not hull.buffer(-1).contains(Point(com)):
            bad.append(f"{where}: centre of mass isn't over the first layer (wrong face down?)")
        xs, ys = hull.minimum_rotated_rectangle.exterior.coords.xy
        base = min(np.hypot(xs[i + 1] - xs[i], ys[i + 1] - ys[i]) for i in range(4))
        h = b.bounds[1][2]
        if h / max(base, 0.1) > SLENDER_MAX:
            bad.append(f"{where}: {h:.0f} mm tall on a {base:.1f} mm base (will wobble or get knocked off)")
        tiny = [g.area for g in getattr(fl, "geoms", [fl]) if g.area < ISLAND_MIN]
        if tiny:
            warn.append(f"{where}: {len(tiny)} first-layer island(s) under {ISLAND_MIN} mm2")
    return bad, warn


PARTS = {"base": P.LAYER_BASE, "lever": P.LAYER, "block": P.LAYER, "die_bar": P.LAYER_DIE, "leg": P.LAYER,
         "coupon": P.LAYER, "rod_cap": P.LAYER}


def check(names):
    """The named parts, the way they lie on the bed. Returns a list of problems."""
    import parts
    from meshes import mesh
    out = []
    for name in names:
        layer_h = PARTS[name]
        m = mesh(parts.for_print(name, getattr(parts, name)()))
        fail, warn = bed_stance(m, layer_h)
        bad = [f"{name}: {p}" for p in [*printability(m, layer_h), *fail]]
        print(f"  {name:8} {layer_h} mm layers: {len(bad)} problems", *[f"\n    note: {w}" for w in warn])
        out += bad
    return out


if __name__ == "__main__":
    import sys
    problems = check(sys.argv[1:] or PARTS)
    print("\n".join(problems) or "all good")
    sys.exit(bool(problems))
