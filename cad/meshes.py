"""Triangle meshes of the CAD shapes, for the checks (manifold3d, trimesh) and the pictures (VTK).
A shape is meshed once and moved by its matrix, so an animation frame costs almost nothing."""
import manifold3d as mf
import numpy as np
import trimesh

_cache = {}


def triangles(shape, tol=0.01, ang=0.1):
    key = (id(shape), tol, ang)
    if key not in _cache:
        v, f = shape.tessellate(tol, ang)
        v = np.array([(p.X, p.Y, p.Z) for p in v])
        _cache[key] = (v, np.array(f), shape)            # keep the shape: its id must not be reused
    return _cache[key][:2]


def matrix(loc):
    t = loc.wrapped.Transformation()
    return np.array([[t.Value(r, c) for c in range(1, 5)] for r in range(1, 4)])


def mesh(shape, loc=None, **kw):
    v, f = triangles(shape, **kw)
    if loc is not None:
        m = matrix(loc)
        v = v @ m[:, :3].T + m[:, 3]
    t = trimesh.Trimesh(v, f, process=True)
    t.merge_vertices()
    return t


_solids = {}


def solid(shape, loc=None):
    """manifold3d solid, exact booleans in milliseconds."""
    key = id(shape)
    if key not in _solids:
        t = mesh(shape)
        m = mf.Manifold(mf.Mesh(vert_properties=np.asarray(t.vertices, np.float32), tri_verts=np.asarray(t.faces, np.uint32)))
        if m.status() != mf.Error.NoError or m.is_empty():
            raise ValueError(f"mesh isn't a closed solid: {m.status()}")
        _solids[key] = (m, shape)
    m = _solids[key][0]
    return m if loc is None else m.transform(matrix(loc))
