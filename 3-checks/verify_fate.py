"""Checks for 'What the white blocks remember' (conant_fate).  Needs numpy, scipy, sympy.  Run: python3 verify_fate.py   (about a minute)

A. How long a cell waits before it is blank for ever (original gasket): nine kinds of cell, exact mean waits.
B. Fate law, thirds excluded: b = 2.  Blank page, exact search: 2-colour bubbles fix the 8-colour fate, 4-colour bubbles fix the 16-colour fate.  b = 6, 10 fail.
C. Fate law for any starting picture: the finite cases with 2 and 4 colours, and the exact certificate that extends it to every power of 2.
D. White blocks never share an edge, some meet at corners; 552 kinds of 2x2 block, 52 of 256 patterns.
E. Colours at depth k span k^2+k+2 functions when p does not divide b(b-1): exact algebra.
F. Gaps along the bottom edge.
"""
import itertools
from collections import Counter, defaultdict
from fractions import Fraction as Fr
import numpy as np, sympy as sp, scipy.sparse as ss
from scipy.sparse.csgraph import connected_components
from verify_classification import system, transfer

def ident(K): return [(t, i, j) for t in (0, 1) for i in range(K + 1) for j in range(K + 1)]
I2 = ident(2); at = {k: n for n, k in enumerate(I2)}; iz = at[0, 2, 2]
six = [at[k] for k in ((0,0,0), (1,0,0), (0,1,0), (0,0,1), (1,0,1), (0,1,1))]       # P, R, XP, YP, YR, XYP
isb = lambda s: not any(s[k] for k in six)
def search(b):
    Ms = system(b, 2, 2)[0]; Ms = [M % 2 for d, M in sorted(Ms.items()) if b == 2 or (d[0] < 4 and d[1] < 4)]
    s0 = [0] * 18; s0[0] = s0[9] = 1; order = [tuple(s0)]; ix = {order[0]: 0}; ch = []
    for s in order:
        r = []
        for M in Ms:
            t = tuple(int(a) for a in M @ np.array(s) % 2)
            if t not in ix: ix[t] = len(order); order.append(t)
            r.append(ix[t])
        ch.append(r)
    return order, ch
def fates(order, ch):
    out = [{s[iz]} if not any(v for k, v in enumerate(s) if k != iz) else set() for s in order]; go = True
    while go:
        go = False
        for i, r in enumerate(ch):
            u = out[i].union(*(out[c] for c in r))
            if u != out[i]: out[i] = u; go = True
    return out

# A
S, ch = search(2); dead = [isb(s) for s in S]; lab = [int(not d) for d in dead]
while True:
    sig = {}; new = [sig.setdefault((lab[i],) if dead[i] else (lab[i], tuple(sorted(lab[c] for c in ch[i]))), len(sig)) for i in range(len(S))]
    if len(set(new)) == len(set(lab)): break
    lab = new
live = sorted({lab[i] for i in range(len(S)) if not dead[i]}); Q = sp.zeros(len(live))
for a, l in enumerate(live):
    for c in ch[lab.index(l)]:
        if not dead[c]: Q[a, live.index(lab[c])] += 1
y = sp.symbols("y"); cp = sp.factor(Q.charpoly(y).as_expr()); tau = (sp.eye(len(live)) - Q / 4).LUsolve(sp.ones(len(live), 1)); t0 = tau[live.index(lab[0])]
print("A  kinds of cell that are still crossed:", len(live), "| mean waits:", sorted(tau), "| whole page:", t0, "=", round(float(t0), 4)); print("A  characteristic polynomial:", cp)
assert len(live) == 9 and t0 == sp.Rational(1097, 38) and sp.expand(cp - y**2 * (y**7 - 5*y**6 + 20*y**4 - 8*y**3 - 16*y**2 + 16*y - 16)) == 0

