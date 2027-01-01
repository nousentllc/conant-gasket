"""Checks every finite claim in 'The bubbles in the Conant gasket persist'.
Standard library only.  Run: python3 verify_bubbles.py      (a few seconds)

Part A simulates Conant's pen rule directly and knows nothing about tallies.
Parts B-G use the eight-bit recurrence; B ties it to the simulation.
"""
from collections import Counter
from itertools import product

NAMES = "v h P R Q W A B".split()
DIG = [(e, f) for e in (0, 1) for f in (0, 1)]          # e: right half, f: bottom half

# ---------- A. the pen rule, ray by ray ----------
def simulate(n):
    """V[x][y]: left side of cell (x,y) drawn; H[x][y]: top side drawn (y runs down)."""
    N = 1 << n
    V = [[0] * N for _ in range(N + 1)]
    H = [[0] * (N + 1) for _ in range(N)]
    V[0] = [1] * N; V[N] = [1] * N
    for x in range(N): H[x][0] = H[x][N] = 1
    s = N // 2
    while s:
        for x in range(s, N, 2 * s):                    # vertical rays, left to right
            pen = 1
            for y in range(N):
                if y and H[x][y]: pen ^= 1              # met a drawn segment: toggle
                V[x][y] = pen
        for y in range(s, N, 2 * s):                    # horizontal rays
            pen = 1
            for x in range(N):
                if x and V[x][y]: pen ^= 1
                H[x][y] = pen
        s //= 2
    return V, H

def facet(V, H, x, y):
    N = len(H); x0 = x1 = x; y0 = y1 = y
    while not V[x0][y]: x0 -= 1
    x1 += 1
    while not V[x1][y]: x1 += 1
    while not H[x][y0]: y0 -= 1
    y1 += 1
    while not H[x][y1]: y1 += 1
    assert all(V[x0][j] and V[x1][j] for j in range(y0, y1))
    assert all(H[i][y0] and H[i][y1] for i in range(x0, x1))
    assert not any(V[i][j] for i in range(x0 + 1, x1) for j in range(y0, y1))
    assert not any(H[i][j] for i in range(x0, x1) for j in range(y0 + 1, y1))
    return x0, y0, x1 - x0, y1 - y0

# ---------- B. the eight-bit recurrence ----------
def child(s, d):
    v, h, P, R, Q, W, A, B = s; e, f = d; e_, f_ = 1 - e, 1 - f
    t = R ^ Q ^ (e_ & P)
    return (P if e else v, t if f else h,
            P ^ W ^ B ^ (e_ & A) ^ (f_ & t), t,
            (B ^ (f_ & Q)) if e else (P ^ W ^ (f_ & R)),
            f_ & t,
            (W ^ B ^ (e_ & A)) if f else P,
            (B if e else W) if f else (0 if e else P))
ONE = (1,) * 8
def state(p, q, n):
    s = ONE
    for b in range(n - 1, -1, -1): s = child(s, (p >> b & 1, q >> b & 1))
    return s
bubble = lambda s: not any(s[2:])
def closure(starts, digits=DIG):
    seen = set(starts); st = list(seen)
    while st:
        s = st.pop()
        for d in digits:
            t = child(s, d)
            if t not in seen: seen.add(t); st.append(t)
    return seen

for n in range(1, 9):
    V, H = simulate(n); N = 1 << n
    P = [[0] * N for _ in range(N)]; R = [[0] * N for _ in range(N)]
    for x in range(N):
        for y in range(N):
            P[x][y] = H[x][y] ^ (P[x][y - 1] if y else 0)
            R[x][y] = V[x][y] ^ (R[x - 1][y] if x else 0)
    Q = [[0] * N for _ in range(N)]; W = [[0] * N for _ in range(N)]
    A = [[0] * N for _ in range(N)]; B = [[0] * N for _ in range(N)]
    for x in range(N):
        for y in range(N):
            Q[x][y] = P[x][y] ^ (Q[x - 1][y] if x else 0)
            W[x][y] = R[x][y] ^ (W[x][y - 1] if y else 0)
            A[x][y] = P[x][y] ^ (A[x][y - 1] if y else 0)
            B[x][y] = A[x][y] ^ (B[x - 1][y] if x else 0)
            assert state(x, y, n) == (V[x][y], H[x][y], P[x][y], R[x][y], Q[x][y], W[x][y], A[x][y], B[x][y])
print("B  recurrence = simulated pen rule on every cell, levels 1-8")

# ---------- C. criterion ----------
S = closure([ONE]); core = sorted(s for s in S if not bubble(s))
print("C  reachable states:", len(S), " bubble:", len(S) - len(core), " other:", len(core))
assert all(bubble(child(s, d)) for s in S if bubble(s) for d in DIG)
midline = lambda s: s[2] or (s[3] ^ s[4]) or (s[3] ^ s[4] ^ s[2])
depth = {}; k = 0; frontier = {s: {s} for s in core}
while len(depth) < len(core):
    k += 1
    for s in core:
        if s in depth: continue
        if any(midline(t) for t in frontier[s]): depth[s] = k
        else: frontier[s] = {child(t, d) for t in frontier[s] for d in DIG}
