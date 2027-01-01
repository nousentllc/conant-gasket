#!/usr/bin/env python3
"""Finite checks behind the theorem that the share of the bubbles tends to 0 (b = 2).
Exact rational and 2-adic arithmetic; needs only the standard library.

States are power series phi(x,y) in l = x-1, m = y-1. The scaled size of c*l^i*m^j is
|c|_2 * 2^-(C(i,2)+C(j,2)).  T_{e,f} is one level of the rule acting on phi = P + tau*R."""
import itertools, random, sys
from fractions import Fraction as F
from math import comb
C = lambda n, k: comb(n, k) if 0 <= k <= n else 0
DIG = list(itertools.product((0, 1), (0, 1)))
def val(q):
    q = F(q)
    if q == 0: return 10**9
    a, b = q.numerator, q.denominator
    return ((a & -a).bit_length()) - ((b & -b).bit_length())
wt = lambda g: C(g[0], 2) + C(g[1], 2)
clean = lambda P: {k: v for k, v in P.items() if v}
def add(*ts):
    o = {}
    for s, P in ts:
        for k, v in P.items(): o[k] = o.get(k, 0) + s*v
    return clean(o)
def bn(q, k):
    r = F(1)
    for i in range(k): r = r*(q-i)/(i+1)
    return r

class Series:
    "series truncated at degree N in each variable"
    def __init__(s, N):
        s.N = N; s.one = {(0, 0): F(1)}
        s.ex = {(m, 0): bn(F(-1, 2), m-1) for m in range(1, N+1)}         # sqrt x - 1/sqrt x
        s.ey = {(j, i): v for (i, j), v in s.ex.items()}
        s.xi = {(k, 0): F((-1)**k) for k in range(N+1)}                   # 1/x
        base = {k: bn(F(1, 2), k) for k in range(1, N+1)}; s.rt = [{0: F(1)}]
        for _ in range(N):
            q = {}
            for i, a in s.rt[-1].items():
                for k, b in base.items():
                    if i+k <= N: q[i+k] = q.get(i+k, 0)+a*b
            s.rt.append(q)
        t = {}
        for _ in range(2*N+3):
            E = s.mul(s.ex, s.inv(add((1, s.one), (1, s.mul(s.ey, s.root(t))))))
            n = s.mul(s.ex, s.inv(add((1, s.one), (1, s.mul(s.ey, E)))))
            if n == t: break
            t = n
        else: raise AssertionError("tau did not settle")
        s.tau = t
    def mul(s, A, B):
        o = {}; N = s.N
        for (i, j), a in A.items():
            for (k, l), b in B.items():
                if i+k <= N and j+l <= N: o[i+k, j+l] = o.get((i+k, j+l), 0)+a*b
        return clean(o)
    def inv(s, P):
        n = add((1, s.one), (-1, P)); o = t = s.one
        while True:
            t = s.mul(t, n)
            if not t: return o
            o = add((1, o), (1, t))
    def root(s, P):                      # x -> sqrt x, y -> sqrt y
        o = {}
        for (i, j), a in P.items():
            for k, b in s.rt[i].items():
                for l, c in s.rt[j].items(): o[k, l] = o.get((k, l), 0)+a*b*c
        return clean(o)
    def sq(s, P, dx, dy):                # x -> x^2 and/or y -> y^2
        o = {}
        for (i, j), a in P.items():
            for k in range((i if dx else 0)+1):
                for l in range((j if dy else 0)+1):
                    if i+k <= s.N and j+l <= s.N:
                        c = (C(i, k)*2**(i-k) if dx else 1)*(C(j, l)*2**(j-l) if dy else 1)
                        o[i+k, j+l] = o.get((i+k, j+l), 0)+a*c
        return clean(o)
    def Kx(s, P, e):                     # [x^(1+e) F(x^2) - x^(1-e) F(1)] / (x^2-1)
        o = {}
        for (i, j), a in P.items():
            if i == 0:
                if e: o[0, j] = o.get((0, j), 0)+a
                continue
            for k in range(i):
                for r in range(2+e):
                    d = i-1+k+r
                    if d <= s.N: o[d, j] = o.get((d, j), 0)+a*C(i-1, k)*2**(i-1-k)*C(1+e, r)
        return clean(o)
    def Ky(s, P, f):
        sw = lambda Q: {(j, i): v for (i, j), v in Q.items()}
        return sw(s.Kx(sw(P), f))
    def T(s, P, e, f):
        X = {(0, 0): F(1), (1, 0): F(1)} if e else s.one
        Y = {(0, 0): F(1), (0, 1): F(1)} if f else s.one
        Q = s.Kx(P, e)
        return add((1, s.Ky(Q, f)), (1, s.mul(s.mul(X, Y), s.sq(P, 1, 1))), (1, s.mul(s.tau, s.mul(Y, s.sq(Q, 0, 1)))))
