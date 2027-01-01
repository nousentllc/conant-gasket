#!/usr/bin/env python3
"""Second, separately written checks of four results of the independent review (folders 8, 9, 10).
Needs numpy.  A: D(37) = 7, so the triangular formula fails.  B: shares in dimensions 3 and 4.
C: the gaps along the bottom and right edge.  D: the bound that repairs Lemma 8.16."""
import itertools, random, sys
from functools import lru_cache
from math import comb
import numpy as np
DIG = list(itertools.product((0, 1), repeat=2))

@lru_cache(None)
def kap(e, i, j):            # [X^j] (1+X)^e ((1+X)^2-1)^i
    if j < 0: return 0
    if i == 0: return comb(e, j)
    return 2 * kap(e, i - 1, j - 1) + kap(e, i - 1, j - 2)
def jap(e, i, j): return kap(e, i, j + 1) - (kap(e, i - 1, j) if i else 0)

# ---------------------------------------------------------------- A
def system(j):
    """matrices of one level on the sums of weight < j+2, modulo 2^j"""
    q = 1 << j; W = j + 2
    ix = [(t, a, c) for t in (0, 1) for a in range(20) for c in range(20) if comb(a + t, 2) + comb(c, 2) < W]
    pos = {g: k for k, g in enumerate(ix)}; n = len(ix); M = {}
    for e, f in DIG:
        A = np.zeros((n, n), dtype=object)
        tr = lambda a, i: [((1, l, i), kap(e, l, a)) for l in range(a + 1)] + [((0, l, i), jap(e, l, a)) for l in range(a + 2)]
        for (t, a, c), r in pos.items():
            if t: terms = [(g, kap(f, i, c) * w) for i in range(c + 1) for g, w in tr(a, i)]
            else: terms = [((0, l, i), kap(f, i, c) * kap(e, l, a)) for i in range(c + 1) for l in range(a + 1)] \
                        + [(g, jap(f, i, c) * w) for i in range(c + 2) for g, w in tr(a, i)]
            for g, w in terms:
                if g in pos: A[r, pos[g]] = (A[r, pos[g]] + w) % q
        M[e, f] = A
    return q, pos, M
v2 = lambda x, j: j if x % (1 << j) == 0 else ((x % (1 << j)) & -(x % (1 << j))).bit_length() - 1
def echelon(rows, j):
    q = 1 << j; rows = [r % q for r in rows if (r % q).any()]; out = []; n = len(rows[0]) if rows else 0
    for c in range(n):
        while True:
            nz = [k for k, r in enumerate(rows) if r[c]]
            if not nz: break
            k = min(nz, key=lambda k: v2(int(rows[k][c]), j)); p = rows.pop(k); w = v2(int(p[c]), j)
            p = p * pow(int(p[c]) >> w, -1, q) % q
            rows = [(r - (int(r[c]) >> w) * p) % q for r in rows]; rows = [r for r in rows if r.any()]
            out.append((c, w, p)); e = p * (1 << (j - w)) % q
            if e.any(): rows.append(e)
            break
    return out
def residue(r, E, j):
    q = 1 << j; r = r % q
    for c, w, p in E:
        if r[c] and v2(int(r[c]), j) >= w: r = (r - (int(r[c]) >> w) * p) % q
    return r
def kernel(A, j):
    """generators of {s : A s = 0 mod 2^j} by diagonalising with column operations"""
    q = 1 << j; A = np.array(A, dtype=object) % q; m, n = A.shape; V = np.zeros((n, n), dtype=object)
    for i in range(n): V[i, i] = 1
    r = 0; vals = []
    while r < min(m, n):
        best = min(((v2(int(A[i, k]), j), i, k) for i in range(r, m) for k in range(r, n) if A[i, k]), default=None)
        if best is None: break
        w, i, k = best; A[[r, i]] = A[[i, r]]; A[:, [r, k]] = A[:, [k, r]]; V[:, [r, k]] = V[:, [k, r]]
        A[r] = A[r] * pow(int(A[r, r]) >> w, -1, q) % q
        for i in range(r + 1, m):
            if A[i, r]: A[i] = (A[i] - (int(A[i, r]) >> w) * A[r]) % q
        for k in range(r + 1, n):
            if A[r, k]: u = int(A[r, k]) >> w; A[:, k] = (A[:, k] - u * A[:, r]) % q; V[:, k] = (V[:, k] - u * V[:, r]) % q
        vals.append(w); r += 1
    return [V[:, k] * (1 << (j - vals[k]) if k < r else 1) % q for k in range(n) if (V[:, k] * (1 << (j - vals[k]) if k < r else 1) % q).any()]
