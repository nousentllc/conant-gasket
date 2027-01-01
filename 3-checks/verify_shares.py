"""Checks added after the red-team round.  Needs numpy.  Run: python3 verify_shares.py [--m32]

1. A cell in row q is crossed within q+1 levels, and this bound is attained.
2. 17/40 from a 48-state walk, in exact rational arithmetic.
3. The same walk modulo 4 (m=16) and, with --m32, modulo 8 (m=32; about two minutes, 2 GB).
4. Inside a bubble modulo 2^k the sum z = X^2Y^2P is 0 modulo 2^(k-2): b = 2, 6, 10, modulo 2^6.
5. Parity structure for every b = 2 mod 4 (it depends only on b mod 8 and on the digits mod 4).
6. Shares for m=8 and b = 6, 10, 14, and a comparison with drawn pictures for b = 2, 6.
7. The dichotomy for m = 8, 16, 32 from arbitrary states, odd sums of order 3 and more included.
"""
import sys
from collections import Counter
from fractions import Fraction as Fr
from math import comb
import numpy as np
from itertools import product
from verify_classification import module, system, simulate, sums

# ---------- 1 ----------
def refine(V, H, b, m):
    W, N = V.shape; V2 = np.zeros((W * b, N * b), int); H2 = V2.copy(); P = np.cumsum(H, 1) % m
    for e in range(b): V2[e::b] = np.repeat(P if e else V, b, axis=1)
    R = np.cumsum(V2, 0) % m
    for f in range(b): H2[:, f::b] = R[:, f::b] if f else np.repeat(H, b, axis=0)
    return V2, H2
def first_crossing(P, b, m, limit, V=None):
    P = np.array(P) % m; H = np.diff(P, prepend=0)[None] % m; V = np.zeros_like(H) if V is None else np.array(V)[None]; q = len(P) - 1
    for age in range(1, limit + 1):
        V, H = refine(V, H, b, m); s = b ** age; X = V[:s, q * s:(q + 1) * s] != 0; Y = H[:s, q * s:(q + 1) * s] != 0
        if X[1:].any() or Y[:, 1:].any(): return age                      # lines strictly inside the cell
    return None
for b, m in [(2, 3), (2, 5), (3, 5)]:
    ages = [first_crossing([(-1) ** k * comb(q - 1, k) for k in range(q)] + [0], b, m, q + 2) for q in range(1, 8 if b == 2 else 6)]
    print("1  b,m =", (b, m), ": column P(k)=(-1)^k C(q-1,k), then 0; the cell in row q is first crossed at level", ages, "for q = 1, 2, ...")
    assert ages == list(range(2, len(ages) + 2))

for b, m, qs in [(2, 3, (0, 1, 2, 3)), (2, 5, (0, 1)), (3, 5, (0, 1))]:    # every one-column picture with a coloured top edge
    for q in qs:
        worst = max(first_crossing(P, b, m, q + 2, V) or 99 for P in product(range(m), repeat=q + 1) if P[0] for V in product(range(m), repeat=q + 1))
        print("1  b,m =", (b, m), "row", q, ": over all", (m - 1) * m ** (2 * q + 1), "pictures the latest first crossing is at level", worst); assert worst == q + 1

# ---------- 2 ----------
def backward(q, K, cap=8_000_000):
    """states u, u M_d, u M_d M_d', ... from the functional X^2Y^2P modulo q; the value on a blank page is u_P + u_R"""
    Ms, leak = system(2, q, K); assert leak == 0; n = K + 1; D = [Ms[k] for k in sorted(Ms)]
    w = np.random.default_rng(3).integers(1, 2 ** 61, 2 * n * n, dtype=np.uint64); key = lambda A: (A.astype(np.uint64) * w).sum(1)
    u = np.zeros((1, 2 * n * n), np.int64); u[0, 2 * n + 2] = 1; known = key(u); ks = [known]; val = [(u[:, 0] + u[:, n * n]) % q]; fr = u; kids = []; tot = 1
    while len(fr):
        Ts = [fr @ X % q for X in D]; kk = [key(T) for T in Ts]; kids.append(np.stack(kk, 1)); k, i = np.unique(np.concatenate(kk), return_index=True)
        new = ~np.isin(k, known, assume_unique=True); fr = np.concatenate(Ts)[i][new]; k = k[new]; known = np.union1d(known, k); tot += len(k)
        if len(k): ks.append(k); val.append((fr[:, 0] + fr[:, n * n]) % q)
        assert tot <= cap
    ks = np.concatenate(ks); o = np.argsort(ks); return o[np.searchsorted(ks[o], np.concatenate(kids).ravel())].reshape(-1, 4), np.concatenate(val)
