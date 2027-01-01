"""The finite steps in the proof of Theorem 6.7 (unequal cuts, prime powers).  Python 3.10+, numpy.
The sums X^i Y^j P, X^i Y^j R of a child are written in those of the parent by the coefficients of Lemma 2.2; these are first compared
with drawn rays.  Then every address used in the proof is followed, for several cuts of each kind."""
import itertools, random
from math import comb
import numpy as np

def coef(b, j, s, f):
    """c_i(j,s,f), i = 0..j, of Lemma 2.2"""
    if j == 0: return [f if s else 1]
    own = sum(comb(f-1-x, j-1)*(x if s else 1) for x in range(f))
    g = [sum(comb(b*d+f-x-1, j-1)*(x if s else 1) for x in range(b)) for d in range(1, j+1)]
    out = [own]
    while g: out.append(g[0]); g = [y-x for x, y in zip(g, g[1:])]
    return out

class Cuts:
    """states: arrays S[F][i][j], F = 0 for P and 1 for R, i <= I, j <= J; larger orders are dropped (the proof says when that is exact)"""
    def __init__(s, b1, b2, I, J): s.b1, s.b2, s.I, s.J = b1, b2, I, J; s.mem = {}
    def mat(s, e, f):
        if (e, f) in s.mem: return s.mem[e, f]
        I, J, n = s.I, s.J, (s.I+1)*(s.J+1); ix = lambda F, i, j: F*n + i*(J+1) + j; M = np.zeros((2*n, 2*n), object)
        for i in range(I+1):
            a0, a1 = coef(s.b1, i, 0, e), coef(s.b1, i, 1, e)
            T, B = {}, {}                                                          # X^i T_e and X^i(copied P) in terms of (F, order in X)
            def add(D, k, v): D[k] = D.get(k, 0) + v
            for u, c in enumerate(a0): add(T, (1, u), c); add(T, (0, u+1), (s.b1-1)*c); add(B, (0, u), c)
            for u, c in enumerate(a1): add(T, (0, u), c)
            for j in range(J+1):
                c0, c1 = coef(s.b2, j, 0, f), coef(s.b2, j, 1, f)
                for (F, u), t in T.items():
                    if u > I: continue
                    for w, c in enumerate(c0):
                        M[ix(1, i, j), ix(F, u, w)] += c*t
                        if w+1 <= J: M[ix(0, i, j), ix(F, u, w+1)] += (s.b2-1)*c*t
                    for w, c in enumerate(c1): M[ix(0, i, j), ix(F, u, w)] += c*t
                for (F, u), t in B.items():
                    for w, c in enumerate(c0): M[ix(0, i, j), ix(F, u, w)] += c*t
        s.mem[e, f] = M; return M
    def word(s, ds, mod):
        M = np.eye(2*(s.I+1)*(s.J+1), dtype=object)
        for e, f in ds:
            assert e < s.b1 and f < s.b2, 'digit too large'
            M = s.mat(e, f).dot(M) % mod
        return M
    def names(s): return [(F, i, j) for F in 'PR' for i in range(s.I+1) for j in range(s.J+1)]
    def blank(s):
        v = np.zeros(2*(s.I+1)*(s.J+1), object); v[0] = 1; v[(s.I+1)*(s.J+1)] = 1; return v

def drawn(b1, b2, m, rng):
    """one level drawn ray by ray from a random doodle, then all sums of order <= 2 of parents and children"""
    V, H = rng.integers(0, m, (3, 3)), rng.integers(0, m, (3, 3))                   # V[x,y]: left side, H[x,y]: top side of cell (x,y)
    down = np.cumsum(H, 1); V2 = np.repeat(down, b1, 0); V2[::b1] = V
    H2 = np.repeat(np.cumsum(V2, 0), b2, 1); H2[:, ::b2] = np.repeat(H, b1, 0); V2 = np.repeat(V2, b2, 1)
    def sums(V, H):
        X = lambda A: np.vstack([0*A[:1], np.cumsum(A, 0)[:-1]]); Y = lambda A: np.hstack([0*A[:, :1], np.cumsum(A, 1)[:, :-1]]); out = []
        for A in (np.cumsum(H, 1), np.cumsum(V, 0)):
            for i in range(4):
                B = A
                for _ in range(i): B = X(B)
                for j in range(4): out.append(B); B = Y(B)
        return np.stack(out, -1)
    return sums(V, H), sums(V2, H2)