def depth_ok(j, d):
    """is the fate with 2^(j+2) colours fixed in every cell d levels inside a white block for 2^j colours?"""
    q, pos, M = system(j); n = len(pos); row = lambda g: np.array([int(g == h) for h in pos], dtype=object)
    P = row((0, 0, 0)); T0 = (row((1, 0, 0)) + row((0, 1, 0))) % q
    E = echelon([P, T0], j); new = [P, T0]
    while new:
        nxt = []
        for r in new:
            for A in M.values():
                s = residue(r @ A % q, E, j)
                if s.any(): nxt.append(s)
        if nxt: E = echelon([p for _, _, p in E] + nxt, j); 
        new = [p for _, _, p in E] if nxt else []
    B = np.array([p for _, _, p in E], dtype=object); G = kernel(B, j)
    assert all(not (B @ g % q).any() for g in G)
    c = row((0, 2, 2)) @ M[1, 1] % q
    for _ in range(d): G = [p for _, _, p in echelon([A @ g % q for g in G for A in M.values()], j)]
    # below this level the function c only ever changes by odd factors, so its power of 2 is final
    return n, all((c @ A - 3 ** (e + f) * c) @ g % q == 0 for (e, f), A in M.items() for g in G)

print("A. D(37)")
for j, d in ((16, 5), (28, 6), (37, 7)):
    n, ok = depth_ok(j, d); print(f"   2^{j} colours, {n} sums: fate fixed {d} levels inside: {ok}"); assert ok
# the counterexample, drawn with the pen rule on a 10 x 3 doodle
E9 = lambda a, r: (-1) ** (a - r) * comb(a - 1, r - 1) if 1 <= r <= a else 0
A_ = [E9(9, 9 - i) + 2 ** 35 * E9(2, 9 - i) for i in range(10)]; Q = 1 << 40
V = np.zeros((10, 3), dtype=object); H = np.array([[x, -2 * x, x] for x in A_], dtype=object) % Q
for lev in range(6):
    N, K = V.shape; P = np.cumsum(H, axis=1) % Q; V2 = np.empty((2 * N, K), dtype=object); V2[0::2] = V; V2[1::2] = P
    T = np.cumsum(V2, axis=0) % Q; k = 2 ** lev
    inside = np.concatenate([P[9 * k:, 2 * k:].ravel(), T[18 * k:, 2 * k:].ravel()])
    assert all(int(x) % 2 ** 37 == 0 for x in inside)
    H2 = np.empty((2 * N, 2 * K), dtype=object); H2[:, 0::2] = np.repeat(H, 2, axis=0); H2[:, 1::2] = T; V, H = np.repeat(V2, 2, axis=1), H2
print("   the 10 x 3 doodle: every line drawn in its cell (9,2) during 6 levels is 0 modulo 2^37")
q, pos, M = system(39); q = 1 << 39
s = np.zeros(len(pos), dtype=object); s[pos[0, 9, 2]] = 1; s[pos[0, 2, 2]] = 2 ** 35
for _ in range(6): s = M[0, 0] @ s % q
rng = random.Random(3); res = {}
for first in ((0, 0), (1, 0)):
    seen = set()
    for _ in range(12):
        t = M[first] @ s % q
        for _ in range(260): t = M[rng.choice(DIG)] @ t % q
        seen.add(min(37, v2(int(t[pos[0, 2, 2]]), 39)))
    res[first] = seen
print("   six levels inside, final power of 2 in z (capped at 37) in two neighbouring children:", res)
assert res[(0, 0)] == {36} and res[(1, 0)] == {37}
print("   so six levels are not enough and seven are; the formula predicted", min(k for k in range(1, 20) if comb(k + 2, 2) >= 37))

# ---------------------------------------------------------------- B
def cube_share(D):
    """b = 2 in dimension D: each new sheet sees the field before it.  Chance that z = X_1^2...X_D^2 F_D ends even."""
    mom = list(itertools.product(range(3), repeat=D)); ix = {(i, a): k for k, (i, a) in enumerate(itertools.product(range(D), mom))}
    def cut_rows(ax, e):                      # row for each new moment, as a bit mask over the old ones
        R = [0] * len(ix)
        for (i, a), r in ix.items():
            sub = lambda l: a[:ax] + (l,) + a[ax + 1:]
            for l in range(3):
                if kap(e, l, a[ax]) & 1: R[r] ^= 1 << ix[i, sub(l)]
                if i == ax and jap(e, l, a[ax]) & 1: R[r] ^= 1 << ix[(i - 1) % D, sub(l)]
        return R
    R = {(ax, e): cut_rows(ax, e) for ax in range(D) for e in (0, 1)}
    def pull(u, w):                           # row vector times the level with digits w; the last cut is undone first
        for ax in range(D - 1, -1, -1):
            o = 0; T = R[ax, w[ax]]
            while u: b = u & -u; o ^= T[b.bit_length() - 1]; u ^= b
            u = o
        return u
    z = 1 << ix[D - 1, (2,) * D]; order = [z]; num = {z: 0}; edges = []
    for u in order:
        for w in itertools.product((0, 1), repeat=D):
            v = pull(u, w)
            if v not in num: num[v] = len(order); order.append(v)
            edges.append((num[u], num[v]))
    n = len(order); P = np.zeros((n, n))
    for i, k in edges: P[k, i] += 2.0 ** -D
    root = sum(1 << ix[i, (0,) * D] for i in range(D)); even = np.array([bin(u & root).count("1") % 2 == 0 for u in order], float)
    p = np.zeros(n); p[0] = 1; avg = None
    A = P - np.eye(n); A = np.vstack([A, np.ones(n)]); st = np.linalg.lstsq(A, np.r_[np.zeros(n), 1], rcond=None)[0]
    nb = {}; [nb.setdefault(i, set()).add(k) for i, k in edges]; rec = {int(st.argmax())}; todo = list(rec)
    while todo:
        new = nb[todo.pop()] - rec; rec |= new; todo += new
    return n, len(rec), float(st @ even), float(np.abs(P @ st - st).max())
