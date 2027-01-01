"""Lower bounds by independent row Gram recursion, arithmetic mod 65537."""

import numpy as np, flint, sys

P = 65537
print("flint", flint.__version__, "numpy", np.__version__, "mod", P, flush=True)


def rank(G, o, k=1):
    r = 0
    for i in (0, 1):
        idx = np.flatnonzero(o == i)
        block = G[np.ix_(idx, idx)].astype(np.int64) ** k % P
        r += flint.nmod_mat(block.tolist(), P).rank()
    return r


d = int(sys.argv[1])
o, x, y = np.loadtxt("t" + str(d), dtype=int).T
n = len(o)
same = o[:, None] == o
G = np.ones((n, n), dtype=np.int32)
for j in range(1, 3 * d + 2):
    if j == 2 * d + 1 or j == 3 * d + 1:
        F = np.empty_like(G)
        for i in range(0, n, 128):
            u, v = x[i : i + 128], y[i : i + 128]
            F[i : i + 128] = (
                G[np.ix_(u, x)].astype(np.int64) * G[np.ix_(v, y)]
                + G[np.ix_(u, y)].astype(np.int64) * G[np.ix_(v, x)]
            ) % P
        if j == 3 * d + 1:
            print("opposite", j, rank(F, o), flush=True)
            break
    A = G[x] + G[y]
    G = ((A[:, x] + A[:, y]) % P) * same
    del A
    if j == 2 * d + 1:
        print("triple", j, rank(G, o, 3), flush=True)
        for i in range(0, n, 128):
            F[i : i + 128] = (F[i : i + 128] + G[i : i + 128].astype(np.int64) ** 2) % P
        print("combined", j, rank(F, o), flush=True)
        del F
    if j == 3 * d:
        print("single", j, rank(G, o), flush=True)
        print("pair", j, rank(G, o, 2), flush=True)
