"""Checks for the results added after the second round with Co-Scientist.  Needs numpy, scipy.  Run: python3 verify_wave2.py   (about two minutes)

A. Mirror images: the unique maps sigma, the defect sets, and the colour-symmetric trains, drawn directly.
B. Every line ends on another line: regions are rectangles for all b, m (blank page); T-junctions number 2a-2 for m = 2.
C. Blank page, prime l not dividing b(b-1): the functional equation, and k^2+k+2 independent colours, drawn directly.
D. Bubbles for every number of colours: the coefficients alpha_a, and explicit bubbles for 2^k colours.
E. The conserved parity Phi_K: invariance, uniqueness, and that it decides the fate.
F. Why the fate law is special to b = 2.
G. White blocks of a doodle can be of two kinds.
"""
import itertools
from collections import defaultdict
import numpy as np, scipy.sparse as ss
from scipy.sparse.csgraph import connected_components
from verify_classification import simulate, transfer, system

B1 = lambda B: {0: [(1,0,0,0,0,0), (B,0,0,1,0,1), (B*B,0,0,0,1,1), (B,1,0,0,0,1), (1,0,1,1,0,0), (B,0,1,0,1,0), (1,1,1,0,0,0)], 1: [(1,0,0,1,0,0), (B,0,0,0,1,0), (1,1,0,0,0,0)]}
memo = {}
def tr(b, i, s, e):
    if (b, i, s, e) not in memo: memo[b, i, s, e] = transfer(b, i, s, e)
    return memo[b, i, s, e]
def row(b, g, e, f):
    """the sum g = (t,a,c) (t=0: X^aY^cP, t=1: X^aY^cR) at child (e,f), as an exact integer combination of sums at the parent"""
    t, i, j = g; out = defaultdict(int)
    for co, sx, sy, t2, dx, dy in B1(b - 1)[t]:
        for i2, x in enumerate(tr(b, i, sx, e)):
            for j2, w in enumerate(tr(b, j, sy, f)):
                if co * x * w: out[t2, i2 + dx, j2 + dy] += co * x * w
    return {k: v for k, v in out.items() if v}
def matrix(b, gens, e, f):
    at = {g: n for n, g in enumerate(gens)}; M = [[0] * len(gens) for _ in gens]
    for n, g in enumerate(gens):
        for h, c in row(b, g, e, f).items():
            if h in at: M[n][at[h]] = c
    return np.array(M, dtype=object)
def rank2(rows):
    piv = {}
    for r in rows:
        while r:
            h = r.bit_length()
            if h not in piv: piv[h] = r; break
            r ^= piv[h]
    return len(piv)
def nullity2(A):
    A = np.array(A, dtype=object) % 2; return A.shape[1] - rank2([int("".join(map(str, r)), 2) for r in A.tolist()])
bits = list(itertools.product((0, 1), repeat=2))

# ---------- A ----------
SIX = [(0,0,0), (1,0,0), (0,1,0), (0,0,1), (1,0,1), (0,1,1)]                          # P R XP YP YR XYP
M = {d: (matrix(2, SIX, *d) % 2).astype(int) for d in bits}
sig = {(0,0): np.eye(6, dtype=int), (1,0): np.eye(6, dtype=int), (0,1): np.eye(6, dtype=int)}
for i, j in ((2,0), (5,3)): sig[1,0][i, j] = 1
for i, j in ((3,0), (4,1), (5,2)): sig[0,1][i, j] = 1
sig[1,1] = sig[1,0] @ sig[0,1] % 2
for D in bits:
    eq = []
    for d in bits:
        d2 = (d[0] ^ D[0], d[1] ^ D[1]); assert ((M[d2] @ sig[D] - sig[D] @ M[d]) % 2 == 0).all()
        eq.append(np.kron(M[d2], np.eye(6, dtype=int)) + np.kron(np.eye(6, dtype=int), M[d].T))   # L -> M_{d2} L + L M_d, row by row
    assert nullity2(np.vstack(eq)) == 1