cut = lambda P, n: {k: v for k, v in P.items() if max(k) <= n and v}

# the rule itself, straight from the pen, for the comparison in (1)
def coef(j, s, e):
    if j == 0: return {0: C(e, s)}
    o = {0: sum(C(f, s)*C(e-f-1, j-1) for f in range(e))}
    g = [sum(C(f, s)*C(2*d+e-f-1, j-1) for f in range(2)) for d in range(1, j+3)]; i = 1
    while g: o[i] = g[0]; g = [y-x for x, y in zip(g, g[1:])]; i += 1
    return o
def child(e, f, a, c, kind):
    o = {}
    def emit(G, sx, sy):
        for i, p in coef(a, sx, e).items():
            for k, q in coef(c, sy, f).items():
                key = (G[0]+i, G[1]+k, G[2]); o[key] = o.get(key, 0)+p*q
    Te = [((0, 0, 'R'), 0), ((1, 0, 'P'), 0), ((0, 0, 'P'), 1)]
    if kind == 'R':
        for G, sx in Te: emit(G, sx, 0)
    else:
        emit((0, 0, 'P'), 0, 0)
        for G, sx in Te: emit((G[0], G[1]+1, G[2]), sx, 0); emit(G, sx, 1)
    return o

S = Series(9); N = S.N; rng = random.Random(1)
bad = cnt = 0
for _ in range(12):
    st = {g: F(rng.randint(-9, 9)) for g in itertools.product(range(4), range(4), 'PR')}
    pi = lambda q: add((1, {g[:2]: v for g, v in q.items() if g[2] == 'P'}), (1, S.mul(S.tau, {g[:2]: v for g, v in q.items() if g[2] == 'R'})))
    for d in DIG:
        nx = {g: sum(w*st.get(h, 0) for h, w in child(*d, *g).items()) for g in itertools.product(range(N+1), range(N+1), 'PR')}
        A, B = cut(pi(clean(nx)), N-2), cut(S.T(pi(st), *d), N-2); cnt += (N-1)**2; bad += A != B
print(f"1. P + tau R follows T: {cnt} coefficients, {bad} mismatches"); assert not bad

lo = min(val(v)+wt(g) for g, v in S.tau.items())
print(f"2. tau: smallest scaled valuation {lo}; coefficient of (x-1)^1 is sqrt x - 1/sqrt x only:", all(j == 0 for (i, j) in S.tau if i == 1))
assert lo == 0 and all(i >= 1 for i, _ in S.tau)

col = {(d, g): S.T({g: F(1)}, *d) for d in DIG for g in itertools.product(range(N+1), repeat=2)}
sc = lambda h, g, v: val(v)+wt(h)-wt(g)
assert min(sc(h, g, v) for (d, g), c in col.items() for h, v in c.items()) == 0
for (d, g), c in col.items():
    r = add((1, c), (-1, S.Ky(S.Kx({g: F(1)}, d[0]), d[1])))
    assert min((sc(h, g, v) for h, v in r.items()), default=99) >= max(0, g[0]-1)+g[1]
    if max(g) < N:
        odd = sum(1 for h, v in c.items() if min(h) >= 2 and sc(h, g, v) == 0) % 2
        assert odd == (min(g) >= 2)
print("3. |T| <= 1; T minus the product of two one-dimensional steps is small away from the corner; the parity is conserved")