# B
for b, want in ((2, (30, 30)), (6, (152, 14)), (10, (152, 14))):
    o, c = (S, ch) if b == 2 else search(b); f = fates(o, c); B = [i for i in range(len(o)) if isb(o[i])]; dec = sum(len(f[i]) == 1 for i in B); out = sum(len(f[i]) == 1 for i in range(len(o)) if not isb(o[i]))
    print("B  b =", b, "| kinds of cell:", len(o), "| in white blocks:", len(B), "of which 8-colour fate fixed:", dec, "| outside white blocks, fixed:", out); assert (len(B), dec) == want and out == 0
    if b == 2:
        form = [at[k] for k in ((0,2,2), (0,1,2), (0,2,1))]; assert all({sum(o[i][k] for k in form) % 2} == f[i] for i in B); print("B  the fate is the parity of X^2Y^2P + XY^2P + X^2YP | fixed never blank / blank:", sum(f[i] == {1} for i in B), sum(f[i] == {0} for i in B))
# a white block can consist of several cells: do neighbouring cells of one block always have the same fate?  All pairs of neighbours that occur.
MM = {d: M % 2 for d, M in system(2, 2, 2)[0].items()}; pw = 1 << np.arange(18); num = lambda s: int(np.dot(s, pw)); S0 = np.array(S[0]); cache = {}
def kid(s, d):
    if (s, d) not in cache: cache[s, d] = num(MM[d] @ ((s >> np.arange(18)) & 1) % 2)
    return cache[s, d]
par = lambda s, ks: sum(s >> k & 1 for k in ks) % 2; white = lambda s: not any(s >> k & 1 for k in six); fk = [at[k] for k in ((0,2,2), (0,1,2), (0,2,1))]
s0 = num(S0); todo = [(0, kid(s0, (0, f)), kid(s0, (1, f)), par(s0, [at[0,0,0]])) for f in (0, 1)] + [(1, kid(s0, (e, 0)), kid(s0, (e, 1)), par(kid(s0, (e, 0)), [at[1,0,0]])) for e in (0, 1)]; seen = set(todo)
# a pair: (0, left cell, right cell, line between them) or (1, upper, lower, line between them); a new vertical is P of the parent, a new horizontal is T_e = R of the child
while todo:
    k, a, b_, l = todo.pop(); new = []
    for c in (a, b_):                                                    # pairs inside one cell
        new += [(0, kid(c, (0, f)), kid(c, (1, f)), par(c, [at[0,0,0]])) for f in (0, 1)] + [(1, kid(c, (e, 0)), kid(c, (e, 1)), par(kid(c, (e, 0)), [at[1,0,0]])) for e in (0, 1)]
    new += [(0, kid(a, (1, f)), kid(b_, (0, f)), l) for f in (0, 1)] if k == 0 else [(1, kid(a, (e, 1)), kid(b_, (e, 0)), l) for e in (0, 1)]
    for q in new:
        if q not in seen: seen.add(q); todo.append(q)
same = [par(a, fk) == par(b_, fk) for k, a, b_, l in seen if white(a) and white(b_) and not l]; print("B  neighbouring pairs of cells:", len(seen), "| inside one white block:", len(same), "with equal fate:", sum(same), "| two white cells with a line between:", sum(bool(white(a) and white(b_) and l) for k, a, b_, l in seen)); assert same and all(same)
M4 = system(2, 4, 3)[0]; I3 = ident(3); a3 = {k: n for n, k in enumerate(I3)}; need = {a3[0,0,0], a3[1,0,0], a3[0,1,0], a3[0,2,2]}
while True:
    n2 = need.union(*(np.nonzero(M[k])[0].tolist() for M in M4.values() for k in need))
    if n2 == need: break
    need = n2
need = sorted(need); S4 = [M4[d][np.ix_(need, need)] for d in sorted(M4)]; s0 = np.zeros(32, int); s0[a3[0,0,0]] = s0[a3[1,0,0]] = 1
cur = s0[need][None]; known = {cur[0].astype(np.int8).tobytes(): 0}; X = [cur[0]]
while len(cur):
    nx = np.unique(np.concatenate([cur @ M.T % 4 for M in S4]).astype(np.int8), axis=0); fresh = [r for r in nx if r.tobytes() not in known]
    for r in fresh: known[r.tobytes()] = len(X); X.append(r.astype(int))
    cur = np.array(fresh, int).reshape(-1, len(need))
