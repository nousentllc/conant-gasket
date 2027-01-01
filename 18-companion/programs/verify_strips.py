"""Two boards with the same pair statistics. Dimension 3, sixteen colours, woven cut by cut. Python 3.10+, numpy."""
import numpy as np
from itertools import combinations
def weave(field, sweeps):
    G = [field.copy() for _ in range(3)]; out = []
    for _ in range(sweeps):
        for j in range(3):
            s = G[j]; out.append(s); st = np.cumsum(s, axis=j) - s
            G = [np.repeat(g, 2, axis=j) for g in G]; t = (j + 1) % 3
            G[t] = (G[t] + np.stack([st, st + s], axis=j + 1).reshape(G[t].shape)) % 16
    return out
def board(blocks, n):
    f = np.zeros(4*n, dtype=np.int64)
    for b in blocks: f[4*b:4*b + 4] = (1, 13, 3, 15)
    return f.reshape(-1, 1, 1)
A, B = (0, 1, 4, 6), (0, 1, 3, 7); X, Y = weave(board(A, 12), 3), weave(board(B, 12), 3); rng = np.random.default_rng(0); tested = 0
for x, y in zip(X, Y):
    n = x.shape[0]//12
    for S, z in ((A, x), (B, y)):
        for b in range(12): assert np.array_equal(z[b*n:(b + 1)*n], x[:n] if b in S else 0*x[:n])
    shifts = list(np.ndindex(*x.shape)) if x.size <= 1600 else [tuple(int(rng.integers(k)) for k in x.shape) for _ in range(300)]
    for d in shifts:
        h = [np.bincount((z*16 + np.roll(z, d, (0, 1, 2))).ravel(), minlength=256) for z in (x, y)]; assert np.array_equal(*h); tested += 1
print('periodic: all pair counts equal in', tested, 'shifts over', len(X), 'cuts;', sum(x.size for x in X)*2, 'cells')
tri = lambda S: sum({i, (i + 1) % 12, (i + 4) % 12} <= set(S) for i in range(12)); print('triples (0,1,4):', tri(A), tri(B)); assert (tri(A), tri(B)) == (1, 0)
A, B = (0, 1, 4, 10, 12, 17), (0, 1, 8, 11, 13, 17)
assert sorted(b - a for a, b in combinations(A, 2)) == sorted(b - a for a, b in combinations(B, 2))
def corr(z):
    s = [2*k for k in z.shape]; f = np.fft.rfftn(z.astype(float), s=s, axes=(0, 1, 2)); return np.rint(np.fft.irfftn(f*np.conj(f), s=s, axes=(0, 1, 2)))
X, Y = weave(board(A, 18), 2), weave(board(B, 18), 2); assert all(np.array_equal(corr(x), corr(y)) for x, y in zip(X, Y)); print('open: product correlations equal at', len(X), 'cuts')
