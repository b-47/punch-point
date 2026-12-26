"""Draws the head and its parts off screen with VTK. pictures.py makes the pictures in docs/img."""
import manifold3d as mf
import numpy as np
import pyvista as pv
import trimesh

from meshes import matrix, triangles

pv.OFF_SCREEN = True


def mesh_of(shape, loc=None):
    v, f = triangles(shape, 0.02, 0.2)
    if loc is not None:
        m = matrix(loc)
        v = v @ m[:, :3].T + m[:, 3]
    return pv.PolyData(v, np.hstack([np.full((len(f), 1), 3), f]).ravel())


def drawn(items, faint=(), hide=(), only=None, shift=None):
    """Assembly items as (mesh, colour, opacity). `shift`: function of an item giving an (x, y, z) to
    move it by, for exploded views."""
    from assembly import COLOURS
    out = []
    for i in items:
        if i.kind in hide or (only is not None and i.kind not in only):
            continue
        m = mesh_of(i.shape, i.loc)
        d = shift(i) if shift else None
        if d is not None:
            m = m.translate(d)
        out.append((m, COLOURS[i.kind], 0.22 if i.kind in faint else 1.0))
    return out


def clip(mesh, normal, origin):
    """Cut a mesh and close the cut face; keeps the side the normal points to."""
    m = mesh.triangulate()
    t = trimesh.Trimesh(np.asarray(m.points, float), m.faces.reshape(-1, 4)[:, 1:])
    t.merge_vertices()
    try:
        body = mf.Manifold(mf.Mesh(vert_properties=np.asarray(t.vertices, np.float32), tri_verts=np.asarray(t.faces, np.uint32)))
    except mf.ManifoldError:                             # not a closed solid: cut it open
        return m.clip(normal=normal, origin=origin, invert=False)
    n = np.array(normal, float) / np.linalg.norm(normal)
    out = body.trim_by_plane(n.tolist(), float(n @ np.array(origin, float))).to_mesh()
    f = np.asarray(out.tri_verts)
    if len(f) == 0:
        return pv.PolyData()
    return pv.PolyData(np.asarray(out.vert_properties)[:, :3], np.hstack([np.full((len(f), 1), 3), f]).ravel()).clean()


def _extent(b, c, right, upv):
    corners = np.array([[x, y, z] for x in b[0] for y in b[1] for z in b[2]]) - c
    u, v = corners @ right, corners @ upv
    return u.min(), u.max(), v.min(), v.max()


def shot(items, path=None, view=(1, -1.4, 0.9), up=(0, 0, 1), size=(1400, 1000), zoom=1.0, focus=None,
         cut=None, labels=None, scale=None, lines=(), font=22):
    """items: (shape or mesh, colour, opacity). `cut`: (normal, origin) keeps the side the normal
    points to. `labels`: [(point, text)]. `lines`: [(from, to)], dashed guides for exploded views.
    `scale`: half the picture's height in mm. Returns the picture as an array when `path` is None."""
    pl = pv.Plotter(off_screen=True, window_size=size)
    pl.set_background("white")
    bounds = []
    for it in items:
        obj, colour = it[0], it[1]
        op = it[2] if len(it) > 2 else 1.0
        m = obj if isinstance(obj, pv.PolyData) else mesh_of(obj)
        if cut is not None:
            m = clip(m, *cut)
            if m.n_points == 0:
                continue
        bounds.append(np.array(m.bounds).reshape(3, 2))
        pl.add_mesh(m, color=colour, opacity=op, smooth_shading=False, specular=0.1, ambient=0.35, diffuse=0.75)
        if op == 1.0:
            e = m.extract_feature_edges(28, boundary_edges=False, non_manifold_edges=False, manifold_edges=False)
            if e.n_points:
                pl.add_mesh(e, color="#333333", line_width=1.0)
    for a, b in lines:
        a, b = np.array(a, float), np.array(b, float)
        n = max(2, int(np.linalg.norm(b - a) / 1.6))
        for k in range(0, n, 2):
            pl.add_mesh(pv.Line(a + (b - a) * k / n, a + (b - a) * (k + 1) / n), color="#c1121f", line_width=4)
    if labels:
        pl.add_point_labels([l[0] for l in labels], [l[1] for l in labels], font_size=font, shape_color="white",
                            shape_opacity=0.85, text_color="black", point_size=1, always_visible=True, margin=4)
    # look along `view`, and fit what the camera sees
    d = np.array(view, float)
    d /= np.linalg.norm(d)
    right = np.cross(np.array(up, float), d)
    right /= np.linalg.norm(right)
    upv = np.cross(d, right)
    all_b = np.array([[b[i, 0] for i in range(3)] for b in bounds] + [[b[i, 1] for i in range(3)] for b in bounds])
    c = np.array(focus, float) if focus is not None else (all_b.min(0) + all_b.max(0)) / 2
    if not scale:
        ext = np.array([_extent(b, c, right, upv) for b in bounds])
        u0, u1, v0, v1 = ext[:, 0].min(), ext[:, 1].max(), ext[:, 2].min(), ext[:, 3].max()
        if focus is None:
            c = c + right * (u0 + u1) / 2 + upv * (v0 + v1) / 2
            half_w, half_h = (u1 - u0) / 2, (v1 - v0) / 2
        else:
            half_w, half_h = max(-u0, u1), max(-v0, v1)
        scale = max(half_h, half_w * size[1] / size[0]) * 1.05 / zoom
    pl.camera_position = [tuple(c + d * 600), tuple(c), up]
    pl.enable_parallel_projection()
    pl.camera.parallel_scale = scale
    # a tight depth range keeps the soft shadows free of stripes
    r = np.abs(np.array([_extent(b, c, d, upv)[:2] for b in bounds])).max() if bounds else 100
    pl.camera.clipping_range = (600 - r - 2, 600 + r + 2)
    pl.enable_ssao(radius=scale / 4, bias=scale / 28, kernel_size=128)
    pl.enable_anti_aliasing("ssaa")
    out = pl.screenshot(path, return_img=path is None)
    pl.close()
    return out
