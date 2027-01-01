#!/usr/bin/env python3
"""Checks made while re-reading the paper as a referee (needs numpy).
1. The one-level recurrence against actual drawings.      2. Lemma 8.3 (weights).
3. Odd orders: the lowest rises, the highest need not drop (proofs of 8.2 and 9.1).
4. Every nonzero tally reaches the growth rate 3.849...   5. Corollary 8.6 (strict loss)."""
import itertools, functools, random
from math import comb
import numpy as np
C = lambda n, k: comb(n, k) if 0 <= k <= n else 0

@functools.lru_cache(None)
def coef(b, j, s, e):
    "(X^j G)(bp+e) = sum c_i X^i F(p) when G(bp+e) = binom(e,s) F(p)"
    if j == 0:
        return {0: C(e, s)}
    out = {0: sum(C(f, s) * C(e-f-1, j-1) for f in range(e))}
    g = [sum(C(f, s) * C(b*d+e-f-1, j-1) for f in range(b)) for d in range(1, j+3)]
    i = 1
    while g:
        out[i] = g[0]; g = [y - x for x, y in zip(g, g[1:])]; i += 1
    return {k: v for k, v in out.items() if v}

@functools.lru_cache(None)
def child(b, e, f, a, c, kind, b2=None):
    b2 = b2 or b; out = {}
    def emit(F, sx, sy, w):
        for i, ci in coef(b, a, sx, e).items():
            for k, ck in coef(b2, c, sy, f).items():
                key = (F[0]+i, F[1]+k, F[2]); out[key] = out.get(key, 0) + w*ci*ck
    Te = [((0, 0, 'R'), 0, 1), ((1, 0, 'P'), 0, b-1), ((0, 0, 'P'), 1, 1)]
    if kind == 'R':
        for F, sx, w in Te:
            emit(F, sx, 0, w)
    else:
        emit((0, 0, 'P'), 0, 0, 1)
        for F, sx, w in Te:
            emit((F[0], F[1]+1, F[2]), sx, 0, (b2-1)*w)
            emit(F, sx, 1, w)
    return {k: v for k, v in out.items() if v}

def draw(v, h, b, b2, m):
    P = np.cumsum(h, axis=1) % m
    v1 = np.zeros((b*v.shape[0], b2*v.shape[1]), dtype=np.int64); h1 = np.zeros_like(v1)
    for e in range(b):
        for f in range(b2):
            v1[e::b, f::b2] = v if e == 0 else P
    R1 = np.cumsum(v1, axis=0) % m
    for e in range(b):
        for f in range(b2):
            h1[e::b, f::b2] = h if f == 0 else R1[e::b, f::b2]
    return v1, h1

def sums(v, h, a, c, kind, m):
    F = np.cumsum(h, axis=1) % m if kind == 'P' else np.cumsum(v, axis=0) % m
    for axis, n in ((0, a), (1, c)):
        for _ in range(n):
            F = (np.cumsum(F, axis=axis) - F) % m
    return F

# 1
rng = np.random.default_rng(1); m = 2**20; n = bad = 0
for b, b2 in [(2, 2), (3, 3), (4, 4), (6, 6), (2, 3), (3, 2)]:
    v = rng.integers(0, m, (4, 3)); h = rng.integers(0, m, (4, 3))
    v1, h1 = draw(v, h, b, b2, m)
    for a, c, kind in itertools.product(range(4), range(4), 'PR'):
        lhs = sums(v1, h1, a, c, kind, m)
        for e in range(b):
            for f in range(b2):
                rhs = sum(w*sums(v, h, *k, m) for k, w in child(b, e, f, a, c, kind, b2).items()) % m
                n += 1; bad += not np.array_equal(lhs[e::b, f::b2], rhs)
print(f"1. recurrence against drawings: {n} checks, {bad} mismatches"); assert bad == 0

# 2
wt = lambda a, c, k: C(a, 2) + C(c, 2) if k == 'P' else C(a+1, 2) + C(c, 2)
n = bad = 0
for b in (2, 4, 6, 8, 10, 12):
    for e, f in itertools.product(range(b), range(b)):
        for a, c, kind in itertools.product(range(8), range(8), 'PR'):
            for key, val in child(b, e, f, a, c, kind).items():
                d = wt(*key) - wt(a, c, kind); n += 1
                bad += d > 0 and val % (1 << d) != 0
