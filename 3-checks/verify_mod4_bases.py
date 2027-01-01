"""Bases b = 2 mod 4 and eight colours: the fifteen running sums modulo 2.  Own check of the thread 'Gemini 3'.  Python 3.10+, numpy."""
import itertools, sys
import numpy as np
sys.path.insert(0, '.'); from verify_unequal_powers import coef
import collections
G = [('P', a, c) for a in range(3) for c in range(3)] + [('R', a, c) for a in range(2) for c in range(3)]; ix = {g: i for i, g in enumerate(G)}
def mats(b):
    out = {}
    for e in range(b):
        for f in range(b):
            M = np.zeros((15, 15), int)
            for i, (F_, a, c) in enumerate(G):
                T = collections.Counter(); B = {('P', u): z for u, z in enumerate(coef(b, a, 0, e))}; o = collections.Counter()
                for u, z in enumerate(coef(b, a, 0, e)): T['R', u] += z; T['P', u+1] += (b-1)*z
                for u, z in enumerate(coef(b, a, 1, e)): T['P', u] += z
                for u, z in enumerate(coef(b, c, 0, f)):
                    for (h, x), t in (T if F_ == 'R' else B).items(): o[h, x, u] += z*t
                    if F_ == 'P':
                        for (h, x), t in T.items(): o[h, x, u+1] += (b-1)*z*t
                if F_ == 'P':
                    for u, z in enumerate(coef(b, c, 1, f)):
                        for (h, x), t in T.items(): o[h, x, u] += z*t
                for g, z in o.items():
                    if g in ix: M[i, ix[g]] = z % 2
                    else: assert z % 2 == 0, 'not closed'
            out[e, f] = M
    return out
base = None; X = np.arange(1 << 15); bits = (X[:, None] >> np.arange(15)) & 1; pw = 1 << np.arange(15)
for b in (2, 6, 10, 14):
    M = mats(b); base = base or M
    same = all((M[d] == base[d]).all() for d in itertools.product((0, 1), repeat=2)); K = [bits @ m.T % 2 @ pw for m in M.values()]
    # after division by 4 the cell is white in 8 colours unless the parity z = X2Y2P (with its companions) survives: absorbing sets by iteration
    # Z = states from which every path ends in 0-forever for the read-out 'conserved parity' = set where it can never be 1
    phi = bits[:, ix['P', 2, 2]] ^ bits[:, ix['R', 1, 2]]
    h = None
    zero = np.zeros(1 << 15, bool); zero[0] = True; live = zero.copy()
    # states that can still reach 0
    while True:
        n = live | np.logical_or.reduce([live[k] for k in K])
        if n.sum() == live.sum(): break
        live = n
    dead = ~live
    p = live.astype(float); p[0] = 1
    lo, hi = np.where(zero, 1.0, 0), np.where(dead, 0, 1.0)
    for t in range(4000):
        n = sum(hi[k] for k in K)/len(K); n[0] = 1; n[dead] = 0
        if abs(n-hi).max() < 1e-13: break
        hi = n
    sure = hi > 1-1e-9; tr = (hi > 1e-9) & ~sure
    x0 = (1 << ix['P', 0, 0]) | (1 << ix['R', 0, 0])
    print(f'b={b}: same matrices for digits 0,1: {same}; states sure to clear: {int(sure.sum())}, never: {int(dead.sum())}, others {int(tr.sum())} with chance in [{hi[tr].min():.10f}, {hi[tr].max():.10f}]; (b-2)/(4(b-1)) = {(b-2)/(4*(b-1)):.10f}; blank page {hi[x0]:.10f}')