o, i, ep = S.one, S.xi, S.ex; X = {(0, 0): F(1), (1, 0): F(1)}
lg = {(k, 0): F((-1)**(k+1), k) for k in range(1, N+1)}; psi = S.mul(add((1, o), (-1, i)), lg)
ids = [(o, 0, {}), (o, 1, o), (i, 0, add((-1, i))), (i, 1, {}), (ep, 0, o), (ep, 1, X), (S.mul(i, ep), 1, i), (S.mul(i, ep), 0, S.mul(i, i))]
assert all(cut(S.Kx(a, e), N-1) == cut(b, N-1) for a, e, b in ids)
assert cut(add((1, S.Kx(psi, 1)), (-1, S.Kx(psi, 0)), (-2, psi)), N-1) == {}
sv = [val(psi[k, 0])+C(k, 2) for k in range(2, N+1)]; assert sv[0] == 1 and min(sv[1:]) >= 2
print("4. one-dimensional identities hold; scaled valuations of (1-1/x)log x:", sv)

def integer(S, k):
    "scaled matrices of T modulo 2^k"
    q = 1 << k; idx = list(itertools.product(range(S.N+1), repeat=2)); at = {g: n for n, g in enumerate(idx)}
    M = {}
    for d in DIG:
        A = [[] for _ in idx]
        for g in idx:
            for h, v in S.T({g: F(1)}, *d).items():
                u = v*F(2)**(wt(h)-wt(g)); u = u.numerator*pow(u.denominator, -1, q) % q
                if u: A[at[h]].append((at[g], u))
        M[d] = A
    return idx, at, M, q
