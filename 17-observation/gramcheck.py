"""Independent modular rank lower certificates, no shared elimination or path lift."""

import numpy as np, flint

P = 65537
print("flint", flint.__version__, "numpy", np.__version__, "mod", P)


def rank(A, o, k):
    r = 0
    for i in [0, 1]:
        ids = np.flatnonzero(o == i)
        block = A[np.ix_(ids, ids)].astype(np.int64)
        block = block**k % P
        r += flint.nmod_mat(block.tolist(), P).rank()
    return r


for d, n, h, goal in [
    (5, 913, 15, [865, 910, 913, 905]),
    (6, 3841, 18, [3713, 3834, 3841, 3825]),
]:
    o, x, y = np.loadtxt("t" + str(d), dtype=int).T
    assert len(o) == n
    result = []
    same = o[:, None] == o
    G = np.ones((n, n), dtype=np.int32)
    for j in range(1, h + 2):
        if j in [2 * d, 2 * d + 1]:
            F = (
                G[np.ix_(x, x)].astype(np.int64) * G[np.ix_(y, y)]
                + G[np.ix_(x, y)].astype(np.int64) * G[np.ix_(y, x)]
            )
        if j == h + 1:
            F = (
                G[np.ix_(x, x)].astype(np.int64) * G[np.ix_(y, y)]
                + G[np.ix_(x, y)].astype(np.int64) * G[np.ix_(y, x)]
            )
            result.append(rank((F % P) * same, o, 1))
            print("D", d, "single pair triple opposite", result, flush=True)
            assert result == goal
            break
        A = G[x] + G[y]
        G = ((A[:, x] + A[:, y]) % P) * same
        if j in [2 * d, 2 * d + 1]:
            r = rank((G.astype(np.int64) ** 2 + same * F) % P, o, 1)
            print("D", d, "h", j, "combined rank lower bound", r, flush=True)
            assert r == ({5: 902, 6: 3815}[d] if j == 2 * d else n)
        if j == 2 * d + 1:
            r = rank(G, o, 3)
            print("D", d, "h", j, "triple rank", r, flush=True)
            assert r == n
        if j == h:
            result = [rank(G, o, k) for k in [1, 2, 3]]
