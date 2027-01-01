"""Facets (regions) of the Conant gasket G_n: checks for the note conant_facets.  Needs numpy.  Run: python3 verify_facets.py   (a few seconds)

1. Region counts: an 81-state machine proves Barker's conjectured recurrence for A328078; compared with Sigrist's table.
2. The inventory of facet shapes: a list of 260 block types that is closed under one more step.
3. Families: a facet with both sides >= 3 has exactly one successor, of the same class (but some 3x3 facets go to 4x5).
4. The same facets read off McIlroy's own Program 1, and the shapes missing from his list (29).
"""
import re
from collections import Counter
from pathlib import Path
import numpy as np

def child(s, e, f):
    """six parities (P, R, XP, YP, YR, XYP) of a cell -> those of its child (e,f)"""
    P, R, XP, YP, YR, XYP = s; T = (R + XP + e * P) % 2; YT = (YR + XYP + e * YP) % 2
    return ((P + YT + f * T) % 2, T, (e * (P + YR + XYP + f * (R + XP)) + XYP + f * XP) % 2, (f * (P + YT) + YT) % 2, f * T % 2, (e * (f * (P + YR + XYP) + YR + XYP) + f * XYP + XYP) % 2)

# ---------- 1 ----------
def kid(s, e, f): v, h, *t = s; return (t[0] if e else v, (t[1] + t[2] + e * t[0]) % 2 if f else h) + child(tuple(t), e, f)
order = [(1, 1, 1, 1, 0, 0, 0, 0)]; at = {order[0]: 0}; M = []
while len(M) < len(order):
    row = []
    for e in (0, 1):
        for f in (0, 1):
            t = kid(order[len(M)], e, f)
            if t not in at: at[t] = len(order); order.append(t)
            row.append(at[t])
    M.append(row)
S = len(order); x = [1] + [0] * (S - 1); a = []
for n in range(2 * S + 40):                                               # a facet <-> its cell with a wall on the left and a wall on top
    a.append(sum(c for c, s in zip(x, order) if s[0] and s[1]))                                  # stage 2n
    a.append(sum(c * (s[0] + s[2]) for c, s in zip(x, order) if s[1]))                           # stage 2n+1: only the verticals drawn
    y = [0] * S
    for c, r in zip(x, M):
        for j in r: y[j] += c
    x = y
c = [2, 2, -6, 7, -4, -12, 20, -12, 0, 12, -16, 8]                         # Barker's conjecture in A328078
ok = all(a[n] == sum(q * a[n - 1 - i] for i, q in enumerate(c)) for n in range(13, len(a)))
table = [int(l.split()[1]) for l in (Path(__file__).resolve().parent.parent / "4-sources/sigrist/region-counts-n0-to-42.txt").read_text().splitlines() if re.match(r"^\d+ \d+", l)]
print("1  states:", S, "; Barker's recurrence holds for", len(a) - 13, "consecutive terms (", S, "of each parity would do ):", ok, "; equals Sigrist's table for n = 0 ..", len(table) - 1, ":", a[:len(table)] == table)
assert S == 81 and ok and a[:len(table)] == table