ch, val = backward(2, 2)
def reach(i):
    seen = {i}; st = [i]
    while st:
        for c in ch[st.pop()]:
            if int(c) not in seen: seen.add(int(c)); st.append(int(c))
    return seen
R = [reach(i) for i in range(len(ch))]; rec = sorted(i for i in R[0] if all(i in R[j] for j in R[i])); assert all(set(rec) == R[i] for i in rec)
N = len(rec); pos = {s: a for a, s in enumerate(rec)}; M = [[Fr(0)] * (N + 1) for _ in range(N)]
for s in rec:
    M[pos[s]][pos[s]] -= 4
    for c in ch[s]: M[pos[int(c)]][pos[s]] += 1
M[-1] = [Fr(1)] * (N + 1)
for c in range(N):
    r = next(r for r in range(c, N) if M[r][c]); M[c], M[r] = M[r], M[c]; d = M[c][c]; M[c] = [x / d for x in M[c]]
    for r in range(N):
        if r != c and M[r][c]: f = M[r][c]; M[r] = [x - f * y for x, y in zip(M[r], M[c])]
pi = [row[-1] for row in M]; assert all(x > 0 for x in pi) and sum(pi) == 1
even = sum(x for s, x in zip(rec, pi) if val[s] == 0); print("2  backward walk:", len(ch), "states,", N, "recurrent; exact share with X^2Y^2P even:", even); assert even == Fr(17, 40)
print("2  the long-run weights are all multiples of 1/480:", all((x * 480).denominator == 1 for x in pi))

# ---------- 3 ----------
def longrun(ch, val, q, its):
    x = np.zeros(len(ch)); x[0] = 1; flat = ch.ravel()
    for _ in range(its): x = np.bincount(flat, weights=np.repeat(x / 4, 4), minlength=len(ch))
    return np.bincount(val, weights=x, minlength=q)
for m, q, K in [(16, 4, 3)] + ([(32, 8, 4)] if "--m32" in sys.argv else []):
    c, v = backward(q, K); a, b_ = longrun(c, v, q, 300), longrun(c, v, q, 400); assert abs(a - b_).max() < 1e-12
    print("3  m =", m, ":", len(c), "states; long-run shares of X^2Y^2P mod", q, ":", [round(float(x), 9) for x in b_], " bubble share", round(float(b_[0]), 9))

# ---------- 4 ----------
def coeffs(b, j, s, f0):
    """(Y^j G)(bq+f0) = sum_i c_i (Y^i F)(q) for G(bk+f) = C(f,s)F(k), exact integers"""
    if j == 0: return [comb(f0, s)]
    out = [sum(comb(f0 - f - 1, j - 1) * comb(f, s) for f in range(f0))]; g = [sum(comb(f, s) * comb(b * d + f0 - f - 1, j - 1) for f in range(b)) for d in range(1, j + 1)]
    while g: out.append(g[0]); g = [y - x for x, y in zip(g, g[1:])]
    return out
def pull(b, u, e, f):
    """a combination u of the sums X^iY^jP, X^iY^jR at child (e,f), written in the sums at the parent"""
    B = b - 1; r = {}
    TP = [('P', 0, 0, 0, 0, 1), ('R', 0, 1, 0, 0, B), ('P', 1, 1, 0, 0, B * B), ('P', 0, 1, 1, 0, B), ('R', 0, 0, 0, 1, 1), ('P', 1, 0, 0, 1, B), ('P', 0, 0, 1, 1, 1)]
    TR = [('R', 0, 0, 0, 0, 1), ('P', 1, 0, 0, 0, B), ('P', 0, 0, 1, 0, 1)]
    for (k, i, j), c in u.items():
        for kk, dx, dy, se, sf, w in TP if k == 'P' else TR:
            for a, ca in enumerate(coeffs(b, i, se, e)):
                for g, cg in enumerate(coeffs(b, j, sf, f)):
                    if ca * cg: r[kk, a + dx, g + dy] = r.get((kk, a + dx, g + dy), 0) + c * w * ca * cg
    return {k: v for k, v in r.items() if v}