X = np.array(X); C = np.stack([[known[r.tobytes()] for r in (X @ M.T % 4).astype(np.int8)] for M in S4], 1); g = lambda k: X[:, need.index(a3[k])]
def bub(m):
    ok = (g((0,0,0)) % m == 0) & ((g((1,0,0)) + g((0,1,0))) % m == 0)
    while True:
        k = ok & ok[C].all(1)
        if (k == ok).all(): return ok
        ok = k
z = g((0,2,2)); cls = np.where(z % 2 == 1, 1, z); stay = np.ones(len(X), bool)
while True:
    k = stay & (cls[C] == cls[:, None]).all(1) & stay[C].all(1)
    if (k == stay).all(): break
    stay = k
poss = np.zeros((len(X), 3), bool); poss[stay, cls[stay]] = True
while True:
    q = poss | poss[C].any(1)
    if (q == poss).all(): break
    poss = q
b4, b2 = bub(4), bub(2); print("B  kinds of cell with sums mod 4:", len(X), "| in 4-colour white blocks:", b4.sum(), "of which 16-colour fate fixed:", (poss[b4].sum(1) == 1).sum(), "| (blank with 16, never blank with 8, blank with 8 only):", poss[b4].sum(0).tolist())
assert b4.sum() == 156 and (poss[b4].sum(1) == 1).all() and (poss[~b2].sum(1) == 3).all()

# C: Z/2^k linear algebra
def val(a, k): a %= 2**k; return k if a == 0 else (a & -a).bit_length() - 1
def reduce_rows(A, k):
    A = np.array(A) % 2**k; out = []
    for c in range(A.shape[1]):
        nz = np.nonzero(A[:, c])[0] if len(A) else []
        if not len(nz): continue
        i = min(nz, key=lambda i: val(int(A[i, c]), k)); w = val(int(A[i, c]), k); p = A[i] * pow(int(A[i, c]) >> w, -1, 2**k) % 2**k; A = np.delete(A, i, 0)
        A = (A - np.outer(A[:, c] >> w, p)) % 2**k; out.append(p); e = p * 2**(k - w) % 2**k
        A = np.vstack([A, e]) if e.any() else A; A = A[A.any(1)]
    return np.array(out)
def kernel(A, k):
    A = np.array(A, dtype=np.int64) % 2**k; m, n = A.shape; V = np.eye(n, dtype=np.int64); vals = []; r = 0
    while r < min(m, n) and A[r:, r:].any():
        sub = A[r:, r:]; v = np.array([[val(int(a), k) for a in row] for row in sub]); i, j = np.unravel_index(v.argmin(), v.shape); w = int(v[i, j])
        A[[r, r+i]] = A[[r+i, r]]; A[:, [r, r+j]] = A[:, [r+j, r]]; V[:, [r, r+j]] = V[:, [r+j, r]]; A[r] = A[r] * pow(int(A[r, r]) >> w, -1, 2**k) % 2**k
        for i in range(m):
            if i != r and A[i, r]: A[i] = (A[i] - (int(A[i, r]) >> w) * A[r]) % 2**k
        for j in range(r + 1, n):
            if A[r, j]: q = int(A[r, j]) >> w; A[:, j] = (A[:, j] - q * A[:, r]) % 2**k; V[:, j] = (V[:, j] - q * V[:, r]) % 2**k
        vals.append(w); r += 1
    K = np.array([V[:, j] * (2**(k - vals[j]) if j < len(vals) else 1) % 2**k for j in range(n)]); return K[K.any(1)]