print(f"2. weight lemma: {n} coefficients, {bad} violations"); assert bad == 0

# 3
N = 9; order = lambda g: max(g[0], g[1])
keys = list(itertools.product(range(N+1), range(N+1), 'PR'))
for b in (2, 6, 10):
    random.seed(b); pool = [g for g in keys if order(g) > 2]; T = rises = nodrop = 0
    for _ in range(150):
        s = set(random.sample(pool, random.randint(1, 6))); e, f = random.randrange(b), random.randrange(b)
        s1 = {g for g in keys if sum(v for k, v in child(b, e, f, *g).items() if k in s) % 2}
        if s1:
            T += 1; rises += min(map(order, s1)) > min(map(order, s)); nodrop += max(map(order, s1)) >= max(map(order, s))
    print(f"3. b={b}: lowest odd order rose in {rises} of {T}; highest did not drop in {nodrop}"); assert rises == T

# 4
def M2(e, f):
    cols = []
    for i in range(6):
        P, R, XP, YP, YR, XYP = [int(k == i) for k in range(6)]
        T = (R+XP+e*P) % 2; S = (YR+XYP+e*YP) % 2
        cols.append([(P+S+f*T) % 2, T, (XYP+f*XP+e*(P+YR+XYP+f*(R+XP))) % 2,
                     (S+f*(P+S)) % 2, (f*T) % 2, ((1+f)*XYP+e*(YR+XYP+f*(P+YR+XYP))) % 2])
    return np.array(cols).T
Ms = [M2(e, f) for e in (0, 1) for f in (0, 1)]
vec = lambda t: np.array([(t >> k) & 1 for k in range(6)])
num = lambda x: int(sum(int(t) << k for k, t in enumerate(x)))
succ = {t: [num(M @ vec(t) % 2) for M in Ms] for t in range(64)}
def closure(t):
    seen = {t}; st = [t]
    while st:
        for y in succ[st.pop()]:
            if y and y not in seen:
                seen.add(y); st.append(y)
    return frozenset(seen)
def rate(S):
    S = sorted(S); A = np.zeros((len(S), len(S)))
    for i, x in enumerate(S):
        for y in succ[x]:
            if y in S:
                A[i, S.index(y)] += 1
    return max(abs(np.linalg.eigvals(A)))
reach = {t: closure(t) for t in range(1, 64)}
classes = {frozenset(u for u in reach[t] if t in reach[u]) for t in range(1, 64)}
best = {t: round(float(max(rate(S) for S in classes if S <= reach[t])), 4) for t in range(1, 64)}
print(f"4. largest growth rate reached from the 63 nonzero tallies: {sorted(set(best.values()))}")
assert set(best.values()) == {3.8494}

# 5: b = 2, top row of the blank page, m = 2^k
for k in range(4, 9):
    mod = 1 << (k-2); N = k+1
    ks = list(itertools.product(range(N+1), range(N+1), 'PR')); ix = {g: i for i, g in enumerate(ks)}
    def mat(e, f):
        A = np.zeros((len(ks), len(ks)), dtype=np.int64)
        for i, g in enumerate(ks):
            for key, val in child(2, e, f, *g).items():
                if key in ix:
                    A[i, ix[key]] = (A[i, ix[key]] + val) % mod
        return A
    Md = {d: mat(*d) for d in itertools.product((0, 1), (0, 1))}
    W = np.eye(len(ks), dtype=np.int64)
    for d in [(1, 0), (1, 1), (1, 0), (0, 1), (0, 0), (1, 0), (0, 0), (0, 0)]:
        W = Md[d] @ W % mod
    for _ in range(12):
        W = W @ W % mod
    M = W @ Md[(0, 1)] % mod
    for p in range(mod):
        s = np.zeros(len(ks), dtype=np.int64)
        for a in range(N+1):
            s[ix[(a, 0, 'P')]] = C(p, a) % mod; s[ix[(a, 0, 'R')]] = C(p+1, a+1) % mod
        t = M @ s % mod; half = mod // 2
        if t[ix[(2, 2, 'P')]] == half and not (t % half).any():
            odd = [g for g in ks if order(g) <= 2 and (t[ix[g]] // half) % 2]
            assert odd == [(2, 2, 'P')]
            print(f"5. m=2^{k}: column {p} gives z = 2^{k-3} mod 2^{k-2} with all sums divisible by 2^{k-3}")
            break
    else:
        raise AssertionError(k)
print("all checks passed")