v2 = lambda x: (x & -x).bit_length() - 1
def reduce_(t, piv, mod):
    for c, v, p in piv:
        if t[c] and v2(t[c]) >= v: q = t[c] >> v; t = [(x - q * y) % mod for x, y in zip(t, p)]
    return t
NN = 6; mod = 2 ** NN
for b, L, depth in [(2, 4, 1), (6, 4, 1), (10, 4, 1)]:
    digs = list(product(range(2), repeat=2)); G = fr_ = [{('P', 0, 0): 1}, {('R', 0, 0): 1, ('P', 1, 0): b - 1}]      # a bubble: P = T_0 = 0 at every descendant
    for _ in range(L): fr_ = [pull(b, u, e, f) for u in fr_ for e, f in digs]; G = G + fr_
    Z = [{('P', 2, 2): 4}]
    for _ in range(depth): Z = [pull(b, u, e, f) for u in Z for e, f in product(range(b), repeat=2)]
    keys = sorted({k for u in G + Z for k in u}, key=lambda k: (-k[1] - k[2], k)); rows = {tuple(u.get(k, 0) % mod for k in keys) for u in G}; piv = []
    for c in range(len(keys)):
        cand = [r for r in rows if r[c]]
        if not cand: continue
        p = min(cand, key=lambda r: v2(r[c])); v = v2(p[c]); inv = pow(p[c] >> v, -1, mod); p = [x * inv % mod for x in p]
        rows = {tuple((x - (r[c] >> v) * y) % mod for x, y in zip(r, p)) if r[c] else r for r in rows} | {tuple((x << (NN - v)) % mod for x in p)}; piv.append((c, v, p))
    ok = all(not any(reduce_([u.get(k, 0) % mod for k in keys], piv, mod)) for u in Z); print("4  b =", b, ": in every child of a bubble modulo 64, 4 X^2Y^2P = 0:", ok); assert ok

# ---------- 5 ----------
n = 3; z = 2 * n + 2; S = {}
for b in range(2, 35, 4):
    Ms, leak = system(b, 2, 2); assert leak == 0; by = {}
    for (e, f), M in Ms.items(): assert M[z, z] == 1 and not np.delete(M[:, z], z).any(); by.setdefault((e % 4, f % 4), set()).add(M.tobytes())
    assert all(len(x) == 1 for x in by.values()); S[b] = by
assert all(S[b] == S[6 if b % 8 == 6 else 10] for b in S if b > 2)
print("5  z' = z + (other sums) modulo 2 and z enters no other sum: b = 2, 6, ..., 34; same matrices for equal b mod 8")

# ---------- 6 ----------
def walk(b):
    Ms, leak = system(b, 2, 2); assert leak == 0; D = np.array([Ms[k] for k in sorted(Ms)]); u = np.zeros(18, int); u[z] = 1; order = [tuple(u)]; at = {order[0]: 0}; ch = []; i = 0
    while i < len(order):
        r = []
        for w in np.array(order[i]) @ D % 2:
            t = tuple(map(int, w))
            if t not in at: at[t] = len(order); order.append(t)
            r.append(at[t])
        ch.append(r); i += 1
    W = np.zeros((len(ch),) * 2)
    for a, r in enumerate(ch): np.add.at(W[a], r, 1 / len(r))
    x = np.zeros(len(ch)); x[0] = 1; y = x
    for _ in range(3000): y = x; x = x @ W
    assert abs(x - y).max() < 1e-13; return len(ch), float(sum(p for p, w in zip(x, order) if (w[0] + w[9]) % 2 == 0))