assert nullity2(np.vstack([M[d] + np.eye(6, dtype=int) for d in bits])) == 0
print("A  for each flip exactly one nonzero linear map commutes with subdivision; no constant shift does")
def closed_classes(ds):
    n = 64; vec = [np.array([x >> (5 - i) & 1 for i in range(6)]) for x in range(n)]; num = lambda v: int("".join(map(str, v)), 2)
    e = [(x, num(M[d] @ vec[x] % 2)) for x in range(n) for d in ds]; g = ss.csr_matrix((np.ones(len(e)), tuple(zip(*e))), shape=(n, n)); k, l = connected_components(g, directed=True, connection="strong")
    out = {l[x] for x, y in e if l[x] != l[y]}; return [[tuple(vec[x]) for x in range(n) if l[x] == c] for c in range(k) if c not in out]
cv, ch = closed_classes([(1,0), (1,1)]), closed_classes([(0,1), (1,1)])
print("A  closed classes of defects along a vertical axis:", [[("".join(map(str, map(int, v)))) for v in c] for c in cv]); print("A  along a horizontal axis:", [[("".join(map(str, map(int, v)))) for v in c] for c in ch])
OV = {(1,0,1,0,0,0), (1,0,1,1,0,1)}; CH = {(0,1,0,0,1,0)}; OH = {(1,0,0,1,0,0), (1,1,1,1,1,1)}
n = 9; V, H = simulate(2, 2, n); st = lambda F, a: (np.cumsum(F, a) - F) % 2
P = np.cumsum(H, 1) % 2; R = np.cumsum(V, 0) % 2; XP = st(P, 0); T = np.stack([P, R, XP, st(P, 1), st(R, 1), st(XP, 1)])
cell = lambda i, j: T[:, i, j]; tup = lambda v: tuple(int(x) % 2 for x in v)
def train(name, i0, j0, j1, orbit, turn=False):                                            # vertical axis at i0
    ok = {tup(cell(i0 - 1, j) + sig[1, int(turn)] @ cell(i0, j0 + j1 - 1 - j if turn else j)) for j in range(j0, j1)} <= orbit; m = 0
    while (j1 << m) <= 2 ** n and ((i0 + 1) << m) < 2 ** n:
        i, a, b = i0 << m, j0 << m, j1 << m; mir = lambda j: a + b - 1 - j if turn else j
        for j in range(a, b):
            ok &= all(V[i - 2**k, j] != V[i + 2**k, mir(j)] for k in range(m + 1))
            if j > a: ok &= H[i - 1, j] == H[i, a + b - j if turn else j]
        m += 1
    print("A  %s: defects at the start in the closed set, and drawn as stated for %d sizes:" % (name, m), bool(ok)); assert ok and m >= 3
train("McIlroy's train at 6 (half turn)", 6, 0, 8, OV, True); train("mirror train at 8, rows 16-31", 8, 16, 32, OV); train("mirror train at 12, rows 32-47", 12, 32, 48, OV)
def trainh(name, j0, i0, i1, orbit):
    ok = {tup(cell(i, j0 - 1) + sig[0, 1] @ cell(i, j0)) for i in range(i0, i1)} <= orbit; m = 0; flat = orbit == CH
    while (i1 << m) <= 2 ** n and ((j0 + 1) << m) < 2 ** n:
        j, a, b = j0 << m, i0 << m, i1 << m
        for i in range(a, b):
            if i > a: ok &= (V[i, j - 1] == V[i, j]) == flat
            if flat: ok &= all(H[i, j - 2**k] != H[i, j + 2**k] for k in range(m + 1))
            else: ok &= (H[i, j - 1] != H[i, j + 1]) == bool(i % 2)
        m += 1
    print("A  %s: defects at the start in the closed set, and drawn as stated for %d sizes:" % (name, m), bool(ok)); assert ok and m >= 3
trainh("horizontal train at 16, columns 16-31", 16, 16, 32, CH); trainh("horizontal train at 8, columns 0-7", 8, 0, 8, OH)

# ---------- B ----------
def junctions(b, m, n):
    V, H = simulate(b, m, n); N = len(V); v = np.pad(V != 0, 1); h = np.pad(H != 0, 1); v[N + 1, 1:N + 1] = 1; h[1:N + 1, N + 1] = 1     # right and bottom frame
    # around the grid point (i,j): v[i,j-1] above, v[i,j] below, h[i-1,j] left, h[i,j] right
    up, dn, lf, rt = v[1:, :-1], v[1:, 1:], h[:-1, 1:], h[1:, 1:]; deg = up.astype(int) + dn + lf + rt; through = (up & dn) | (lf & rt); inner = np.zeros_like(deg, bool); inner[1:-1, 1:-1] = 1
    bad = ((deg > 0) & ~through & inner).sum(); corner = (deg == 2) & ~through
    return int(bad), int(corner.sum()), int(((deg == 3)).sum()), int(((deg == 4)).sum()), int(((v[1:N+1, 1:N+1]) & (h[1:N+1, 1:N+1])).sum())
