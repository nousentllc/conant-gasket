"""Dimension 4: two mixtures of types that two random paths cannot tell apart. Python 3.10+, standard library only. A few minutes.
Finds the one linear relation between the 196 vectors of pair probabilities, scales it, and checks the picture in the plane."""
import random
from fractions import Fraction as F
from gasket import machine, silent, types
P = 2**61 - 1; random.seed(5)
ph, em, ch = machine(4, [1, 2, 3, 0]); S = silent(em, ch); q = types(ph, em, ch, True); K = len(set(q))
E = [0]*K; C = [None]*K; H = [0]*K; dark = [False]*K
for i, a in enumerate(q): E[a] = em[i]; C[a] = (q[ch[i][0]], q[ch[i][1]]); H[a] = ph[i]; dark[a] = i in S
T = [i for i in range(K) if H[i] == 0]; n = len(T); print('types', n)
def words(L):
    """for every word of L colours: number of paths (of 2^(L-1)) that read it, for every type"""
    laws = {(): [1]*K}
    for l in range(L):
        new = {}
        for w, v in laws.items():
            g = [v[a] + v[b] for a, b in C] if l else [1]*K
            for o in (0, 1):
                u = [x if e == o else 0 for x, e in zip(g, E)]
                if any(u): new[(o,) + w] = u
        laws = new
    return laws
W = words(10); cols = [[v[i] for i in T] for v in W.values()]
def mix():
    r = [random.randrange(P) for _ in cols]; return [sum(a*c[i] for a, c in zip(r, cols)) % P for i in range(n)]
red = {}
for _ in range(n + 6):
    x, y = mix(), mix(); v = [a*b % P for a, b in zip(x, y)]
    for p, b in red.items():
        if v[p]: f = v[p]; v = [(s - f*t) % P for s, t in zip(v, b)]
    p = next((i for i, s in enumerate(v) if s), None)
    if p is None: continue
    inv = pow(v[p], -1, P); v = [s*inv % P for s in v]
    for k in red:
        if red[k][p]: f = red[k][p]; red[k] = [(s - f*t) % P for s, t in zip(red[k], v)]
    red[p] = v
print('rank of the pair laws', len(red)); assert len(red) == n - 1
free = next(i for i in range(n) if i not in red)
def rational(x):
    a0, a1, b0, b1 = P, x, 0, 1
    while a1*a1 > P//2: k = a0//a1; a0, a1, b0, b1 = a1, a0 - k*a1, b1, b0 - k*b1
    return F(a1, b1)
rel = {free: F(1)}; rel.update({p: rational(-red[p][free] % P) for p in red if red[p][free]})
s = next(i for i in rel if dark[T[i]]); k = F(-3)/rel[s]; rel = {i: x*k for i, x in rel.items()}
# exact check on all pairs of words of ten colours
keys = list(W); bad = sum(1 for a in range(len(cols)) for b in range(a, len(cols)) if sum(rel[i]*cols[a][i]*cols[b][i] for i in rel))
print('relation', sorted(map(str, rel.values())), 'holds for all', len(cols)*(len(cols) + 1)//2, 'pairs of words:', bad == 0); assert not bad
# coordinates in the plane of the six laws: origin the silent type, axes 2(P_122 - P_103) - (P_81 - P_103) ... found from the laws themselves
law = {i: [F(c[i], 512) for c in cols] for i in rel}; o = law[s]
want = {-3: (0, 0), 4: (0, F(1, 4)), -1: (0, 1), -12: (F(1, 2), F(1, 4))}
name = {int(x): i for i, x in rel.items() if x != 6}; six = [i for i, x in rel.items() if x == 6]
y = [a - b for a, b in zip(law[name[-1]], o)]; x = [2*(a - b - c/4) for a, b, c in zip(law[name[-12]], o, y)]
def at(u, v): return [a + u*b + v*c for a, b, c in zip(o, x, y)]
for w, (u, v) in want.items(): assert law[name[w]] == at(u, v)
assert sorted(((F(1, 2), v) for i in six for v in (F(0), F(1, 2)) if law[i] == at(F(1, 2), v))) == [(F(1, 2), F(0)), (F(1, 2), F(1, 2))]
print('the six laws lie in a plane, at (0,0) (0,1/4) (0,1) (1/2,0) (1/2,1/4) (1/2,1/2)')
nine = words(9)[(0,)*9]; z = {i: F(nine[T[i]], 256) for i in rel}
A = sum(-x*z[i]**3 for i, x in rel.items() if x < 0)/16; B = sum(x*z[i]**3 for i, x in rel.items() if x > 0)/16
print('nine zeros on three paths:', A, B); assert (A, B) == (F(51, 256), F(39, 256))
