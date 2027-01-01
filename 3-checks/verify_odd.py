"""Checks for 'Odd extensions of the Conant gasket'.  Needs numpy.  Run: python3 verify_odd.py"""
import numpy as np
from fractions import Fraction
from itertools import product
from math import gcd, log
rng = np.random.default_rng(20261230)

def simulate(b, m, n, V=None, H=None):
    """b-fold subdivision, m colours: a ray's colour is the running sum mod m of the colours it has met."""
    V = np.ones((1, 1), int) if V is None else V; H = np.ones((1, 1), int) if H is None else H
    for _ in range(n):
        N = len(V); V2 = np.zeros((N * b, N * b), int); H2 = np.zeros((N * b, N * b), int)
        P = np.cumsum(H, 1) % m
        for e in range(b): V2[e::b] = np.repeat(P if e else V, b, axis=1)
        R = np.cumsum(V2, 0) % m
        for f in range(b): H2[:, f::b] = R[:, f::b] if f else np.repeat(H, b, axis=0)
        V, H = V2, H2
    return V, H
def tally(V, H, m):
    P = np.cumsum(H, 1) % m; R = np.cumsum(V, 0) % m; Q = np.cumsum(P, 0) % m
    A = np.cumsum(P, 1) % m
    return np.stack([V % m, H % m, P, R, Q, np.cumsum(R, 1) % m, A, np.cumsum(A, 0) % m])

I8 = np.eye(8, dtype=np.int64); v, h, P, R, Q, W, A, B = I8
def matrices(b, m):                                     # Lemma 1, valid when m | b
    c = b * (b - 1) // 2; out = {}
    T_ = lambda e: R - (Q - P) + e * P; S_ = lambda e: W - (B - A) + e * A
    for e, f in product(range(b), repeat=2):
        g = f * (f + 1) // 2; T, S = T_(e), S_(e)
        Pn = lambda k: P - (S_(k) - T_(k)) + f * T_(k)
        An = lambda k: c * (S_(k) - T_(k)) + (f + 1) * (P - (S_(k) - T_(k))) + g * T_(k)
        sP = lambda a, p: -(a - p) + f * p
        sA = lambda a, p: (c - (f + 1)) * (a - p) + g * p
        out[e, f] = np.stack([P if e else v, T if f else h, Pn(e), T,
            c * (sP(B, Q) - sP(A, P)) + sum(Pn(k) for k in range(e + 1)), (f + 1) * T, An(e),
            c * (sA(B, Q) - sA(A, P)) + sum(An(k) for k in range(e + 1))]) % m
    return out
def refine(S, M, b, m):
    N = S.shape[1]; T = np.zeros((8, N * b, N * b), int)
    for (e, f), X in M.items(): T[:, e::b, f::b] = np.tensordot(X, S, 1) % m
    return T
def uncrossed(b, m, n):
    V, H = simulate(b, m, n); N = b ** n; out = []
    for k in range(1, n):
        s = b ** (n - k); X = V != 0; X[::s] = False; Y = H != 0; Y[:, ::s] = False
        out.append(int((~(X | Y).reshape(b ** k, s, b ** k, s).any((1, 3))).sum()))
    return out

# 1. recurrence against the pen rule, from a blank page and from random doodles
for b, m in [(2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7), (4, 2), (6, 2), (6, 3), (9, 3), (8, 4)]:
    M = matrices(b, m)
    for t in range(4):
        k = 1 if t == 0 else 3; V = np.ones((1, 1), int) if t == 0 else rng.integers(0, m, (3, 3)); H = V.copy() if t == 0 else rng.integers(0, m, (3, 3))
        S = tally(V, H, m)
        for _ in range(3 if b < 5 else 2):
            V, H = simulate(b, m, 1, V, H); S = refine(S, M, b, m); assert (S == tally(V, H, m)).all()
print("1  recurrence = pen rule for 11 pairs (b,m) with m | b, blank page and random doodles")

