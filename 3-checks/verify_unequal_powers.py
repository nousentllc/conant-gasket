"""Unequal cuts (b1,b2) and p^k colours: exact shares, conserved quantities, and the fate law.  Own check of the thread 'Gemini 2'.
Python 3.10+, numpy.  Written from the rule R' = T = R+(b1-1)XP+eP, P' = P+(b2-1)YT+fT; the matrices are compared with drawings."""
import sys, itertools, collections
from fractions import Fraction as F
from math import comb
import numpy as np
def coef(b, a, s, e):
    """X^a of the child field u + i^s w (block digit i) at child digit e, as a list: weight of X^u of the parent field, u = 0..a"""
    if a == 0: return [e if s else 1]
    own = sum(comb(e-1-i, a-1)*(i if s else 1) for i in range(e))
    f = [sum(comb(b*(d+1)+e-1-i, a-1)*(i if s else 1) for i in range(b)) for d in range(a)]      # contribution of the block d+1 steps back
    out = [own]
    while f: out.append(f[0]); f = [y-x for x, y in zip(f, f[1:])]
    return out                                                                                        # f(d) = sum_u out[u] C(d, u-1)
def vp(n, p):
    k = 0
    while n % p == 0: n //= p; k += 1
    return k
class Rule:
    def __init__(s, b1, b2, p, k):
        s.b1, s.b2, s.p, s.k = b1, b2, p, k; A = b1 % p == 0; assert (A and b2 % p == 1) or (b1 % p == 1 and b2 % p == 0)
        if A: x, r = vp(b1, p), vp(b2-1, p); s.v = lambda F_, a, c: x*comb(a+(F_ == 'R'), 2) + r*c
        else: r, x = vp(b1-1, p), vp(b2, p); s.v = lambda F_, a, c: r*a + x*comb(c, 2)
        O = k+3; box = [(F_, a, c) for F_ in 'PR' for a in range(O) for c in range(O)]
        s.G = [g for g in box if s.v(*g) < k]; s.ix = {g: i for i, g in enumerate(s.G)}; s.w = [s.v(*g) for g in s.G]
        s.mod = np.array([p**(k-w) for w in s.w]); s.M = {(e, f): s.build(e, f) for e in range(b1) for f in range(b2)}
    def rowX(s, a, e):
        """X^a T and X^a (copied P), as combinations of X^u P, X^u R"""
        c0, c1 = coef(s.b1, a, 0, e), coef(s.b1, a, 1, e); T = collections.Counter(); 
        for u, z in enumerate(c0): T['R', u] += z; T['P', u+1] += (s.b1-1)*z
        for u, z in enumerate(c1): T['P', u] += z
        return T, {('P', u): z for u, z in enumerate(c0)}
    def build(s, e, f):
        N = len(s.G); M = np.zeros((N, N), dtype=object)
        for i, (F_, a, c) in enumerate(s.G):
            T, B = s.rowX(a, e); c0, c1 = coef(s.b2, c, 0, f), coef(s.b2, c, 1, f); out = collections.Counter()
            for u, z in enumerate(c0):
                for (h, x), t in (T if F_ == 'R' else B).items(): out[h, x, u] += z*t
                if F_ == 'P':
                    for (h, x), t in T.items(): out[h, x, u+1] += (s.b2-1)*z*t
            if F_ == 'P':
                for u, z in enumerate(c1):
                    for (h, x), t in T.items(): out[h, x, u] += z*t
            q = int(s.mod[i])
            for g, z in out.items():
                need = s.v(*g) - s.w[i]
                assert z % s.p**max(0, min(need, s.k-s.w[i])) == 0, 'valuation law fails'           # so sums of value >= k never matter
                if g in s.ix: M[i, s.ix[g]] = z % q
        return M.astype(np.int64)
    def step(s, S, d): return S @ s.M[d].T % s.mod
    def blank(s, P=1, R=1):
        v = np.zeros(len(s.G), np.int64); v[s.ix['P', 0, 0]] = P; v[s.ix['R', 0, 0]] = R; return v % s.mod
    def explore(s, starts, cap=3_000_000):
        key = lambda S: np.ascontiguousarray(S).view([('', S.dtype)]*S.shape[1]).ravel()
        S = np.unique(np.array(starts), axis=0); allS = S; fr = S
        while len(fr):
            n = np.unique(np.concatenate([s.step(fr, d) for d in s.M]), axis=0); n = n[~np.isin(key(n), key(allS))]; allS = np.concatenate([allS, n]); fr = n
            assert len(allS) < cap, 'too many states'
        o = np.argsort(key(allS)); allS = allS[o]; ks = key(allS); ch = np.stack([np.searchsorted(ks, key(s.step(allS, d))) for d in s.M], 1); return allS, ch
    def analyse(s, starts):
        S, ch = s.explore(starts); white = (S[:, s.ix['P', 0, 0]] == 0) & (S[:, s.ix['R', 0, 0]] == 0)
        # a cell is a bubble if nothing is drawn in it for ever.  new lines: T_e for all e, P (new verticals)
        bub = white.copy()
        while True:
            n = bub & bub[ch].all(1)
            if n.sum() == bub.sum(): break
            bub = n
        can = bub.copy()
        while True:
            n = can | can[ch].any(1)
            if n.sum() == can.sum(): break
            can = n
        return S, ch, bub, can
    def solve(s, starts):
        S, ch, bub, can = s.analyse(starts); lab = np.unique(np.where(bub, 1, np.where(can, 2, 0)), return_inverse=True)[1].ravel(); key = lambda S: np.ascontiguousarray(S).view([('', S.dtype)]*S.shape[1]).ravel(); ks = key(S)
        while True:                                                                                    # merge states that behave alike
            _, n = np.unique(np.concatenate([lab[:, None], np.sort(lab[ch], 1)], 1), axis=0, return_inverse=True); n = n.ravel()
            if n.max() == lab.max(): break
            lab = n
        _, first = np.unique(lab, return_index=True); kid = lab[ch[first]]; b = bub[first]; t = can[first] & ~b; T = np.flatnonzero(t); pos = {x: i for i, x in enumerate(T)}
        d = ch.shape[1]; res = []
        for q in (2147483629, 2147483587, 2147483579, 2147483563):
            A = np.zeros((len(T), len(T)+1), np.int64)
            for i, x in enumerate(T):
                A[i, i] += d
                for c in kid[x]:
                    if b[c]: A[i, -1] += 1
                    elif t[c]: A[i, pos[c]] -= 1
            A %= q
            for c in range(len(T)):
                j = c + int(np.flatnonzero(A[c:, c])[0]); A[[c, j]] = A[[j, c]]; A[c] = A[c]*pow(int(A[c, c]), -1, q) % q
                w = np.flatnonzero(A[:, c]); w = w[w != c]; A[w] = (A[w] - A[w, c][:, None]*A[c]) % q
            res.append((q, A[:, -1]))
        out = []
        for v in starts:
            l = lab[np.searchsorted(ks, key(np.array([v])))[0]]
            if b[l]: out.append(F(1)); continue
            if not t[l]: out.append(F(0)); continue
            N, x = 1, 0
            for q, h in res: a = int(h[pos[l]]); x += N*((a-x)*pow(N, -1, q) % q); N *= q
            r0, r1, s0, s1 = N, x, 0, 1
            while r1*r1*2 > N: k_ = r0//r1; r0, r1, s0, s1 = r1, r0-k_*r1, s1, s0-k_*s1
            out.append(F(r1, s1))
        return out, len(S), len(T), int(bub.sum())