# ---------- 2 ----------
def split(A):
    """the facets of the next level inside a facet; A[p][q] = parities of its cells"""
    W, H = 2 * len(A), 2 * len(A[0]); B = [[child(A[p // 2][q // 2], p % 2, q % 2) for q in range(H)] for p in range(W)]; seen = [[False] * H for _ in range(W)]; out = []
    vw = lambda x, y: x % 2 and A[x // 2][y // 2][0]; hw = lambda x, y: y % 2 and (A[x // 2][y // 2][1] + A[x // 2][y // 2][2] + x % 2 * A[x // 2][y // 2][0]) % 2
    for x0 in range(W):
        for y0 in range(H):
            if seen[x0][y0]: continue
            x1, y1 = x0, y0
            while x1 + 1 < W and not vw(x1 + 1, y0) and not seen[x1 + 1][y0]: x1 += 1
            while y1 + 1 < H and not hw(x0, y1 + 1): y1 += 1
            for p in range(x0, x1 + 1):
                for q in range(y0, y1 + 1):
                    assert not seen[p][q] and not (p > x0 and vw(p, q)) and not (q > y0 and hw(p, q)); seen[p][q] = True
            out.append(tuple(tuple(B[p][y0:y1 + 1]) for p in range(x0, x1 + 1)))
    return out
MIN = 8                                                                    # runs of lines with period <= 2 are cut, two lines at a time, to 8 or 9 lines
def cut(L):
    L = list(L); gone = 0; i = 0
    while i < len(L):
        j = i + 2
        while j < len(L) and L[j] == L[j - 2]: j += 1
        if j - i > MIN + 1: k = (j - i - MIN) // 2 * 2; del L[i + MIN:i + MIN + k]; gone += k; i = 0
        else: i += 1
    return tuple(L), gone
def side(d, gone): i = (d - 1).bit_length() - 1; return ("long", d - 2 ** i, i) if gone else ("=", d, 0)   # long: 2^i + 1 or 2^i + 2
def key(A):
    B, gx = cut(A); C, gy = cut(zip(*B)); w, h = side(len(A), gx), side(len(A[0]), gy)
    if gx and gy: e = w[2] - h[2]                                          # both sides long: the difference of the exponents
    elif gx and h[1] >= 3: e = ("w", w[2])                                 # one side long, the other exact and >= 3: the exponent itself, since a child may be long in both directions
    elif gy and w[1] >= 3: e = ("h", h[2])                                 # (if the exact side is 1 or 2, a child has that side <= 4, which is never cut)
    else: e = None
    return tuple(zip(*C)), w[:2], h[:2], e
level = {(((1, 1, 0, 0, 0, 0),),)}; rep = {}; kids = {}; new = []; same = True; counts = Counter(level); shapes7 = None
for n in range(13):
    nxt = set(); fresh = 0
    for A in level:
        k = key(A); fresh += k not in rep; rep.setdefault(k, A); ch = split(A); ks = frozenset(map(key, ch)); same &= kids.setdefault(k, ks) == ks; nxt.update(ch)
    new.append(fresh); level = nxt
closed = all(c in rep for s in kids.values() for c in s); biggest = max(max(len(k[0]), len(k[0][0])) for k in rep)
print("2  block types:", len(rep), "; new ones at levels 0 .. 12:", new, "; closed:", closed, "; children depend only on the type:", same, "; longest side of a reduced type:", biggest); assert closed and same and new[-2:] == [0, 0] and biggest <= 10
assert all(s[0] == "=" or s[1] in (1, 2) for k in rep for s in k[1:3])       # true long sides are 2^i + 1 or 2^i + 2
print("2  types shortened in one direction only, other side >= 3:", sorted(Counter((len(A), len(A[0])) for k, A in rep.items() if isinstance(k[3], tuple)).items()))
one = lambda k: isinstance(k[3], tuple)                                     # shortened in one direction, other side >= 3: these types carry an exponent
thinlong = [k for k in rep if k[3] is None and "long" in (k[1][0], k[2][0])]; both = [k for k in rep if isinstance(k[3], int)]
print("2  types without a stored exponent: shortened in one direction, other side 1 or 2:", len(thinlong), "; in both:", len(both), "; any child that would need the exponent:", any(one(c) for k in thinlong + both for c in kids[k]))
assert thinlong and both and not any(one(c) for k in thinlong + both for c in kids[k])
R = [1] + [2 ** k + 1 for k in range(40)]                                  # R_0, R_1, ... = 1, 2, 3, 5, 9, ...
classes = {"R_k x R_k": lambda k: (R[k], R[k]), "R_k x R_(k+1)": lambda k: (R[k], R[k + 1]), "R_k x 2R_k": lambda k: (R[k], 2 * R[k]), "R_(k+1) x 2R_k": lambda k: (R[k + 1], 2 * R[k]), "2R_k x R_(k+2)": lambda k: (2 * R[k], R[k + 2]), "2R_k x R_(k+1)": lambda k: (2 * R[k], R[k + 1])}
where = {f(k): (nm, k) for nm, f in classes.items() for k in range(1, 20) if min(f(k)) >= 3}; big = [k for k in rep if min(len(rep[k]), len(rep[k][0])) >= 3]; seen = Counter(where[len(rep[k]), len(rep[k][0])][0] for k in big)
print("2  types with both sides >= 3 by class:", dict(seen)); thin = sorted({(k[1][1] if k[1][0] == "=" else "2^i+%d" % k[1][1], k[2][1] if k[2][0] == "=" else "2^i+%d" % k[2][1]) for k in rep if min(len(rep[k]), len(rep[k][0])) <= 2}, key=str); print("2  thin shapes:", thin)

shape = lambda k: (k[1], k[2]); base = ({len(A) for A in rep.values()}, len(rep), {shape(k) for k in rep}); keep = MIN
for MIN in (10, 14, 16, 18):                                               # the same search with longer strips kept: same shapes, closes again
    lv = {(((1, 1, 0, 0, 0, 0),),)}; r2 = {}; k2 = {}; good = True; add = []
    for n in range(14):
        nx = set(); fr = 0
        for A in lv:
            k = key(A); fr += k not in r2; r2.setdefault(k, A); chh = split(A); ks = frozenset(map(key, chh)); good &= k2.setdefault(k, ks) == ks; nx.update(chh)
        add.append(fr); lv = nx
    ok2 = all((len(A), len(A[0])) in where for A in r2.values() if min(len(A), len(A[0])) >= 3)
    print("2  strips cut to", MIN, "or", MIN + 1, "lines instead of 8 or 9:", len(r2), "types; closed and consistent:", good and add[-2:] == [0, 0] and all(c in r2 for t in k2.values() for c in t), "; only the listed shapes:", ok2); assert good and ok2 and add[-2:] == [0, 0]
MIN = keep

# ---------- 3 ----------
odd = Counter()
for k in big:
    A = rep[k]; w, h = len(A), len(A[0]); s = [B for B in split(A) if len(B) >= 2 * w - 2 and len(B[0]) >= 2 * h - 2]; assert len(s) == 1
    assert all(min(len(B), len(B[0])) == 1 for B in split(A) if B is not s[0] and B != s[0])   # all other new facets are thin
    nm, i = where[w, h]; t = (len(s[0]), len(s[0][0]))
    if where[t] != (nm, i + 1): odd[(w, h), t] += 1
print("3  each of the", len(big), "types with both sides >= 3 has exactly one successor, in the same class with k+1; exceptions:", dict(odd)); assert set(odd) == {((3, 3), (4, 5))}

# ---------- 4 ----------
N = 2 ** 7; G = np.zeros((N + 3, N + 4, 2), np.int8); G[1, 2] = 1            # v(i,j) = G[i+1,j+2,0], h(i,j) = G[i+1,j+2,1]
for i in range(N + 1):
    for j in range(N + 1):
        G[i + 1, j + 2, 0] = G[i // 2 + 1, j // 2 + 2, 0] if i % 2 == 0 else G[i + 1, j, 0] ^ G[i // 2 + 1, j // 2 + 2, 1]
        G[i + 1, j + 2, 1] = G[i // 2 + 1, j // 2 + 2, 1] if j % 2 == 0 else G[i, j + 2, 1] ^ G[i + 1, j + 2, 0]
v, h = G[1:, 2:, 0], G[1:, 2:, 1]; D = Counter(); spot = {}
for p in range(N):
    for q in range(N):
        if v[p, q] and h[p, q]:                                           # lower left cell of a facet
            w = 1
            while not v[p + w, q]: w += 1
            t = 1
            while not h[p, q + t]: t += 1
            assert not v[p + 1:p + w, q:q + t].any() and not h[p:p + w, q + 1:q + t].any(); D[w, t] += 1; spot.setdefault((w, t), (p, q))
lev = Counter({(((1, 1, 0, 0, 0, 0),),): 1})
for _ in range(7):
    nx = Counter()
    for A, m in lev.items():
        for B in split(A): nx[B] += m
    lev = nx
mine = Counter()
for A, m in lev.items(): mine[len(A), len(A[0])] += m
his = {s for k in range(12) for s in [(1, R[k]), (2, R[k]), (R[k], 1), (R[k], 2), (R[k], R[k]), (R[k], 2 * R[k]), (R[k + 1], 2 * R[k]), (R[k], R[k + 1]), (2 * R[k], R[k + 2])]}
extra = {s: m for s, m in sorted(D.items()) if s not in his}; print("4  G_7 by McIlroy's Program 1:", sum(D.values()), "facets, same shapes as above:", D == mine, "; not in list (29), width x height: number", extra)
print("4  first positions (left, bottom):", {s: spot[s] for s in [(4, 3), (6, 5), (10, 9), (1, 4), (4, 1), (4, 2)]}); assert D == mine and (4, 3) in extra
print("ALL CHECKS PASSED")