rng = np.random.default_rng(5)
for b1, b2 in [(2,3), (3,2), (4,3), (2,5), (3,4), (6,4), (2,6), (5,6)]:
    S, C = drawn(b1, b2, 7, rng); K = Cuts(b1, b2, 3, 3); keep = [n for n, (F, i, j) in enumerate(K.names()) if i < 3 and j < 3]
    for e in range(b1):
        for f in range(b2): assert (np.einsum('ab,xyb->xya', K.mat(e, f).astype(np.int64), S)[..., keep] == C[e::b1, f::b2][..., keep]).all()
print('one level in sums of order at most 2 = drawn rays, 8 pairs of cuts')

z2 = lambda K, M, want=(): {(n, o) for a, n in enumerate(K.names()) for b, o in enumerate(K.names()) if M[a, b]} <= set(want)
Z = [(0, 0)]
# --- both cuts divisible
for b1, b2 in [(3,3), (3,6), (6,9), (4,4), (4,8), (12,4), (5,10)]:
    l = 2 if b1 % 4 == 0 else (3 if b1 % 3 == 0 else 5)
    for k in (1, 2, 3):
        K = Cuts(b1, b2, k+1, k+1); A = ([(0,1), (2,1), (0,0)] + Z*(k+1))*k; assert not K.word(A, l**k).any()
print('(a) l odd, or 4 | b1, b2:  (0,1),(2,1),(0,0), zeros, repeated k times, kills orders <= k+1 modulo l^k')
w02 = [(0,0), (0,0), (1,1), (0,0), (0,0)]
for b1, b2 in [(4,2), (4,6), (8,2), (12,10), (8,6)]:
    assert not Cuts(b1, b2, 1, 2).word(w02, 2).any()
    for k in (1, 2, 3, 4): K = Cuts(b1, b2, k+1, k+1); assert not K.word((w02 + Z*(k+1))*k, 2**k).any()
print('(a) 4 | b1, b2 = 2 mod 4:  (0,0),(0,0),(1,1),(0,0),(0,0) kills the twelve sums i <= 1, j <= 2 modulo 2; repeated, all orders modulo 2, 4, 8, 16')
seven = list(zip(map(int, '0001001'), map(int, '0101111'))); u = seven + Z*2
twos = [(2,2), (2,6), (6,2), (10,6), (2,10), (14,2)]
for b1, b2 in twos:
    K = Cuts(b1, b2, 2, 2); zz = ('P', 2, 2); assert z2(K, K.word(u, 2), [(zz, o) for o in K.names()])
    M = K.word(u + seven, 4); low = [n for n, (F, i, j) in enumerate(K.names()) if (F, i, j) in [('P',0,0), ('R',0,0), ('P',1,0), ('P',0,1), ('R',0,1), ('P',1,1)]]
    assert not M[low].any()
    assert dict(zip(K.names(), K.word([(1,0), (0,1), (1,1), (0,0)], 2).dot(K.blank()) % 2))[zz] == 1
    assert sum(K.word([(1,0), (0,1), (1,1), (0,0)], 2).dot(K.blank()) % 2) == 1
    clear = [(0,1), (0,0), (1,0), (0,1), (0,0), (0,0)]; assert not (K.word(clear, 2).dot(K.blank()) % 2).any()
    K = Cuts(b1, b2, 4, 4); v = K.word(clear + Z*3 + u + seven, 8).dot(K.blank()) % 8; d = dict(zip(K.names(), v)); assert not any(d[g] for g in [('P',0,0), ('R',0,0), ('P',1,0), ('P',0,1), ('R',0,1), ('P',1,1)])
