"""Dimensions 4 and 5: ranks for one path, two and three independent paths, opposite halves, and two designs combined.
Python 3.10+, numpy. About fifteen minutes. Ranks modulo the prime 2^21-9, so they are lower bounds for the rational ranks."""
import sys
import numpy as np
from gasket import machine, silent, types
P = 2**21 - 9; rng = np.random.default_rng(7)
def echelon(M):
    """reduced rows spanning the row space of M modulo P"""
    M = M.copy() % P; r = 0
    for c in range(M.shape[1]):
        k = np.flatnonzero(M[r:, c])
        if not len(k): continue
        k = r + k[0]; M[[r, k]] = M[[k, r]]; M[r] = M[r]*pow(int(M[r, c]), -1, P) % P
        i = np.flatnonzero(M[:, c]); i = i[i != r]
        M[i] = (M[i] - M[i, c][:, None]*M[r] % P) % P; r += 1
        if r == len(M): break
    return M[:r]
def rank(M): return len(echelon(M))
def mix(B, m):
    """m random combinations of the rows of B; exact in floating point because len(B)*P^2 < 2^53"""
    assert len(B)*P**2 < 2**53
    return (rng.integers(P, size=(m, len(B))).astype(float) @ B.astype(float) % P).astype(np.int64)
for D, last in ((4, 12), (5, 15)):
    ph, em, ch = machine(D, [(j + 1) % D for j in range(D)]); S = silent(em, ch); states = sum(p == 0 for p in ph); quiet = sum(ph[i] == 0 for i in S)
    named = types(ph, em, ch, False); print(f'D={D}: {states} states, {quiet} silent, {len({a for a, p in zip(named, ph) if p == 0})} types', end=', ')
    q = types(ph, em, ch, True); K = len(set(q)); E = np.zeros(K, int); C = np.zeros((K, 2), int); H = np.zeros(K, int); dark = np.zeros(K, bool)
    for i, a in enumerate(q): E[a] = em[i]; C[a] = q[ch[i][0]], q[ch[i][1]]; H[a] = ph[i]; dark[a] = i in S
    T = np.flatnonzero(H == 0); n = len(T); print(n, 'unordered types', flush=True); ind = dark[T].astype(np.int64)[None]
    print('  cuts, different laws | one path, two, three | opposite halves | two independent + two opposite;  * = silent share determined')
    B = echelon(np.stack([E == 0, E == 1]).astype(np.int64)); prev = None; L = 1
    while L <= last:
        if L > 1:
            prev = B; G = (B[:, C[:, 0]] + B[:, C[:, 1]]) % P; B = echelon(np.concatenate([G*(E == 0), G*(E == 1)]))
        if L >= (8 if D == 4 else 10):
            m = n + 8; X, Y, Z = (mix(B, m) for _ in range(3)); XY = X*Y % P; one, two, three = X[:, T], XY[:, T], (XY*Z % P)[:, T]
            U, V = mix(prev, m), mix(prev, m); a, b = C[T].T; e = rng.integers(1, P, size=(m, 2))
            opp = (U[:, a]*V[:, b] % P + U[:, b]*V[:, a] % P) % P*e[:, E[T]] % P
            out = []
            for M in (one, two, three, opp, np.concatenate([two, opp])):
                r = rank(M); out.append(f'{r}{"*" if rank(np.concatenate([M, ind])) == r else ""}')
            print('  ', L, len(np.unique(B[:, T], axis=1).T), '|', *out[:3], '|', out[3], '|', out[4], '| one-path space on all states', len(B), flush=True)
        if prev is not None and len(prev) == len(B): print('   the one-path space has stopped growing: these ranks hold for every longer path'); break
        L += 1