print("C  a nonzero tally gets a line drawn inside within", max(depth.values()), "levels")

# ---------- D. the two large blocks ----------
for p, q in ((5, 3), (6, 7)):
    s = ONE; print("D  cell", (p, q)); print("     start ", dict(zip(NAMES, s)))
    for b in (2, 1, 0):
        d = (p >> b & 1, q >> b & 1); s = child(s, d); print("    ", d, dict(zip(NAMES, s)))
    assert bubble(s)
right, bottom, left, top = [(1, 0), (1, 1)], [(0, 1), (1, 1)], [(0, 0), (0, 1)], [(0, 0), (1, 0)]
# block 1: walls at 5u-1, 6u, 3u-1, 4u+1 ; block 2: walls at 6u, 7u+1, 7u-1, 8u
def wall_check(n):
    V, H = simulate(n); u = 1 << (n - 3)
    assert facet(V, H, 5 * u, 3 * u) == (5 * u - 1, 3 * u - 1, u + 1, u + 2)
    assert facet(V, H, 6 * u, 7 * u) == (6 * u, 7 * u - 1, u + 1, u + 1)
for n in range(3, 11): wall_check(n)
print("D  simulated facets are (u+1)x(u+2) and (u+1)x(u+1), u=2^(n-3), levels 3-10")
# all levels: every cell touching a wall is a descendant along that side; corners included
def sides_ok():
    s = lambda p, q: state(p, q, 3)
    ok = True
    # each entry: neighbour cell, digits that keep hugging the block, which side must be drawn
    L1 = closure([s(4, 3)], right);  ok &= all(t[0] for t in L1)           # x=5u-1, block rows
    U1 = closure([s(5, 2)], bottom); ok &= all(t[1] for t in U1)           # y=3u-1, block columns
    ok &= all(t[0] for t in closure([s(6, 3)], left))                       # x=6u, block rows
    ok &= all(t[0] for t in closure([s(6, 2)], [(0, 1)]))                   # x=6u, row 3u-1
    ok &= all(t[0] for t in closure([s(6, 4)], [(0, 0)]))                   # x=6u, row 4u
    nw = closure([s(4, 2)], [(1, 1)]); ok &= all(t[0] and t[1] for t in nw) # corner cell NW
    sw = closure([s(4, 4)], [(1, 0)]); ok &= all(t[0] for t in sw)          # left wall, row 4u
    for cells, dg in (((5, 4), top), ((4, 4), [(1, 0)])):                   # y=4u+1
        for t in closure([s(*cells)], dg):                                  # new line under the top row
            ok &= child(t, (0, 1))[1] == 1 if cells == (5, 4) else True
            ok &= child(t, (1, 1))[1] == 1
    ok &= s(5, 5)[1] == 1 and s(4, 5)[1] == 1                               # level 3 itself
    U2 = closure([s(6, 6)], bottom); ok &= all(t[1] for t in U2)            # y=7u-1, block columns
    ok &= all(t[0] for t in closure([s(6, 7)], left)) and all(t[0] for t in closure([s(6, 6)], [(0, 1)]))
    for cell, dg in (((7, 7), left), ((7, 6), [(0, 1)])):                   # x=7u+1
        for t in closure([s(*cell)], dg):
            ok &= child(t, (1, dg[0][1]))[0] == 1 and child(t, (1, dg[-1][1]))[0] == 1
    ok &= all(t[1] for t in closure([s(7, 6)], [(0, 1)]))                   # y=7u-1, column 7u
    return ok
print("D  walls drawn at every later level (finite closure):", sides_ok()); assert sides_ok()
V, H = simulate(6); N = 64; seen = set(); areas = []
for x, y in product(range(N), repeat=2):
    if (x, y) in seen: continue
    a, b, w, h = facet(V, H, x, y); areas.append(w * h)
    seen |= {(i, j) for i in range(a, a + w) for j in range(b, b + h)}
