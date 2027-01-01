#!/usr/bin/env python3
"""Is Art Terlep's picture with "lines of i" the rule with b = 2 and m = 4?

The slides: https://artterlep.com/g4g16.html (the PDF, page 4; not copied here).  Extract the pictures of pages 3 and 4 with
    pdfimages -f 3 -l 4 -png slides.pdf im
and give the black-and-white and the coloured one (1600 x 1600 each) as arguments.  Needs numpy and Pillow.
The label i is colour 1 (black), -1 is colour 2 (magenta), -i is colour 3 (cyan), 1 is blank (grey)."""
import sys
import numpy as np
from PIL import Image

PALETTE = np.array([[230, 230, 230], [0, 0, 0], [255, 0, 255], [0, 255, 255]])

def gasket(m, levels):
    """colours of the left side V[p,q] and the top side H[p,q] of each cell"""
    V = np.array([[1]]); H = np.array([[1]])
    for _ in range(levels):
        N = len(V); P = np.cumsum(H, 1) % m
        V2 = np.empty((2 * N, N), int); V2[0::2] = V; V2[1::2] = P
        T = np.cumsum(V2, 0) % m
        H2 = np.empty((2 * N, 2 * N), int); H2[:, 0::2] = np.repeat(H, 2, 0); H2[:, 1::2] = T
        V, H = np.repeat(V2, 2, 1), H2
    return V, H

def read(path, N=256, off=-1):
    img = np.array(Image.open(path).convert("RGB")).astype(int); s = len(img) / N
    at = lambda a: np.clip(np.rint(a).astype(int), 0, len(img) - 1)
    line, mid = at(np.arange(N) * s + off), at((np.arange(N) + .5) * s + off)
    near = lambda px: np.abs(px[..., None, :] - PALETTE).sum(-1).argmin(-1)
    return near(img[np.ix_(mid, line)]).T, near(img[np.ix_(line, mid)]).T

for path, m in zip(sys.argv[1:3], (2, 4)):
    (V, H), (v, h) = gasket(m, 8), read(path)
    good = int((V == v).sum() + (H == h).sum()); print(f"{m} colours: {good} of {V.size + H.size} segments agree"); assert good == V.size + H.size