def depth_needed(b, k, limit):
    """smallest number of levels inside a 2^k-colour white block (any starting picture) at which the final power of 2 in z is the same for almost every point"""
    K = max(k + 1, 2); Ms, leak = system(b, 2**k, K); assert leak == 0; L = list(Ms.values()); a = {x: i for i, x in enumerate(ident(K))}; n = len(a)
    P = np.zeros(n, int); P[a[0,0,0]] = 1; T = np.zeros(n, int); T[a[1,0,0]] = 1; T[a[0,1,0]] = b - 1; O = reduce_rows([P, T], k)
    while True:
        O2 = reduce_rows(np.vstack([O] + [O @ M % 2**k for M in L]), k)
        if O2.shape == O.shape and (O2 == O).all(): break
        O = O2
    gens = kernel(O, k); assert not (O @ gens.T % 2**k).any(); zv = np.zeros(n, int); zv[a[0,2,2]] = 1
    for d in range(limit + 1):
        G = gens.T; key = lambda u: tuple((u @ G % 2**k).tolist()); order = [zv]; ix = {key(zv): 0}; edges = []
        for i, u in enumerate(order):
            for M in L:
                w = u @ M % 2**k; q = key(w)
                if q not in ix: ix[q] = len(order); order.append(w)
                edges.append((i, ix[q]))
        e = np.array(edges); nc, lb = connected_components(ss.csr_matrix((np.ones(len(e)), (e[:, 0], e[:, 1])), shape=(len(order),) * 2), directed=True, connection="strong"); leave = set(lb[e[:, 0]][lb[e[:, 0]] != lb[e[:, 1]]]); sink = [c for c in range(nc) if c not in leave]
        rec = {q for q, i in ix.items() if lb[i] == sink[0]}; c = np.array(next(iter(rec)))
        if len(sink) == 1 and rec <= {tuple((c * u % 2**k).tolist()) for u in range(1, 2**k, 2)}: return d
        gens = reduce_rows(np.concatenate([gens @ M.T % 2**k for M in L]), k)
    return None