# 2. any doodle, m=2
M2 = matrices(2, 2); allS = list(product((0, 1), repeat=8)); nx = {(s, d): tuple(int(z) for z in M2[d] @ np.array(s) % 2) for s in allS for d in M2}
dead = lambda s: not any(s[2:]); reach = {s for s in allS if dead(s)}; k = 0
while len(reach) < 256: k += 1; reach |= {s for s in allS if any(nx[s, d] in reach for d in M2)}
def descend(s):
    seen = {s}; st = [s]
    while st:
        x = st.pop()
        for d in M2:
            if nx[x, d] not in seen: seen.add(nx[x, d]); st.append(nx[x, d])
    return seen
core = {s for s in descend((1,) * 8) if not dead(s)}
assert len(core) == 77 and all(core <= descend(s) for s in allS if not dead(s))
live = [s for s in allS if not dead(s)]; ix = {s: i for i, s in enumerate(live)}; T = np.zeros((252, 252))
for s in live:
    for d in M2:
        if nx[s, d] in ix: T[ix[s], ix[nx[s, d]]] += 1
print("2  all 256 cell states reach a bubble within", k, "levels; every live state leads into the 77; growth rate", round(max(abs(np.linalg.eigvals(T))), 9))

# 3. unavoidable squares
def product_of(M, w, m):
    X = np.eye(6, dtype=np.int64)
    for d in w: X = M[d][2:, 2:] @ X % m
    return X
sq = [(9,47),(13,40),(14,47),(26,35),(9,80),(14,80),(13,87),(26,92),(101,35),(114,40),(113,47),(118,47),(101,92),(113,80),(114,87),(118,80)]
for x, y in sq: assert not product_of(M2, [(x >> i & 1, y >> i & 1) for i in range(6, -1, -1)], 2).any()
layer = {np.eye(6, dtype=np.int64).tobytes()}
for L in range(1, 7):
    layer = {(M2[d][2:, 2:] @ np.frombuffer(x, dtype=np.int64).reshape(6, 6) % 2).tobytes() for x in layer for d in M2}
    assert np.zeros((6, 6), dtype=np.int64).tobytes() not in layer
assert not product_of(matrices(3, 3), [(0, 1), (2, 1), (0, 0)], 3).any()
print("3  16 squares of side 1/128 are blank under every doodle (none of side 1/64 is); for m=3 one of side 1/27")

# 4. the address that empties a cell under every doodle, for every m | b
def six(b, m, e, f):                                    # the 6x6 tally part of one matrix, computed directly
    c = b * (b - 1) // 2; g = f * (f + 1) // 2; K = e + 1; s1 = e * (e + 1) // 2
    T = R - (Q - P) + e * P; S = W - (B - A) + e * A; sT = K * (R - (Q - P)) + s1 * P; sS = K * (W - (B - A)) + s1 * A
    sP = lambda a, p: -(a - p) + f * p; sA = lambda a, p: (c - (f + 1)) * (a - p) + g * p
    X = np.stack([P - (S - T) + f * T, T, c * (sP(B, Q) - sP(A, P)) + K * P - (sS - sT) + f * sT, (f + 1) * T,
                  c * (S - T) + (f + 1) * (P - (S - T)) + g * T, c * (sA(B, Q) - sA(A, P)) + c * (sS - sT) + (f + 1) * (K * P - (sS - sT)) + g * sT])
    return X[:, 2:] % m if m else X[:, 2:]
def word(b, m, w):
    X = np.eye(6, dtype=np.int64)
    for e, f in w: X = six(b, m, e, f) @ X % m
    return X
for b in (2, 3, 4, 6): assert all((six(b, b, e, f) == X[2:, 2:]).all() for (e, f), X in matrices(b, b).items())
w3 = [(0, 1), (2, 1), (0, 0)]; w2 = [(9 >> i & 1, 47 >> i & 1) for i in range(6, -1, -1)]
assert not (six(0, 0, 0, 0) @ six(0, 0, 2, 1) @ six(0, 0, 0, 1)).any()            # b = c = 0 over the integers
used = {}
for b in range(2, 121):
    for m in (m for m in range(2, b + 1) if b % m == 0):
        w = w3 if b * (b - 1) // 2 % m == 0 else (w3 + w3 if b % 4 == 0 else (w2 if m == 2 else w2 + w3))
        assert max(max(d) for d in w) < b and not word(b, m, w).any(); used[len(w)] = used.get(len(w), 0) + 1