for b, m, n_ in ((2,2,8), (2,3,7), (2,4,7), (2,8,7), (3,2,5), (3,3,5), (4,2,4), (4,3,4), (5,3,3), (6,8,3)):
    bad, corner, T3, X4, corners = junctions(b, m, n_); assert bad == 0 and corner == 4 and (m > 2 or X4 == 0) and T3 + 2 * X4 == 2 * corners - 2
print("B  ten rules: at every point where a line is drawn some line runs straight through; with two colours no crossings; T + 2X = 2(regions) - 2")

# ---------- C ----------
def ser(b, l, N):
    n = 1
    while b ** n < N: n += 1
    V, H = simulate(b, l, n); return np.cumsum(H, 1)[:N, :N] % l, np.cumsum(V, 0)[:N, :N] % l
def mul(A, B, l):
    N = len(A); C = np.zeros((N, N), np.int64)
    for i in range(N):
        for j in range(N):
            if A[i, j]: C[i:, j:] += A[i, j] * B[:N - i, :N - j]
    return C % l
def blow(A, b): C = np.zeros_like(A); k = (len(A) + b - 1) // b; C[::b, ::b] = A[:k, :k]; return C
for b, l in ((2,3), (2,5), (3,5), (4,5), (4,7), (5,3), (5,7)):
    N = 40; P_, R_ = ser(b, l, N); r = np.array([0 if i % b == 0 else 1 for i in range(N)]); rx = np.zeros((N, N), int); ry = rx.copy(); rx[:, 0] = r; ry[0] = r
    Pb, Rb = blow(P_, b), blow(R_, b)                                                          # F = P/R:  1/F(x^b,y^b) = 1/(F - r(y)) - r(x), cleared of denominators
    lhs = mul(Rb + mul(rx, Pb, l), (P_ - mul(ry, R_, l)) % l, l); rhs = mul(Pb, R_, l); assert ((lhs - rhs) % l == 0).all()
print("C  the functional equation holds up to degree 39 in x and y for seven pairs (b, l)")
def blank_rank(b, l, k, n0):
    V, H = simulate(b, l, n0 + k); s = b ** k; C = b ** n0
    F = np.concatenate([Z.reshape(C, s, C, s).transpose(1, 3, 0, 2).reshape(s * s, C * C) for Z in (V, H)]); F = np.unique(F % l, axis=0).astype(np.int64); rk = 0
    for c in range(F.shape[1]):
        nz = np.nonzero(F[rk:, c])[0]
        if not len(nz): continue
        i = rk + nz[0]; F[[rk, i]] = F[[i, rk]]; F[rk] = F[rk] * pow(int(F[rk, c]), -1, l) % l; q = F[:, c].copy(); q[rk] = 0; t = np.nonzero(q)[0]; F[t] = (F[t] - np.outer(q[t], F[rk])) % l; rk += 1
        if rk == len(F): break
    return rk
for b, l, km, n0 in ((2,3,7,4), (2,5,7,4), (3,5,4,3), (4,5,3,2), (3,7,4,3)):
    r = [blank_rank(b, l, k, n0) for k in range(1, km + 1)]; print("C  blank page, b = %d, l = %d: independent colour functions at depth k = 1..%d:" % (b, l, km), r); assert r == [k*k + k + 2 for k in range(1, km + 1)]

# ---------- D ----------
def val2(x, cap=99): return cap if x == 0 else (x & -x).bit_length() - 1
d = lambda g: (g[1] + g[0]) * (g[1] + g[0] - 1) // 2 + g[2] * (g[2] - 1) // 2                        # the weight
for b in (2, 6, 10, 14, 18, 22):
    for g in [(t, i, j) for t in (0, 1) for i in range(6) for j in range(6)]:
        for e, f in itertools.product(range(min(b, 8)), repeat=2):
            assert all(val2(c) >= d(h) - d(g) for h, c in row(b, g, e, f).items())