for b in (2, 6, 10, 14): N, s = walk(b); print("6  b =", b, ", m = 8 :", N, "states, bubble share", round(s, 6))
for b, lev in [(2, 7), (6, 3)]:                                          # follow real cells of the drawing with all their sums modulo 8
    V, H = simulate(b, 8, lev); T = sums(V, H, 8, 4).reshape(50, -1).T; Ms, leak = system(b, 8, 4); assert leak == 0; z8 = 2 * 5 + 2
    low = [t * 25 + i * 5 + j for t in (0, 1) for i in range(3) for j in range(3) if (t, i, j) != (0, 2, 2)]
    T = T[~(T[:, low] % 2).any(1)]; parity = T[:, z8] % 2; D = np.array([Ms[k] for k in sorted(Ms)]); res = []
    for want in (1,):
        A = np.unique(T[parity == want], axis=0); root = np.arange(len(A)); alive = []
        for step in range(5):                                             # tally P = 0 and R + (b-1)XP = 0: no line drawn in the cell at the next level
            bad = np.unique(root[(A[:, 0] != 0) | ((A[:, 25] + (b - 1) * A[:, 5]) % 8 != 0)]); keep = ~np.isin(root, bad); A, root = A[keep], root[keep]; alive.append(len(np.unique(root)))
            if not len(A) or step == 4: break
            new = np.concatenate([A @ M.T % 8 for M in D]); U = np.unique(np.column_stack([np.tile(root, len(D)), new]), axis=0); root, A = U[:, 0], U[:, 1:]
        res.append(alive)
    print("6  b =", b, ", m = 8, level", lev, ":", len(T), "settled cells,", int(parity.sum()), "with z odd; of their", len(np.unique(T[parity == 1], axis=0)), "states, those empty for 1, 2, ... levels:", res[0])
    assert parity.any() and res[0][-1] == 0
    g0 = np.zeros((2, 50), np.int64); g0[0, 0] = 1; g0[1, 25] = 1; g0[1, 5] = b - 1; F = module(list(g0), 2, 3, Ms)      # a basis of all conditions "tally = 0 at a descendant"
    rng = np.random.default_rng(1); A = np.unique(T, axis=0); odd = A[:, z8] % 2 == 1
    A = np.concatenate([A[odd][rng.integers(0, odd.sum(), 500)], A[~odd][rng.integers(0, (~odd).sum(), 500)]]); odd = np.arange(1000) < 500
    for step in range(1500):                                              # random descents
        d = rng.integers(0, len(D), 1000)
        for i in np.unique(d): A[d == i] = A[d == i] @ D[i].T % 8
    done = ~(A @ F.T % 8).any(1); print("6  b =", b, ": 500 random descents from each kind,", len(F), "conditions for a bubble; ended in a bubble: from z even", int(done[~odd].sum()), ", from z odd", int(done[odd].sum()))
    assert done[~odd].all() and not done[odd].any()

# ---------- 7 ----------
def column(P, m, K):
    """all sums at the last cell of the one-column picture with R = 0 (the AI referee's examples; two columns if P has two)"""
    P = np.array(P).reshape(-1, len(P[0]) if isinstance(P[0], tuple) else 1).T; n = K + 1; st = lambda F, a: np.cumsum(F, a) - F; R = -np.zeros_like(P); out = []
    for F in (P, R):
        for i in range(n):
            Y = F
            for j in range(n): out.append(Y[-1, -1] % m); Y = st(Y, 1)
            F = st(F, 0)
    return np.array(out)
for b, k in [(2, 3), (2, 4), (2, 5), (6, 3), (6, 4), (10, 4)]:
    m, K = 2 ** k, k + 1; n = K + 1; z = 2 * n + 2; Ms, leak = system(b, m, K); assert leak == 0; D = [Ms[q] for q in sorted(Ms)]     # sums of order <= k+1 are a closed system
    g0 = np.zeros((2, 2 * n * n), np.int64); g0[0, 0] = 1; g0[1, n * n] = 1; g0[1, n] = b - 1; F = module(list(g0), 2, k, Ms); rng = np.random.default_rng(5)
    A = rng.integers(0, m, (900, 2 * n * n)); ex = [column([1, 14, 1, 0], m, K), column([(1, 0), (14, 0), (1, 0), (0, 0)], m, K), column([(1, 0), (30, 0), (1, 0), (0, 0)], m, K)]
    A[600:] = np.array(ex)[rng.integers(0, 3, 300)]; steps = 1200 * k; seen = []
    for step in range(steps):
        d = rng.integers(0, len(D), 900)
        for q in np.unique(d): A[d == q] = A[d == q] @ D[q].T % m
        if step >= steps - 100: seen.append(4 * A[:, z] % m == 0)
    bubble = ~(A @ F.T % m).any(1); good = np.array(seen); assert (good == good[-1]).all() and (bubble == good[-1]).all()
    val = np.array([min(k - 2, (int(x) & -int(x)).bit_length() - 1) if x else k - 2 for x in A[:, z]])
    print("7  b =", b, ", m =", m, ": 900 random descents; bubbles", int(bubble.sum()), "= those with z = 0 mod", 2 ** (k - 2), "; final power of 2 in z (capped):", dict(sorted(Counter(val.tolist()).items())))
print("ALL CHECKS PASSED")