print("4  a fixed address empties every cell under every doodle: all m | b, b <= 120; address lengths used", dict(sorted(used.items())))

# 5. gcd(b-1,m) > 1: no bubbles; continued fractions
for b, m, n in [(3, 2, 6), (3, 4, 6), (3, 6, 6), (4, 3, 5), (4, 6, 5), (5, 2, 4), (5, 6, 4), (7, 4, 3)]: assert not any(uncrossed(b, m, n))
for b, m, n in [(3, 2, 4), (4, 3, 3), (5, 4, 2)]:
    V, H = simulate(b, m, n + 1)
    for p, q in product(range(b ** n), repeat=2):
        z = Fraction(1)
        for k in range(n - 1, -1, -1): z = p // b ** k % b + 1 / z; z = q // b ** k % b + 1 / z
        assert V[b * p + 1, b * q] == z.numerator % m
V, H = simulate(3, 2, 7)
print("5  no uncrossed cell for 8 pairs with gcd(b-1,m)>1; colours = continued-fraction numerators; thirds, drawn share", round(V.mean(), 4), round(H.mean(), 4))

# 6. surgery: blank any set of cells, or paste any other drawing into it, touching only cells within one of it
def graft(V, H, V1, H1, S, m):
    """A drawing is the same thing as two free arrays: its B and its W. Cut and paste those."""
    X, Y = tally(V, H, m), tally(V1, H1, m)
    pad = lambda Z, i, j: np.pad(Z, ((0, i), (0, j)))[i:, j:]                      # shift left / up
    Bn = np.where(S | pad(S, 1, 0) | pad(S, 0, 1) | pad(S, 1, 1), Y[7], X[7]); Wn = np.where(S | pad(S, 0, 1), Y[5], X[5])
    dx = lambda Z: Z - np.pad(Z, ((1, 0), (0, 0)))[:-1]; dy = lambda Z: Z - np.pad(Z, ((0, 0), (1, 0)))[:, :-1]
    Pn, Rn = dx(dy(Bn)) % m, dy(Wn) % m
    return dx(Rn) % m, dy(Pn) % m
def check_graft(V, H, V1, H1, S, m):
    Vn, Hn = graft(V, H, V1, H1, S, m); X, Y, Z = tally(V, H, m), tally(V1, H1, m), tally(Vn, Hn, m)
    near = np.zeros_like(S); q = np.pad(S, 1)
    for i, j in product((0, 1, 2), repeat=2): near |= q[i:i + S.shape[0], j:j + S.shape[1]]
    assert (Z[2:][:, S] == Y[2:][:, S]).all() and (Z[2:][:, ~near] == X[2:][:, ~near]).all()
    return Vn, Hn, near
for t in range(300):
    m = int(rng.integers(2, 6)); N = int(rng.integers(3, 14)); r = lambda: rng.integers(0, m, (N, N)); S = rng.random((N, N)) < rng.random()
    zero = np.zeros((N, N), int); check_graft(r(), r(), zero, zero, S, m); check_graft(r(), r(), r(), r(), S, m)
FONT = {"G": "01110 10001 10000 10111 10001 10001 01110".split(), "4": "00010 00110 01010 10010 11111 00010 00010".split()}
def letters(n, scale, text):
    N = 1 << n; S = np.zeros((N, N), bool); x0 = (N - (len(text) * 7 - 2) * scale) // 2; y0 = (N - 7 * scale) // 2
    for t, ch in enumerate(text):
        for j, i in product(range(7), range(5)):
            if FONT[ch][j][i] == "1": S[x0 + (7 * t + i) * scale:x0 + (7 * t + i + 1) * scale, y0 + j * scale:y0 + (j + 1) * scale] = True
    return S