print('(a),(c) b1, b2 = 2 mod 4: four colours always die; from the blank page z alone survives after (1,0),(0,1),(1,1),(0,0), and a bubble for 8 colours exists')
# --- one cut divisible
def val(n, l):
    r = 0
    while n % l == 0: n //= l; r += 1
    return r
base0 = lambda l: [(1, 1), (1, l-1), (0, 0)]; base1 = [(0,0), (1,1), (0,0), (1,1), (0,0)]
mixed = [(3,4,3), (6,4,3), (3,7,3), (3,10,3), (9,4,3), (5,6,5), (10,11,5), (4,5,2), (8,5,2), (4,9,2), (12,17,2), (2,3,2), (6,3,2), (2,7,2), (10,11,2), (2,5,2), (6,9,2), (2,9,2), (4,3,2), (8,7,2), (12,3,2)]
def killbase(b, l): return base0(l) if comb(b, 2) % l == 0 else base1
for b, d, l in mixed:
    r = val(d-1, l)
    K = Cuts(b, d, 2, 0); M = K.word(killbase(b, l) + Z*2, l); assert not M.any()
    for k in range(1, r+1): K = Cuts(b, d, k+1, 0); assert not K.word((killbase(b, l) + Z*(k+2))*k, l**k).any()
print('(b) k <= r: the sums X^i P, X^i R die, for', len(mixed), 'pairs')
for b, d, l in mixed:
    if l == 2 and b % 4 == 0 and d % 4 == 3:
        for k in (1, 2, 3, 4):
            K = Cuts(b, d, k+1, k-1); M = K.word((base0(2) + Z*(k+1))*k*k, 2**k)
            for a, (F, i, j) in enumerate(K.names()): assert not any(x % 2**(k-j) for x in M[a])
print('(b) l = 2, 4 | b, d = 3 mod 4: the same address, repeated k^2 times, kills everything modulo 2^k, k <= 4')
six = [('P',0,0), ('R',0,0), ('P',1,0), ('P',0,1), ('R',0,1), ('P',1,1)]
def six_rule(s, e, f, l, c, g):
    P, R, L, U, V, W = s; C2 = lambda n: n*(n-1)//2
    T, Q, S, E = R-L+e*P, e*(R-L)+C2(e)*P+c*L, V-W+e*U, e*(V-W)+C2(e)*U+c*W
    return tuple(x % l for x in (P+f*T, T, e*P+f*Q, U+f*P+g*S+C2(f)*T, S+f*T, e*U+f*e*P+g*E+C2(f)*Q))
clear2 = {(0,0): [(0,1), (1,1), (1,1), (0,0), (0,0), (0,0)], (1,0): [(1,0), (1,1), (0,1), (0,0), (0,0), (0,0)], (1,1): [(1,1), (0,1), (1,0), (0,1), (0,1), (0,0), (0,0)]}
for b, d, l in mixed:
    r, c, g = val(d-1, l), comb(b, 2) % l, comb(d, 2) % l
    K = Cuts(b, d, 1, 1); pos = [K.names().index(n) for n in six]
    for e, f in itertools.product(range(b), range(d)):
        M = K.mat(e, f); a = [random.randrange(l) for _ in range(8)]; v = np.array(a, object); assert tuple(x % l for x in M.dot(v)[pos]) == six_rule(tuple(a[p] for p in pos), e, f, l, c, g)
    if l == 2 and (c, g) == (0, 1): continue
    s = (1, 1, 0, 0, 0, 0)
    for e, f in (base0(l) if c == 0 else [(1,0), (0,1), (0,0)]): s = six_rule(s, e, f, l, c, g)
    assert s[:3] == (0, 0, 0) and (s[3] or (s[4]-s[5]) % l if g == 0 else any(s[3:])), (b, d, s)
    # the witness: no bubble for l^(r+1) colours anywhere below (followed to depth 6 for all digits modulo l^2)
    seen, todo = {s}, [s]
    while todo:
        x = todo.pop()
        for e, f in itertools.product(range(b), range(d)):
            y = six_rule(x, e, f, l, c, g); assert y[:3] == (0, 0, 0)
            if y not in seen: seen.add(y); todo.append(y)
    dark = {x for x in seen if x[3] == 0 and (x[4]-x[5]) % l == 0}
    for _ in range(40): dark = {x for x in dark if all(six_rule(x, e, f, l, c, g) in dark for e in range(b) for f in range(d))}
    assert not dark
    # clearing from the blank page, then a bubble for l^(r+1) colours
    word = clear2[c, g] if l == 2 else [(0, l-1), (1, 1), (0, 0), (0, l-1), (1, 1), (1, l-1), (0, 0), (0, 0), (0, 0)]
    K = Cuts(b, d, 2, 1); assert not (K.word(word, l).dot(K.blank()) % l).any(), (b, d)
    k = r+1; K = Cuts(b, d, k+1, 1); v = K.word(word + Z*k + (killbase(b, l) + Z*(k+2))*r, l**k).dot(K.blank()) % l**k
    assert all(x % l**(k if j == 0 else 1) == 0 for x, (F, i, j) in zip(v, K.names())), (b, d)
