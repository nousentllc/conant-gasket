"""Types, entropy, and what sampled paths reveal. Python 3.10+, standard library only. A few minutes (dimension 4)."""
import random, sys
from collections import Counter
from fractions import Fraction as F
from math import log2
from gasket import machine, silent, types
P = 2**61 - 1
def rank(rows):
    """rank modulo a prime; a lower bound for the rational rank, and equal to it for a random prime with high probability"""
    red = {}; 
    for v in rows:
        v = [x % P for x in v]
        for p, b in red.items():
            if v[p]: f = v[p]; v = [(x - f*y) % P for x, y in zip(v, b)]
        p = next((i for i, x in enumerate(v) if x), None)
        if p is not None: inv = pow(v[p], -1, P); red[p] = [x*inv % P for x in v]
    return len(red)
def merged(D, sign, swap):
    ph, em, ch = machine(D, [(j + sign) % D for j in range(D)]); S = silent(em, ch); q = types(ph, em, ch, swap); K = len(set(q))
    E = [0]*K; C = [None]*K; H = [0]*K; dark = [False]*K
    for i, a in enumerate(q): E[a] = em[i]; C[a] = (q[ch[i][0]], q[ch[i][1]]); H[a] = ph[i]; dark[a] = i in S
    return E, C, H, dark, q[0], sum(k == 0 for k in ph), sum(ph[i] == 0 for i in S)

print('dimension, routing: states, silent states, ordered types, free types')
for D, sign in ((2, 1), (3, 1), (3, -1), (4, 1), (4, -1)):
    o = merged(D, sign, False); f = merged(D, sign, True)
    print(D, 'forward' if sign == 1 else 'reversed', o[5], o[6], sum(h == 0 for h in o[2]), sum(h == 0 for h in f[2]))

print('\nentropy of the type of a random cell, dimension 3, two colours')
def entropy(c):
    n = sum(c); return -sum(x/n*log2(x/n) for x in (float(F(v, n)) * 1.0 for v in c if v) for n in (1,))
for sign in (1, -1):
    for swap in (False, True):
        E, C, H, dark, root, *_ = merged(3, sign, swap); v = Counter({root: 1}); hs = []; live = []
        for t in range(301):
            n = 8**t; p = [float(F(x, n)) for x in v.values()]; hs.append(-sum(x*log2(x) for x in p if x > 0)); live.append(sum(x for a, x in v.items() if not dark[a]))
            for _ in range(3):
                w = Counter()
                for a, x in v.items():
                    for y in C[a]: w[y] += x
                v = w
        k = max(range(301), key=hs.__getitem__)
        print('forward ' if sign == 1 else 'reversed', 'free   ' if swap else 'ordered', f'largest after {k} sweeps: {hs[k]:.6f} bits; after 300: {hs[300]:.6f}; live share {float(F(live[300], 8**300)):.6f}; growth {float(F(live[300], live[299])):.9f}')

print('\nranks: cuts, different laws, one path, two, three, opposite daughters; * = silent share determined')
random.seed(1)
for D, last in ((2, 5), (3, 8), (4, 10)):
    E, C, H, dark, root, *_ = merged(D, 1, True); K = len(E); T = [i for i in range(K) if H[i] == 0]; n = len(T)
    ind = [int(dark[i]) for i in T]; laws = {(): [1]*K}; prev = None
    for L in range(1, last + 1):
        new = {}
        for w, v in laws.items():
            g = [v[a] + v[b] for a, b in C] if L > 1 else [1]*K
            for o in (0, 1):
                u = [x if e == o else 0 for x, e in zip(g, E)]
                if any(u): new[(o,) + w] = u
        prev, laws = laws, new; cols = [[v[i] for i in T] for v in laws.values()]
        m = n + 6
        def mix(cs, size, cnt):
            out = []
            for _ in range(cnt):
                r = [random.randrange(P) for _ in cs]; out.append([sum(a*c[i] for a, c in zip(r, cs)) % P for i in range(size)])
            return out
        X, Y, Z = (mix(cols, n, m) for _ in range(3))
        XY = [[a*b % P for a, b in zip(x, y)] for x, y in zip(X, Y)]; XYZ = [[a*b % P for a, b in zip(x, y)] for x, y in zip(XY, Z)]
        res = []
        for M in (X, XY, XYZ):
            r = rank(M); res.append(f'{r}{"*" if rank(M + [ind]) == r else ""}')
        if L > 1:
            G = [v for v in prev.values()]; U, V = mix(G, K, m), mix(G, K, m); O = []
            for u, v in zip(U, V):
                e = (random.randrange(1, P), random.randrange(1, P))
                O.append([(u[C[i][0]]*v[C[i][1]] + u[C[i][1]]*v[C[i][0]]) * e[E[i]] % P for i in T])
            r = rank(O); res.append(f'{r}{"*" if rank(O + [ind]) == r else ""}')
        print(f'D={D} L={L}', len({tuple(c[i] for c in cols) for i in range(n)}), *res, flush=True)
    if D == 3:
        # opposite daughters, four cuts: P(A,A)+P(B,B)-P(A,B)-P(B,A) with A=0000, B=0001
        def p(i, w):
            if E[i] != w[0]: return F(0)
            return F(1) if len(w) == 1 else (p(C[i][0], w[1:]) + p(C[i][1], w[1:]))/2
        for i in T:
            a, b = C[i]; A, B = (0, 0, 0), (0, 0, 1)
            s = F(0) if E[i] else p(a, A)*p(b, A) + p(a, B)*p(b, B) - p(a, A)*p(b, B) - p(a, B)*p(b, A)
            assert s == int(dark[i])
        print('   opposite daughters: the four-event score is 1 on the silent type and 0 on the other 44')