D = {k: depth_needed(2, k, 6) for k in range(1, 13)}; print("C  b = 2, any starting picture: levels inside a white block with 2^k colours after which the fate with 2^(k+2) is fixed:", D); assert None not in D.values() and all(D[j] == min(k for k in range(1, 9) if (k + 1) * (k + 2) // 2 >= j) for j in D)
print("C  b = 6, k = 1, 2:", [depth_needed(6, k, 3) for k in (1, 2)], "(None: not fixed)")
TERMS = lambda B: {0: [(1,0,0,0,0,0), (B,0,0,1,0,1), (B*B,0,0,0,1,1), (B,1,0,0,0,1), (1,0,1,1,0,0), (B,0,1,0,1,0), (1,1,1,0,0,0)], 1: [(1,0,0,1,0,0), (B,0,0,0,1,0), (1,1,0,0,0,0)]}
memo = {}
def tr(b, i, s, e):
    if (b, i, s, e) not in memo: memo[b, i, s, e] = transfer(b, i, s, e)
    return memo[b, i, s, e]
def pull(F, b, e, f, p=None):
    """integer combination F of sums at child (e,f), written in the sums at the parent, exactly (mod p if given)"""
    out = defaultdict(int)
    for (t, i, j), c in F.items():
        for co, sx, sy, t2, dx, dy in TERMS(b - 1)[t]:
            for i2, x in enumerate(tr(b, i, sx, e)):
                for j2, w in enumerate(tr(b, j, sy, f)):
                    if x and w: out[t2, i2 + dx, j2 + dy] += c * co * x * w
    return {k: v % p if p else v for k, v in out.items() if (v % p if p else v)}
def v2(x):
    r = 0; n, d = x.numerator, x.denominator
    while n % 2 == 0: n //= 2; r += 1
    while d % 2 == 0: d //= 2; r -= 1
    return r
class Local:
    """module over the fractions with odd denominator, echelon form"""
    def __init__(s): s.p = {}
    def red(s, F, add):
        F = {k: Fr(v) for k, v in F.items()}; grew = False
        while F:
            c = min(F)
            if c not in s.p:
                if add: s.p[c] = F
                return True
            if v2(F[c]) < v2(s.p[c][c]):
                if not add: return True
                F, s.p[c] = s.p[c], F; grew = True
            q = F[c] / s.p[c][c]
            for k, v in s.p[c].items():
                w = F.get(k, 0) - q * v
                if w: F[k] = w
                else: F.pop(k, None)
        return grew
kids = [(e, f) for e in (0, 1) for f in (0, 1)]; O = Local(); front = [{(0,0,0): 1}, {(1,0,0): 1, (0,1,0): 1}]
for F in front: O.red(F, True)
for l in range(5): front = [G for F in front for d in kids for G in [pull(F, 2, *d)] if O.red(G, True)]
ok = True
for t, i, j in ident(2):
    Fs = [{(t, i, j): 4}]
    for _ in range(3): Fs = [pull(F, 2, *d) for F in Fs for d in kids]
    ok &= not any(O.red(F, False) for F in Fs)
print("C  certificate: 4 x (every sum of order <= 2), three levels inside, is a combination of colours drawn in the first six levels, denominators odd:", ok); assert ok

# D
def child(c, e, f):
    v, h, P, R, XP, YP, YR, XYP = c; T = (R + XP + e * P) % 2; YT = (YR + XYP + e * YP) % 2
    return ((v if e == 0 else P), (h if f == 0 else T), (P + YT + f*T) % 2, T, (e*(P + YR + XYP + f*(R + XP)) + XYP + f*XP) % 2, (f*(P + YT) + YT) % 2, f*T % 2, (e*(f*(P + YR + XYP) + YR + XYP) + f*XYP + XYP) % 2)
root = (1,1,1,1,0,0,0,0); first = tuple(tuple(child(root, e, f) for f in (0,1)) for e in (0,1)); seen = {first: 1}; todo = [first]
for B in todo:
    G = [[child(B[p//2][q//2], p%2, q%2) for q in range(4)] for p in range(4)]
    for p in range(3):
        for q in range(3):
            N = ((G[p][q], G[p][q+1]), (G[p+1][q], G[p+1][q+1]))
            if N not in seen: seen[N] = seen[B] + 1; todo.append(N)
w = lambda c: not any(c[2:]); pats = {}; edge = corner = 0
for ((a, b_), (c, d)), l in seen.items():
    k = a[:2] + b_[:2] + c[:2] + d[:2]; pats[k] = min(l, pats.get(k, 99))
    edge += (w(a) and w(c) and c[0]) or (w(b_) and w(d) and d[0]) or (w(a) and w(b_) and b_[1]) or (w(c) and w(d) and d[1])
    corner += (w(a) and w(d) and not w(b_) and not w(c)) or (w(b_) and w(c) and not w(a) and not w(d))
print("D  kinds of 2x2 block:", len(seen), "| line patterns:", len(pats), "of 256, all seen by level", max(pats.values()), "| two white blocks sharing an edge:", edge, "| meeting only at a corner:", corner); assert (len(seen), len(pats), edge) == (552, 52, 0) and corner > 0

# E
class Span:
    def __init__(s, p): s.p = p; s.piv = {}
    def add(s, F):
        F = dict(F); p = s.p
        while F:
            l = max(F, key=lambda k: (k[1] + k[2] + k[0], k))
            if l not in s.piv: i = pow(F[l], -1, p); s.piv[l] = {k: v * i % p for k, v in F.items()}; return s.piv[l]
            q = F[l]
            for k, v in s.piv[l].items():
                x = (F.get(k, 0) - q * v) % p
                if x: F[k] = x
                else: F.pop(k, None)
def ranks(b, p, km):
    sp_ = Span(p); new = [r for r in [sp_.add({(0,0,0): 1})] + [sp_.add({k: v for k, v in {(1,0,0): 1, (0,1,0): (b-1) % p, (0,0,0): e % p}.items() if v}) for e in range(b)] if r]; out = [2, 2 + len(sp_.piv)]
    for k in range(2, km + 1): new = [r for F in new for e in range(b) for f in range(b) for r in [sp_.add(pull(F, b, e, f, p))] if r]; out.append(2 + len(sp_.piv))
    return out
for b, p, km in ((2,3,12), (2,5,12), (2,1000003,12), (3,5,9), (3,7,8), (4,5,7), (5,3,7)):
    r = ranks(b, p, km); print("E  b =", b, "p =", p, r); assert r == [k*k + k + 2 for k in range(km + 1)]
for b, p, km, last in ((2,2,8,8), (6,2,6,8), (3,3,8,6), (3,2,8,4), (4,3,8,4)): r = ranks(b, p, km); print("E  b =", b, "p =", p, r); assert r[-1] == last

# F
row = [root]
for n in range(1, 17): row = [child(c, e, 1) for c in row for e in (0, 1)]
pos = [i for i, c in enumerate(row) if c[0]] + [2**16]; run = Counter(b - a for a, b in zip(pos, pos[1:])); print("F  gaps along the bottom edge at level 16:", dict(sorted(run.items())))
assert all(run[2**k + 1] == 1 + k % 2 for k in range(0, 15))
print("ALL CHECKS PASSED")