print("D  the valuation lemma holds for all sums of order <= 5, b = 2, 6, ..., 22")
SET = {2: [(1,0), (1,1), (1,0), (0,1), (0,0), (1,0), (0,0), (0,0)], 6: [(0,0), (0,1), (0,3), (1,2), (0,0), (0,0)]}
def word_and_alpha(b, k):
    """projection W^N modulo 2^r onto z, and the row whose value on the top row of the blank page is f(p)"""
    r = k - 2; K = r + 3; mod = 2 ** r; gens = [(t, i, j) for t in (0, 1) for i in range(K + 1) for j in range(K + 1)]; at = {g: n for n, g in enumerate(gens)}
    MM = {}
    def mat(e, f):
        if (e, f) not in MM: MM[e, f] = (matrix(b, gens, e, f) % mod).astype(np.int64)
        return MM[e, f]
    W = np.eye(len(gens), dtype=np.int64)
    for x in SET[2 if b == 2 else 6]: W = mat(*x) @ W % mod
    N = 1
    A = W
    while N < 8 * mod or N < 4 * K: A = A @ A % mod; N *= 2
    z = at[0, 2, 2]; assert A[z, z] % 2 == 1 and ((A @ A - A) % mod == 0).all()
    u = A[z] * pow(int(A[z, z]), -1, mod) % mod; step = (0, 1) if b == 2 else (1, 2); vr = u @ mat(*step) % mod; g = lambda t, a: int(vr[at[t, a, 0]]) if 0 <= a <= K else 0
    return [(g(0, a) + g(1, a) + g(1, a - 1)) % mod for a in range(K + 1)], step, N, gens, mat