print("B. share of the cube that stays white at 2^(D+1) colours")
for D, claim in ((2, 17 / 40), (3, 294619023251 / 569055820288), (4, 67752773685375595295940871667506318947073286119155811 / 137568108704440350823998505156816760318009759272714240)):
    n, r, s_, err = cube_share(D); print(f"   D={D}: {n} functions, {r} recurrent, share {s_:.12f}, claimed {claim:.12f}, residual {err:.1e}"); assert abs(s_ - claim) < 1e-9

# ---------------------------------------------------------------- C
print("C. gaps along the edges")
def kids(S, e, f):
    v, h, P, R, X, Y, YR, XY = S; T0 = R ^ X; T = T0 ^ (e * P); Y0 = YR ^ XY; Sg = Y0 ^ (e * Y)
    return ((1 - e) * v ^ e * P, (1 - f) * h ^ f * T, P ^ Sg ^ f * T, T, XY ^ f * X ^ e * (P ^ Y0 ^ f * T0), Sg ^ f * (P ^ Sg), f * T, XY ^ f * XY ^ e * (Y0 ^ f * (P ^ Y0)))
L = lambda t: [2 ** k + 1 for k in range(t - 1, -1, -2)] if t > 0 else []
def gaps(bits, N):
    c = [i for i, b in enumerate(bits) if b] + [N]; return [b - a for a, b in zip(c, c[1:]) if b - a > 1]
bot = rgt = np.array([[1], [1], [1], [1], [0], [0], [0], [0]])
for n in range(1, 19):
    a = [np.array(kids(bot, e, 1)) for e in (0, 1)]; bot = np.stack(a, 2).reshape(8, -1)
    a = [np.array(kids(rgt, 1, f)) for f in (0, 1)]; rgt = np.stack(a, 2).reshape(8, -1)
    assert gaps(rgt[1], 2 ** n) == L(n), n
    assert gaps(bot[0], 2 ** n) == (L(n - 1) + L(n - 2)[::-1] + L(n - 2) if n > 1 else []), n
print("   both ordered gap laws hold for levels 1 to 18; bottom edge at level 9:", L(8) + L(7)[::-1] + L(7))
# all levels: the last row and column are produced by one substitution on finitely many codes
def codes(S, side): v, h, P, R, X, Y, YR, XY = S; T = R ^ X ^ P; return (h, T, XY ^ Y, R) if side else (v, P, X ^ XY, Y)
tab = {}
for st in itertools.product((0, 1), repeat=8):
    if st[6] == st[3]:                                  # bottom row: the last row digit was 1, so YR = R
        k = codes(st, 0); im = tuple(codes(kids(st, e, 1), 0) for e in (0, 1)); assert tab.setdefault(k, im) == im
    k = codes(st, 1); im = tuple(codes(kids(st, 1, f), 1) for f in (0, 1)); assert tab.setdefault(k, im) == im
print("   the same rule on", len(tab), "codes produces both edges, so the recursion in 8-independent-review/Geometry.md covers all levels")

# ---------------------------------------------------------------- D
print("D. the bound v2(coefficient) >= max(i,j) - 3 for the scaled series")
import os
src = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "verify_vanishing.py")).read().split("cut = lambda P, n")[0]
ns = {}; exec(src, ns); S = ns["Series"](13); g = lambda m: max(0, m - 3); from fractions import Fraction as F
sc = lambda k, x: ns["val"](x) + comb(k[0], 2) + comb(k[1], 2)          # valuation of the scaled coefficient
assert all(sc(k, x) >= g(max(k)) for k, x in S.tau.items())
for i in range(12):
    for l in range(12):
        phi = {(i, l): F(2) ** (g(max(i, l)) - comb(i, 2) - comb(l, 2))}
        for e, f in DIG:
            assert all(sc(k, x) >= g(max(k)) for k, x in S.T(phi, e, f).items()), (i, l, e, f)
print("   tau and all four level maps respect it on every input with index below 12, outputs to 13")
one = S.T({(7, 7): F(2) ** -42}, 0, 0); odd = [k for k, x in one.items() if sc(k, x) == 0]
print("   one level moves the scaled unit vector (7,7) to", odd, "modulo 2: a plain shift, so no fixed word has rank one on the whole space")
print("all checks passed")