app = lambda A, v, q: [sum(c*v[j] for j, c in r) % q for r in A]
v2 = lambda n: 10**9 if n == 0 else (n & -n).bit_length()-1
def det(M): return M[0][0] if len(M) == 1 else sum((-1)**j*M[0][j]*det([r[:j]+r[j+1:] for r in M[1:]]) for j in range(len(M)))
W = [(1, 0), (1, 1), (1, 0), (0, 1), (0, 0), (1, 0), (0, 0), (0, 0)]*16
tables = []
for n in (8, 9, 11):
    s = S if n == 9 else Series(n); idx, at, M, q = integer(s, 40)
    def D1(v):
        a = {d: app(M[d], v, q) for d in DIG}
        return [(a[1, 1][k]-a[1, 0][k]-a[0, 1][k]+a[0, 0][k]) % q for k in range(len(v))]
    # rank of the stable part of D1 modulo 2
    rows = [[k == j for k in range(len(idx))] for j in range(len(idx))]; cols = [[int(b) for b in r] for r in rows]
    for _ in range(12): cols = [[c % 2 for c in D1(v)] for v in cols]
    piv = []; todo = [int("".join(map(str, c)), 2) for c in cols]; rk = 0
    while todo:
        p = todo.pop()
        if p: rk += 1; h = p.bit_length()-1; todo = [t ^ p if t >> h & 1 else t for t in todo]
    # basis of the stable part modulo 2^40, normalised at the four lowest coordinates
    # NOTE (31 December 2026): only three of these four vectors solve phi = D phi. The one starting
    # at (0,0) does not (see the 2 in the last row of the matrix printed below). The paper uses the
    # other three; verify_fixed_space.py checks that version.
    low = [at[g] for g in ((0, 0), (0, 1), (1, 0), (1, 1))]; B = []
    for l in low:
        v = [int(k == l) for k in range(len(idx))]
        for _ in range(128): v = D1(v)
        B.append(v)
    for a in range(4):
        inv = pow(B[a][low[a]], -1, q); B[a] = [x*inv % q for x in B[a]]
        for b in range(4):
            if b != a: c = B[b][low[a]]; B[b] = [(x-c*y) % q for x, y in zip(B[b], B[a])]
    act = [[D1(b)[l] for b in B] for l in low]
    z = at[2, 2]; tab = []; ends = []
    for w in ((), ((0, 0),), ((0, 1),), ((1, 0),)):
        r = []
        for b in B:
            for d in list(w)+W: b = app(M[d], b, q)
            r.append(b[z] % (1 << 14)); ends.append(b)
        tab.append(r)
    tables.append(tab); dv = v2(det(tab) % (1 << 14))
    e = [int(k == z) for k in range(len(idx))]                  # every coordinate, not only the low ones:
    for d in W: e = app(M[d], e, q)                             # end state = (value at z) * (column of W^16)
    c = pow(e[z], -1, q)
    assert all((b[k]-b[z]*c*e[k]) % (1 << 14) == 0 for b in ends for k in range(len(idx)))
    size = [min(v2(e[k]) for k, g in enumerate(idx) if max(g) == j) for j in range(3, n+1)]
    print("   smallest valuation in that column at top degree 3, 4, ...:", size)
    assert size[-1] >= 10 and size[3:] == sorted(size[3:])      # 2^9 is enough: the determinant has valuation 8
    print(f"5. cut-off {n}: D1 has {rk} unit eigenvalues; on them it is", [[x if x < q//2 else x-q for x in r] for r in act], f"; determinant of the certificate has valuation {dv}")
    assert rk == 4 and dv < 14 and act == [[1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 1, 0], [2, 0, 0, 1]]
assert tables[0] == tables[1] == tables[2]
print("   the 4 x 4 certificate modulo 2^14 is the same for all three cut-offs")

idx, at, M, q = integer(S, 40)              # after the word W^16 the state is (value at z) * (fixed column) mod 2^14
small = [k for k, g in enumerate(idx) if max(g) <= 6]; cols = {}
for k in small:
    v = [int(j == k) for j in range(len(idx))]
    for d in W: v = app(M[d], v, q)
    cols[k] = v
z = at[2, 2]; ref = cols[z]; r0 = pow(ref[z], -1, q)
gap = min(v2((cols[k][j]-ref[j]*r0*cols[k][z]) % q) for k in small for j in small)
print("6. W^16 has rank one modulo 2^%d; odd entries of its column with both degrees >= 2:" % gap, [idx[j] for j in small if ref[j] % 2 and min(idx[j]) >= 2])
assert gap >= 14 and [idx[j] for j in small if ref[j] % 2 and min(idx[j]) >= 2] == [(2, 2)]

def lines(kind, n1=9):
    "smallest c such that some killing word keeps 2^-c of (s, 2^n eta): last elementary divisor of the map"
    st = Series(n1); one, xi, e = st.one, st.xi, st.ex
    xp = lambda P, d: st.mul({(0, 0): F(1), (1, 0): F(1)} if d else one, st.sq(P, 1, 0))
    iota = (lambda h, d: add((1, xp(h, d)), (1, st.mul(e, st.Kx(h, d))))) if kind == 'X' else (lambda h, d: add((F(3, 2), xp(h, d))))
    quo = lambda P: [(P.get((a, 0), 0)+(-1)**a*P.get((1, 0), 0))*F(2)**C(a, 2) for a in range(2, n1-1)]
    cols = []
    for s, h in [({(a, 0): F(1, 2**C(a, 2))}, {}) for a in range(2, n1-1)]+[({}, one), ({}, xi)]:
        c = []
        for w in ((1, 0), (1, 1, 0), (1, 1, 1, 0), (0, 1), (0, 0, 1), (0, 0, 0, 1)):
            u, g = s, h
            for k, d in enumerate(w): u, g = add((1, st.Kx(u, d)), (F(1, 2**k), iota(g, d))), st.Kx(g, d)
            assert cut(g, n1-4) == {}
            c += quo(u)
        cols.append(c)
    worst = -99; cols = [list(c) for c in cols]
    while cols:
        v, a, b = min((val(x), a, b) for a, c in enumerate(cols) for b, x in enumerate(c)); worst = max(worst, v); assert v < 10**6
        p = cols.pop(a); cols = [[x-c[b]/p[b]*y for x, y in zip(c, p)] for c in cols]
    return worst
print("7. lines: loss under the best killing word at most 2^%d (columns), 2^%d (rows)" % (lines('X'), lines('Y')))
# identities used in the algebraic lemma, on random polynomials and in closed form
def upto(A, B, n): return cut(add((1, A), (-1, B)), n) == {}
Xs, Ys = {(0, 0): F(1), (1, 0): F(1)}, {(0, 0): F(1), (0, 1): F(1)}; yi = {(j, i): v for (i, j), v in S.xi.items()}
at_x1 = lambda P: {k: v for k, v in P.items() if k[0] == 0}
at_y1 = lambda P: {k: v for k, v in P.items() if k[1] == 0}
for _ in range(6):
    ph = {g: F(rng.randint(-9, 9)) for g in itertools.product(range(4), repeat=2)}; ph = clean(ph); g = at_x1(ph)
    for f in (0, 1):
        Y = Ys if f else S.one
        assert upto(add((1, S.T(ph, 1, f)), (-1, S.mul(Xs, S.T(ph, 0, f)))), add((1, S.Ky(g, f)), (1, S.mul(S.tau, S.mul(Y, S.sq(g, 0, 1))))), N-1)
        assert upto(add((1, S.T(ph, f, 1)), (-1, S.mul(Ys, S.T(ph, f, 0)))), at_y1(S.Kx(ph, f)), N-1)
    Dp = add((1, S.T(ph, 1, 1)), (-1, S.T(ph, 1, 0)), (-1, S.T(ph, 0, 1)), (1, S.T(ph, 0, 0)))
    assert Dp.get((0, 0), 0) == ph.get((0, 0), 0)
    h = at_x1(ph)                                                   # any series in y; the two solution families
    E = S.mul(S.ex, S.inv(add((1, S.one), (1, S.mul(S.ey, S.root(S.tau))))))
    ratio = S.inv(add((1, S.one), (1, S.mul(S.ey, E))))              # tau / eps(x)
    assert upto(S.mul(ratio, S.ex), S.tau, N)
    fam0, fam1 = S.mul(h, ratio), S.mul(h, S.mul(ratio, S.xi))
    # T_{0,f} kills fam0 up to the term that carries J_0(fam0) at y=1, and T_{1,f} kills fam1 likewise
    for fam, e in ((fam0, 0), (fam1, 1)):
        q1 = at_y1(S.Kx(fam, e)); X = Xs if e else S.one
        lhs = add((1, S.mul(X, S.sq(fam, 1, 1))), (1, S.mul(S.tau, S.sq(S.Kx(fam, e), 0, 1))), (1, S.Ky(S.Kx(fam, e), 0)))
        assert upto(lhs, S.T(fam, e, 0), N-1)
        if q1 == {}: assert cut(lhs, N-2) == {}
hh = {(0, 1): F(3), (0, 2): F(-5), (0, 3): F(7)}                    # h(1) = 0, so J at y = 1 vanishes and the kill is exact
E = S.mul(S.ex, S.inv(add((1, S.one), (1, S.mul(S.ey, S.root(S.tau)))))); ratio = S.inv(add((1, S.one), (1, S.mul(S.ey, E))))
for fam, e in ((S.mul(hh, ratio), 0), (S.mul(hh, S.mul(ratio, S.xi)), 1)):
    for f in (0, 1): assert cut(S.T(fam, e, f), N-2) == {}
star = lambda P: S.mul(S.xi, {k: v for k, v in add(*[(c, pw) for c, pw in ((P.get((i, 0), 0), POW[i]) for i in range(N+1)) if c]).items()})
inv1 = add((1, S.xi), (-1, S.one)); POW = [S.one]                   # 1/x - 1 and its powers
for _ in range(N): POW.append(S.mul(POW[-1], inv1))
for _ in range(6):
    G = clean({(i, 0): F(rng.randint(-9, 9)) for i in range(5)})
    for e in (0, 1):
        assert upto(S.Kx(star(G), e), add((-1, star(S.Kx(G, 1-e)))), N-1)
        io = lambda h, d: add((1, S.mul(Xs if d else S.one, S.sq(h, 1, 0))), (1, S.mul(S.ex, S.Kx(h, d))))
        assert upto(io(star(G), e), star(io(G, 1-e)), N-1)
for e in (0, 1):                                                    # parity in one variable
    for i in range(N):
        c = S.Kx({(i, 0): F(1)}, e)
        assert sum(1 for (k, _), v in c.items() if k >= 2 and val(v)+C(k, 2)-C(i, 2) == 0) % 2 == (i >= 2)
print("8. identities behind the algebraic lemma, the two solution families, p(D phi) = p(phi) and the reflection hold")
print("all checks passed")