from math import comb
for b in [2] + list(range(6, 71, 4)):
    al = word_and_alpha(b, 5)[0]; assert al[1] % 2 == 1 and al[2] % 4 == 0 and al[3] % 4 == 0 and all(x % 8 == 0 or val2(x) >= a * (a - 1) // 2 - 2 for a, x in enumerate(al) if a >= 4)
    if b < 20: print("D  b = %d: alpha_0..alpha_3 modulo 8 =" % b, al[:4])
print("D  alpha_1 odd, alpha_2 and alpha_3 divisible by 4 for b = 2 and b = 6, 10, ..., 70 (one full period is 16)")
G4 = [(t, i, j) for t in (0, 1) for i in range(4) for j in range(4)]; M4 = {}
def later_colours_vanish_mod4(tau, b):
    """are all later colours of a state 0 modulo 4?  sums of order <= 3 are closed modulo 4; only those that colours can feel are kept"""
    if b not in M4:
        Ms, leak = system(b, 4, 3, list(itertools.product(range(b), repeat=2))); assert leak == 0; Ms = list(Ms.values()); need = {G4.index(g) for g in ((0,0,0), (1,0,0), (0,1,0))}
        while True:
            n2 = need.union(*(np.nonzero(X[k])[0].tolist() for X in Ms for k in need))
            if n2 == need: break
            need = n2
        need = sorted(need); M4[b] = need, [X[np.ix_(need, need)] for X in Ms]
    need, Ms = M4[b]; at = [need.index(G4.index(g)) for g in ((0,0,0), (1,0,0), (0,1,0))]; s0 = np.array(tau)[need] % 4; S = {tuple(s0)}; todo = [s0]
    while todo:
        x = todo.pop()
        if x[at[0]] % 4 or (x[at[1]] + (b - 1) * x[at[2]]) % 4: return False
        for X in Ms:
            t = X @ x % 4; q = tuple(t.tolist())
            if q not in S: S.add(q); todo.append(t)
    return True
FILL2 = [(0,0), (0,1), (0,0), (1,1), (0,1), (0,1), (1,1)]                                           # the seven digits of Theorem 'fill', Case 2
u = FILL2 + [(0,0), (0,0)] + FILL2
for b, ks in ((2, range(3, 13)), (6, range(3, 9)), (10, range(3, 7))):
    got = []
    for k in ks:
        al, step, N, gens, mat = word_and_alpha(b, k); r = k - 2; f = lambda p: sum(x * comb(p, a) for a, x in enumerate(al)) % 2**r
        assert sorted(map(f, range(2**r))) == list(range(2**r)); p = next(p for p in range(2**r) if f(p) == 0)
        m = 2 ** k; K = k + 1; G = [(t, i, j) for t in (0, 1) for i in range(K + 1) for j in range(K + 1)]; s = np.array([(comb(p, i) if j == 0 else 0) if t == 0 else (comb(p + 1, i + 1) if j == 0 else 0) for t, i, j in G], dtype=object) % m
        cache = {}
        def go(s, x):
            if x not in cache: cache[x] = matrix(b, G, *x) % m
            return cache[x] @ s % m
        s = go(s, step); n_ = 0
        while any(x % 2**r for x in s) and n_ < 4 * N:
            for x in SET[2 if b == 2 else 6]: s = go(s, x)
            n_ += 1
        assert not any(x % 2**r for x in s)
        for x in u: s = go(s, x)
        assert not any(x % 2**r for x in s) and later_colours_vanish_mod4([int(s[G.index(g)]) // 2**r % 4 if g in G else 0 for g in G4], b); got.append((k, p, 1 + n_ * len(SET[2 if b == 2 else 6]) + len(u)))
    print("D  b = %d: a bubble for 2^k colours on the blank page, (k, start column p, digits after it):" % b, got)

# ---------- E ----------
def weighted(b, K, digs):
    lim = 2
    while lim * (lim - 1) // 2 < K: lim += 1
    G = sorted([(t, i, j) for t in (0, 1) for i in range(lim + 1) for j in range(lim + 1) if d((t, i, j)) < K], key=d); at = {g: n for n, g in enumerate(G)}; out = {}
    for x in digs:
        A = np.zeros((len(G),) * 2, int)
        for g in G:
            for h, c in row(b, g, *x).items():
                if d(h) >= K: assert val2(c) >= K - d(g); continue
                A[at[g], at[h]] = 0 if d(h) < d(g) else (c >> (d(h) - d(g))) % 2
        out[x] = A
    return G, at, out
small = None
for b, Ks in ((2, range(3, 17)), (6, range(3, 13)), (10, range(3, 9)), (14, range(3, 7)), (34, range(3, 5)), (66, range(3, 5))):
    for K in Ks:
        G, at, Ms = weighted(b, K, list(itertools.product(range(min(b, 8)), repeat=2))); phi = np.array([int((g[0] == 0 and g[1] >= 2 and g[2] >= 2) or (g[0] == 1 and g[1] >= 1 and g[2] >= 2)) for g in G])
        assert all(((phi @ A - phi) % 2 == 0).all() for A in Ms.values()); assert nullity2(np.vstack([(Ms[x] + np.eye(len(G), dtype=int)).T for x in bits])) == 1
        z = at[0,2,2]
        for A in Ms.values():
            for i, g in enumerate(G):
                for j, h in enumerate(G):
                    if A[i, j] and d(g) >= 2: assert d(h) > d(g) or (g == (0,2,2) and h in ((0,2,2), (1,1,2)))
            assert not any(A[i].any() for i, g in enumerate(G) if g[0] == 1 and d(g) >= 1)
        low = [[tuple(A[i, j] for j, h in enumerate(G) if d(h) <= 1) for i, g in enumerate(G) if d(g) <= 1] for A in (Ms[x] for x in bits)]
        small = small or low; assert low == small
        rng = np.random.default_rng(K); keys = list(Ms)                                       # after K levels the weighted z equals Phi_K, whatever the digits
        for _ in range(40):
            X = np.eye(len(G), dtype=int)
            for _ in range(K): X = Ms[keys[rng.integers(len(keys))]] @ X % 2
            assert (X[z] == phi).all() and not any(X[i].any() for i, g in enumerate(G) if d(g) >= 3 or (g[0] == 1 and d(g) >= 1))
    print("E  b = %d, K up to %d (%d sums): Phi_K is conserved by every digit pair and is the only such parity; after K levels it is the parity of z / 2^(K-3)" % (b, Ks[-1], len(G)))

# ---------- F ----------
G2 = [(t, i, j) for t in (0, 1) for i in range(3) for j in range(3)]; at = {g: n for n, g in enumerate(G2)}; hi = [n for n, g in enumerate(G2) if g not in SIX]
for b in (2, 6, 10, 14):
    Ms = [(matrix(b, G2, e, f) % 2).astype(int) for e in range(b) for f in range(b)]
    # bubbles for two colours: all six tally bits zero, hence for ever
    basis = np.eye(18, dtype=int)[hi]; img = np.vstack([basis @ A.T % 2 for A in Ms]); piv = {}
    for r in img:
        r = r.copy()
        while r.any():
            c = int(np.nonzero(r)[0][0])
            if c not in piv: piv[c] = r; break
            r = (r + piv[c]) % 2
    Gp = np.array(list(piv.values())); zv = np.zeros(18, int); zv[at[0,2,2]] = 1; key = lambda w: tuple((Gp @ w % 2).tolist()); order = [zv]; ix = {key(zv): 0}; E = []
    for i, w in enumerate(order):
        for A in Ms:
            t = w @ A % 2; q = key(t)
            if q not in ix: ix[q] = len(order); order.append(t)
            E.append((i, ix[q]))
    k, l = connected_components(ss.csr_matrix((np.ones(len(E)), tuple(zip(*E))), shape=(len(order),) * 2), directed=True, connection="strong"); leave = {l[x] for x, y in E if l[x] != l[y]}; sinks = [int((l == c).sum()) for c in range(k) if c not in leave]
    print("F  b = %d: dimension one level inside a bubble: %d; functions met: %d; size of the final class: %s" % (b, len(Gp), len(order), sinks)); assert (len(Gp), sinks) == ((7, [1]) if b == 2 else (8, [9]))
    ii = [at[g] for g in ((0,2,1), (0,1,2), (0,2,2), (0,2,0), (0,0,2))]; c2 = lambda x: x * (x - 1) // 2; c3 = lambda x: x * (x - 1) * (x - 2) // 6
    for (e, f), A in zip(itertools.product(range(b), repeat=2), Ms):                       # one level inside a bubble
        for s in Gp:
            t = A @ s % 2; p21, p12, p22, p20, p02 = (s[i] for i in ii); assert t[ii[0]] == ((1 + f) * p21 + c2(f) * p20) % 2 and t[ii[1]] == ((1 + e) * p12 + c2(e) * p02) % 2
            assert t[ii[2]] == (p22 + (f + c2(f)) * p21 + (e + c2(e)) * p12 + c3(f) * p20 + c3(e) * p02) % 2, (b, e, f)
    if b == 2:
        psi = np.zeros(18, int); psi[[at[0,2,2], at[0,1,2], at[0,2,1]]] = 1; end = order[[i for i in range(len(order)) if l[i] not in leave][0]]; assert key(end) == key(psi)

# ---------- G ----------
V = np.zeros((4, 4), int); H = V.copy(); H[2, 0] = H[2, 2] = 1; V9, H9 = simulate(2, 2, 6, V, H); s = 64; blk = lambda Z, p, q: Z[p*s:(p+1)*s, q*s:(q+1)*s]
inside = lambda p, q: blk(V9, p, q)[1:].any() or blk(H9, p, q)[:, 1:].any(); assert not inside(2, 3) and not inside(3, 3) and V[3, 3] == 0
V8, H8 = simulate(2, 8, 7, V, H); s = 128; n8 = []
for p in (2, 3):
    X = blk(V8, p, 3) != 0; Y = blk(H8, p, 3) != 0; c = 4; X[::c] = False; Y[:, ::c] = False; n8.append(int((~(X | Y).reshape(32, c, 32, c).any((1, 3))).sum()))
G3 = [(t, i, j) for t in (0, 1) for i in range(3) for j in range(3)]
def fate(p, q):
    from verify_classification import sums
    s0 = sums(V, H, 2, 2)[:, p, q].astype(int); Ms = [(matrix(2, G3, *x) % 2).astype(int) for x in bits]; S = {tuple(s0)}; todo = [s0]
    while todo:
        s_ = todo.pop()
        for A in Ms:
            t = A @ s_ % 2
            if tuple(t) not in S: S.add(tuple(t)); todo.append(t)
    zz = G3.index((0,2,2)); return {t[zz] for t in S if not any(x for n, x in enumerate(t) if n != zz)}
f1, f2 = fate(2, 3), fate(3, 3); print("G  a 4x4 doodle: two cells of one white block; cells of size 1/32 of theirs that stay blank with 8 colours for two levels:", n8, "| final parity of z:", f1, f2); assert f1 == {0} and f2 == {1}
print("ALL CHECKS PASSED")