print('(c) the six sums obey the displayed rule; the witness cell contains no bubble; the clearing addresses end in a bubble for l^(r+1) colours')
# Lemma 8.1 for unequal cuts: b1 b2 z, two levels inside, is modulo 2^k a combination of the colours P and T_e in the cell and a few levels below it
def reduce_rows(rows, mod):
    """echelon form over Z/2^k: pivots of least valuation, and the annihilator multiples put back"""
    basis = {}; todo = [list(r) for r in rows]
    while todo:
        r = [x % mod for x in todo.pop()]
        while True:
            c = next((i for i, x in enumerate(r) if x), None)
            if c is None: break
            v = (r[c] & -r[c]); r = [x*pow(r[c]//v, -1, mod) % mod for x in r]
            if c not in basis: basis[c] = r; todo.append([x*(mod//v) % mod for x in r]); break
            q = basis[c]; w = q[c]
            if v < w: basis[c], r = r, q; todo.append([x*(mod//v) % mod for x in basis[c]]); continue
            r = [(x - (v//w)*y) % mod for x, y in zip(r, q)]
    return basis
def member(r, basis, mod):
    r = [x % mod for x in r]
    for c in range(len(r)):
        if r[c]:
            if c not in basis or r[c] % basis[c][c]: return False
            t = r[c]//basis[c][c]; r = [(x-t*y) % mod for x, y in zip(r, basis[c])]
    return True
for b1, b2 in [(2,2), (2,6), (6,2)]:
    k = 3; mod = 2**k; K = Cuts(b1, b2, k+1, k+1); N = {g: i for i, g in enumerate(K.names())}; D = list(itertools.product(range(b1), range(b2))); n = len(N)
    unit = lambda g: np.array([int(i == N[g]) for i in range(n)], object)
    P = unit(('P',0,0)); T = [unit(('R',0,0)) + (b1-1)*unit(('P',1,0)) + e*P for e in (0, 1)]
    layer = [P, *T]; B = reduce_rows(layer, mod)
    for _ in range(4): B = reduce_rows(list(B.values()) + [np.array(r, object).dot(K.mat(*d)) % mod for r in B.values() for d in D], mod)
    z = b1*b2*unit(('P',2,2))
    assert all(member(z.dot(K.mat(*d2)).dot(K.mat(*d1)), B, mod) for d1 in D for d2 in D); assert not all(member(unit(('P',2,2)).dot(K.mat(*d2)).dot(K.mat(*d1)), B, mod) for d1 in D for d2 in D)
print('Lemma 8.1 for unequal cuts: b1 b2 z = 0 modulo 8 two levels inside a bubble, and z itself need not vanish')
