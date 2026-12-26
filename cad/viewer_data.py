"""Writes viewer/head.js: the parts' shapes and the few numbers that move them, for viewer/index.html.
Run: .venv/bin/python cad/viewer_data.py"""
import base64
import json
import os

import numpy as np

import assembly as A
import params as P
from meshes import matrix, triangles

OUT = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "viewer", "head.js")
UNIT = 0.005            # mm per step: vertices are stored as 16 bit integers


def packed(shape):
    v, f = triangles(shape, 0.03, 0.35)
    v = np.round(v / UNIT).astype(np.int16)
    b64 = lambda a: base64.b64encode(a.tobytes()).decode()
    return dict(v=b64(v), f=b64(np.asarray(f, np.uint32 if len(v) > 65535 else np.uint16)), wide=len(v) > 65535)


def main():
    items = A.head(theta=0.0)                            # every lever at its stop: the page turns them back
    shapes, geom, out = {}, [], []
    for i in items:
        if id(i.shape) not in shapes:
            shapes[id(i.shape)] = len(geom)
            geom.append(packed(i.shape))
        m = matrix(i.loc)
        out.append(dict(k=i.kind, g=shapes[id(i.shape)], d=i.dot, m=[round(float(x), 5) for x in m.T.ravel()]))
    numbers = {k: round(float(getattr(P, k)), 5) for k in
               ("ARM", "AXLE_Z", "AXLE_DROP", "SWING", "PIN_D", "BLOCK_T", "ROD_ARM", "TIP_UP", "DIE_GAP", "STRIP_W", "CELL_X")}
    data = dict(unit=UNIT, geom=geom, items=out, colours=A.COLOURS, dots={d: list(v) for d, v in P.DOTS.items()}, p=numbers)
    with open(OUT, "w") as f:
        f.write("window.HEAD = " + json.dumps(data, separators=(",", ":")) + ";\n")
    print("viewer/head.js", round(os.path.getsize(OUT) / 1024), "KB,", len(geom), "shapes")


if __name__ == "__main__":
    main()