areas.sort(reverse=True); assert sum(areas) == N * N
print("D  level 6:", len(areas), "facets, largest areas", areas[:3], "; 1/64 of the square is", N * N // 64)

# ---------- E. area ----------
d = {s: 0 for s in S if bubble(s)}; k = 0
while len(d) < len(S):
    k += 1
    d.update({s: k for s in S if s not in d and any(child(s, g) in d for g in DIG)})
print("E  every state has a bubble descendant within", k, "levels")

# ---------- F. dimension ----------
ix = {s: i for i, s in enumerate(core)}; K = len(core)
T = [Counter(ix[child(s, g)] for g in DIG if child(s, g) in ix) for s in core]
assert all(set(core) <= closure([s]) for s in core); print("F  the non-bubble states form one strongly connected class of", K)
M = [[int(i == j) for j in range(K)] for i in range(K)]; c = [1]          # Faddeev-LeVerrier
for k in range(1, K + 1):
    TM = [[sum(m * M[l][j] for l, m in T[i].items()) for j in range(K)] for i in range(K)]
    tr = sum(TM[i][i] for i in range(K)); assert tr % k == 0
    c.append(-tr // k); M = [[TM[i][j] + (c[-1] if i == j else 0) for j in range(K)] for i in range(K)]
q = [1, -5, 0, 20, -8, -16, 16, -16]; r = c[:]; quo = []
while len(r) >= len(q):
    f = r[0]; quo.append(f)
    for i, z in enumerate(q): r[i] -= f * z
    r.pop(0)
assert not any(r); print("F  q(y)=y^7-5y^6+20y^4-8y^3-16y^2+16y-16 divides the characteristic polynomial")
vec = [1.0] * K
for _ in range(400):
    w = [sum(m * vec[l] for l, m in T[i].items()) for i in range(K)]; lam = max(w); vec = [z / lam for z in w]
ev = lambda y: sum(z * y ** (7 - i) for i, z in enumerate(q))
from math import log2
assert ev(lam - 1e-9) * ev(lam + 1e-9) < 0
print("F  Perron root", lam, "is a root of q; log2 =", log2(lam))
p1 = [1, -1, -2, 2, -4, 0, 4, -4]                                         # reversed OEIS denominator factor
pp = [0] * 15
for i, a in enumerate(p1):
    for j, b in enumerate(p1): pp[i + j] += a * b * (-1) ** (7 - j)
assert [-z for z in pp[::2]] == q and not any(pp[1::2]); print("F  -p(x)p(-x) = q(x^2) for the OEIS factor p")

# ---------- G. shapes ----------
O = "O"; ch = lambda s, g: O if s == O else child(s, g)
isb = lambda s: s != O and bubble(s); vv = lambda s: 1 if s == O else s[0]; hh = lambda s: 1 if s == O else s[1]
def sub(p, w, a, b): return tuple(tuple(ch(p[(i + a) // 2][(j + b) // 2], ((i + a) % 2, (j + b) % 2)) for j in range(w)) for i in range(w))
P2 = {tuple(tuple(ONE if (a, b) == ij else O for b in (0, 1)) for a in (0, 1)) for ij in product((0, 1), repeat=2)}
st = list(P2)
while st:
    p = st.pop()
    for a, b in DIG:
        t = sub(p, 2, a, b)
        if t not in P2: P2.add(t); st.append(t)
P3 = {sub(p, 3, a, b) for p in P2 for a, b in DIG}
def sealed(digs):                                                         # states from which no cell hugging a side is ever a bubble
    return {s for s in core if not any(bubble(t) for t in closure([s], digs))}
NL, NR, NU, ND = sealed(right), sealed(left), sealed(bottom), sealed(top); shapes = Counter()
for p3 in P3:
    for a, b in DIG:
        p = sub(p3, 5, a, b); par = lambda i, j: p3[(i + a) // 2][(j + b) // 2]
        if not isb(p[2][2]) or isb(par(2, 2)): continue
        comp = {(2, 2)}; st = [(2, 2)]
        while st:
            i, j = st.pop()
            for i2, j2 in ((i + 1, j), (i - 1, j), (i, j + 1), (i, j - 1)):
                if (i2, j2) in comp or not isb(p[i2][j2]): continue
                if not (vv(p[max(i, i2)][j]) if j2 == j else hh(p[i][max(j, j2)])):
                    assert 0 < i2 < 4 and 0 < j2 < 4; comp.add((i2, j2)); st.append((i2, j2))
        assert not any(isb(par(i, j)) for i, j in comp)
        X = [i for i, _ in comp]; Yy = [j for _, j in comp]; x0, x1, y0, y1 = min(X), max(X), min(Yy), max(Yy)
        assert len(comp) == (x1 - x0 + 1) * (y1 - y0 + 1)
        assert all(vv(p[x0][j]) or p[x0 - 1][j] in NL for j in range(y0, y1 + 1))
        assert all(vv(p[x1 + 1][j]) or p[x1 + 1][j] in NR for j in range(y0, y1 + 1))
        assert all(hh(p[i][y0]) or p[i][y0 - 1] in NU for i in range(x0, x1 + 1))
        assert all(hh(p[i][y1 + 1]) or p[i][y1 + 1] in ND for i in range(x0, x1 + 1))
        shapes[(x1 - x0 + 1, y1 - y0 + 1)] += 1
print("G  neighbourhoods:", len(P2), "of 2x2,", len(P3), "of 3x3; newborn bubble shapes (width, height) in cells:", dict(shapes))
print("ALL CHECKS PASSED")