if __name__ == "__main__":
    V, H = simulate(2, 2, 6); S = letters(6, 3, "G4G"); zero = np.zeros_like(V)
    Vn, Hn, near = check_graft(V, H, zero, zero, S, 2); k = 4; s = 1 << k
    a, b_ = simulate(2, 2, k, Vn, Hn), simulate(2, 2, k, V, H); up = lambda Z: np.repeat(np.repeat(Z, s, 0), s, 1)
    X = a[0].astype(bool); X[::s] = False; Y = a[1].astype(bool); Y[:, ::s] = False
    assert not (X | Y)[up(S)].any(); far = up(~near); D = a[0] != b_[0]; D[::s] = False; E = a[1] != b_[1]; E[:, ::s] = False
    assert not (D | E)[far].any()
    print("6  600 random grafts exact; G4G blank to stage 20 and nothing changes beyond one cell;", int((Vn != V).sum() + (Hn != H).sum()), "of", 2 * 64 * 64, "pieces altered")
    N = 32; V = np.zeros((N, N), int); H = V.copy(); V[0] = 1; H[:, 0] = 1; V[1] = 1; H[:, 2] = 1; a = simulate(2, 2, 4, V, H)
    X = a[0].astype(bool); X[::16] = False; Y = a[1].astype(bool); Y[:, ::16] = False; assert not (X | Y)[16:, 32:].any()
    print("6  two strokes, at 1/32 from the left and 2/32 from the top, keep the rest of the page blank")

    # 7. growth over every possible tally, one prime at a time; blank page gives the same rate
    def rate(b, p):
        n = p ** 6; pw = p ** np.arange(6); st = np.arange(n)[:, None] // pw % p
        ch = np.stack([st @ six(b, p, e, f).T % p @ pw for e in range(b) for f in range(b)], 1)
        def run(mask):
            x = mask.astype(float); x[0] = 0; liv = x.copy()
            for i in range(600): y = x[ch].sum(1) * liv; lam = y.sum() / x.sum(); x = y / y.sum()
            return lam
        seen = np.zeros(n, bool); fr = np.array([int(pw.sum())]); seen[fr] = True
        while len(fr): c = np.unique(ch[fr]); fr = c[~seen[c]]; seen[fr] = True
        return run(np.ones(n, bool)), run(seen)
    for m, p in [(2, 2), (3, 3), (4, 2), (5, 5), (6, 2), (6, 3), (7, 7)]:
        x, y = rate(m, p); assert abs(x - y) < 1e-6
        print("7  m =", m, "via prime", p, ": growth", round(x, 5), "of", m * m, " dimension", round(log(x) / log(m), 4))

    # 8. what is left
    for b, m, n in [(2, 3, 12), (2, 5, 12), (2, 7, 12), (3, 5, 7), (3, 7, 7), (2, 4, 12), (2, 8, 12)]: print("8  b,m =", (b, m), "level-k cells uncrossed at level", n, ":", uncrossed(b, m, n))
    def rank_mod(X, p):
        X = X.copy() % p; r = 0
        for c in range(X.shape[1]):
            z = np.nonzero(X[r:, c])[0]
            if len(z) == 0: continue
            X[[r, z[0] + r]] = X[[z[0] + r, r]]; X[r] = X[r] * pow(int(X[r, c]), -1, p) % p
            o = np.nonzero(X[:, c])[0]; o = o[o != r]; X[o] = (X[o] - np.outer(X[o, c], X[r])) % p; r += 1
            if r == len(X): break
        return r
    for b, p, n, w in [(2, 2, 9, 16), (3, 2, 6, 27), (2, 3, 10, 32), (2, 5, 10, 32)]:
        V, H = simulate(b, p, n); rows = []; out = []; k = 0
        while b ** (n - k) >= w:
            t = b ** k; rows += [G[i::t, j::t][:w, :w].ravel() for G in (V, H) for i in range(t) for j in range(t)]
            rows = list(np.unique(np.array(rows), axis=0)); out.append(rank_mod(np.array(rows), p)); k += 1
        print("8  rank of the decimated drawings by depth, b,m =", (b, p), ":", out)
    print("ALL CHECKS PASSED")