def draw_test(b1, b2, m, levels, U):
    from numpy import cumsum
    g = np.random.default_rng(1); V, H = g.integers(0, m, (3, 4)), g.integers(0, m, (3, 4))
    def state(V, H):
        P, R = cumsum(H, 1), cumsum(V, 0); X = lambda A: np.vstack([0*A[:1], cumsum(A, 0)[:-1]]); Y = lambda A: np.hstack([0*A[:, :1], cumsum(A, 1)[:, :-1]]); out = []
        for F_, a, c in U.G:
            A = (P if F_ == 'P' else R)
            for _ in range(a): A = X(A) % m
            for _ in range(c): A = Y(A) % m
            out.append(A)
        return np.stack(out, -1) % U.mod
    for _ in range(levels):
        S = state(V, H); down = cumsum(H, 1) % m; V2 = np.repeat(down, b1, 0); V2[::b1] = V; H2 = np.repeat(H, b1, 0); ac = cumsum(V2, 0) % m; H3 = np.repeat(ac, b2, 1); H3[:, ::b2] = H2; V, H = np.repeat(V2, b2, 1), H3
        C = state(V, H)
        for (e, f) in U.M: assert (C[e::b1, f::b2] == U.step(S, (e, f))).all(), 'matrix against drawing'
def left_fixed(U):
    """common left 1-eigenvectors on states that vanish modulo p^(k-1), in coordinates t_g = s_g / p^(k-1-v(g)) mod p"""
    p = U.p; N = len(U.G); rows = []
    for M in U.M.values():
        D = np.zeros((N, N), np.int64)
        for i in range(N):
            for j in np.flatnonzero(M[i]):
                z, h = int(M[i, j]), U.w[i]-U.w[j]
                D[i, j] = z*p**h % p if h >= 0 else (z//p**-h) % p
        rows.append((D - np.eye(N, dtype=np.int64)).T % p)
    A = np.concatenate(rows) % p; r = 0; piv = []
    for c in range(N):
        q = np.flatnonzero(A[r:, c])
        if not len(q): continue
        A[[r, r+q[0]]] = A[[r+q[0], r]]; A[r] = A[r]*pow(int(A[r, c]), -1, p) % p; w = np.flatnonzero(A[:, c]); w = w[w != r]; A[w] = (A[w]-A[w, c][:, None]*A[r]) % p; piv.append(c); r += 1
    B = []
    for f in range(N):
        if f in piv: continue
        v = np.zeros(N, int); v[f] = 1
        for i, c in enumerate(piv): v[c] = -A[i, f] % p
        B.append({U.G[i]: int(v[i]) for i in np.flatnonzero(v)})
    return B
if __name__ == '__main__':
    claims = {(2,3,2,2): F(133393,1158626), (3,2,2,2): F(150893,1158626), (2,7,2,2): F(714237,5996719), (7,2,2,2): F(5287319,41977033), (6,3,2,2): F(17879219,159298222), (3,6,2,2): F(20845783,159298222),
              (3,4,3,2): F(256111,1514376), (9,4,3,2): F(256111,1514376), (4,9,3,2): F(926773,6057504), (4,5,2,3): F(3,10)}
    for (b1, b2, p, k), want in claims.items():
        U = Rule(b1, b2, p, k); draw_test(b1, b2, p**k, 3 if b1*b2 < 20 else 2, U); (x,), n, T, nb = U.solve([U.blank()])
        print(f'cuts ({b1},{b2}), {p**k} colours: share {x} = {float(x):.12f}   {"as claimed" if x == want else "CLAIM WAS "+str(want)}   ({n} states, {T} after merging)', flush=True)
    print('conserved quantities (dimension of common left fixed vectors), k = 2, 3, ...')
    for b1, b2, p, top in [(2,3,2,9), (3,2,2,9), (6,7,2,6), (3,4,3,6), (9,4,3,6), (4,3,3,6), (2,5,2,8), (4,5,2,8), (5,2,2,8), (5,11,5,4)]:
        L = [left_fixed(Rule(b1, b2, p, k)) for k in range(2, top+1)]; print((b1, b2), 'p =', p, [len(x) for x in L], ' last:', L[-1], flush=True)
    print('full-area thresholds (folder 21-unequal): area 1 for k <= r = v_p(uni-1), below 1 from k = r+1 on; never below 1 if p = 2, r = 1 and 4 divides the other cut')
    for b1, b2, p, top in [(2,5,2,3), (4,5,2,3), (5,4,2,3), (2,9,2,4), (4,3,2,3), (3,4,2,3), (8,3,2,2), (4,7,2,2), (6,3,2,2), (3,4,3,2), (3,10,3,2), (10,3,3,2), (6,7,3,2)]:
        r = vp((b2 if b1 % p == 0 else b1)-1, p); out = []
        for k in range(1, top+1):
            U = Rule(b1, b2, p, k); S, ch, bub, can = U.analyse([U.blank()]); full = bool(can.all()); s = vp(b1 if b1 % p == 0 else b2, p); assert full == (k <= r or (p == 2 and r == 1 and s >= 2)); out.append('1' if full else '<1')
        print('  ', (b1, b2), 'p =', p, 'colours', [p**k for k in range(1, top+1)], out, flush=True)
    print('why the two-step fate law fails for (2,3): a cell with the single colour 2 above it is white in two colours; with 4 and 8 colours its share is')
    for b1, b2 in [(2,3), (3,2)]:
        for k in (2, 3):
            U = Rule(b1, b2, 2, k)
            if k == 2: print((b1, b2), '4 colours:', U.solve([U.blank(2, 0)])[0][0])
            else:
                V = Rule(b1, b2, 2, 2); print((b1, b2), '8 colours = the page with one line above it in 4 colours:', V.solve([V.blank(1, 0)])[0][0])
    for b1, b2 in [(2,3), (3,2)]:                                       # one step: all states that are white in two colours
        U = Rule(b1, b2, 2, 2); S = np.array([x for x in itertools.product(*[range(int(m)) for m in U.mod])]); V = Rule(b1, b2, 2, 1); two = [g for g in V.G]
        S = S[(S[:, [U.ix[g] for g in two]] % 2 == 0).all(1)]; T, ch, bub, can = U.analyse(S); never = ~can
        half = np.array([True]*len(T)); bad = never.copy()               # can a cell reach both fates?
        while True:
            n = bad | bad[ch].any(1)
            if n.sum() == bad.sum(): break
            bad = n
        print((b1, b2), 'states white in two colours:', len(S), ' both fates possible:', int((bad & can).sum()), ' sure to turn white in four:', int((~bad).sum()))
    g = np.random.default_rng(4)
    for b1, b2, p, k, n in [(2,3,2,3,400000), (3,2,2,3,400000), (4,5,2,4,200000), (9,4,3,3,200000), (3,4,3,3,200000)]:
        U = Rule(b1, b2, p, k); S = np.repeat(U.blank()[None], n, 0); D = list(U.M); white = 0; o = U.ix; alive = n
        for t in range(400):
            i = g.integers(len(D), size=len(S)); N = np.empty_like(S)
            for j, d in enumerate(D): w = i == j; N[w] = U.step(S[w], d)
            z = (N == 0).all(1); white += int(z.sum()); S = N[~z]
            if t % 20 == 19 and k > 1:                                    # drop cells that carry a conserved quantity on the last layer
                pass
        s = white/n; print(f'cuts ({b1},{b2}), {p**k} colours: at least {s:.6f} +- {(s*(1-s)/n)**.5:.6f} of the page is white after 400 levels')
