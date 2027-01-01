"""Unequal cuts: vertical gaps cut into b1 parts, horizontal gaps into b2, m colours.  Needs numpy.  Run: python3 verify_unequal.py

Drawn directly from the pen rule (each ray adds up the colours it crosses), not from the running sums.
1. l prime, l | m.  If l does not divide b1(b1-1), a cell whose left edge (the piece of the page's left side in its row) is not 0
   mod l is crossed within p+2 levels (p = its column).  If l does not divide b2(b2-1), the same holds for the top edge, within q+1 levels.
2. The second statement needs its hypothesis: for (b1,b2,m) = (2,3,3) a doodle with a coloured top edge has a bubble under it.
3. Blank page, (2,3,3): every cell is crossed.
"""
from itertools import product
import numpy as np

def level(V, H, b1, b2, m):
    """one level by the pen rule; V[p,q] left side, H[p,q] top side of cell (p,q)"""
    W, N = V.shape; down = np.cumsum(H, axis=1) % m                         # colour of a new vertical in column p when it passes row q
    V2 = np.repeat(down, b1, axis=0); V2[::b1] = V; H2 = np.repeat(H, b1, axis=0)
    across = np.cumsum(V2, axis=0) % m                                     # colour of a new horizontal in row q when it passes column x
    H3 = np.repeat(across, b2, axis=1); H3[:, ::b2] = H2; return np.repeat(V2, b2, axis=1), H3
def crossed(V, H, p, q, b1, b2, m, limit):
    w = h = 1
    for age in range(1, limit + 1):
        V, H = level(V, H, b1, b2, m); w *= b1; h *= b2
        if V[p * w + 1:(p + 1) * w, q * h:(q + 1) * h].any() or H[p * w:(p + 1) * w, q * h + 1:(q + 1) * h].any(): return age
    return 99

g = np.random.default_rng(0)
for b1, b2, m, reps in [(2, 3, 3, 400), (2, 2, 3, 400), (2, 4, 5, 150), (3, 2, 5, 150), (3, 3, 5, 80), (2, 3, 5, 150)]:
    worst = {}
    for side, ok in (("left", b1 * (b1 - 1) % m != 0), ("top", b2 * (b2 - 1) % m != 0)):
        if not ok: continue
        for _ in range(reps):
            W, N = (int(x) for x in g.integers(1, 4, 2)); V, H = g.integers(0, m, (W, N)), g.integers(0, m, (W, N)); p, q = int(g.integers(W)), int(g.integers(N))
            if g.random() < .5: V[1:] = 0                                  # sparse doodles are the hard ones
            if g.random() < .5: H[:, 1:] *= g.integers(0, 2, (W, N - 1))
            if side == "left": V[0, q] = V[0, q] or 1
            else: H[p, 0] = H[p, 0] or 1
            bound = p + 2 if side == "left" else q + 1; a = crossed(V, H, p, q, b1, b2, m, bound); assert a <= bound, (b1, b2, m, side, V, H, p, q); worst[side] = max(worst.get(side, 0), a)
    print("1  b1,b2,m =", (b1, b2, m), ":", reps, "random doodles per side; latest first crossing by coloured side:", worst)
for m, b1, b2 in [(3, 2, 3), (3, 2, 2)]:                                    # all doodles of two columns and one row
    n = 0
    for x in product(range(m), repeat=4):
        V, H = np.array(x[:2])[:, None], np.array(x[2:])[:, None]
        if V[0, 0]:
            for p in (0, 1): assert crossed(V, H, p, 0, b1, b2, m, p + 2) <= p + 2; n += 1
    print("1  b1,b2,m =", (b1, b2, m), ": all", n, "cells of all doodles with 2 columns, 1 row and a coloured left edge are crossed in time")
P = np.array([1, 1, 1, 0]); H = np.diff(P, prepend=0)[None] % 3; V = np.zeros_like(H)
assert crossed(V, H, 0, 3, 2, 3, 3, 5) == 99; print("2  (2,3,3): column with colours", H[0].tolist(), "on top sides: the cell in row 3 is not crossed in 5 levels, although the top edge has colour 1")
# it stays blank for ever: with 3 | b2 the sums P, XP, R (all e) and YP, YR, XYP of a cell determine those of its children only through YT_e, and all vanish here
YP = int(P[:3].sum()) % 3; assert P[3] == 0 and YP == 0; print("2  there P = 0, YP = 0 mod 3 and R = XP = 0, which reproduces itself")
V = np.ones((1, 1), int); H = V.copy(); last = []
for n in range(1, 6):
    V, H = level(V, H, 2, 3, 3); W, N = V.shape; open_ = np.ones((W, N), bool); A, B, age = V, H, 0
    while open_.any():
        A, B = level(A, B, 2, 3, 3); age += 1; s0, s1 = A.shape[0] // W, A.shape[1] // N; assert age <= 8
        open_ &= ~(A.reshape(W, s0, N, s1)[:, 1:].any((1, 3)) | B.reshape(W, s0, N, s1)[:, :, :, 1:].any((1, 3)))
    last.append(age)
print("3  blank page, (2,3,3): the last cell of level 1..5 is crossed after", last, "further levels")
print("ALL CHECKS PASSED")
