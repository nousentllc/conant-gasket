"""Two-sided finite rank check by conditioning on the x register."""

from collections import defaultdict
from folded import machine, cut
from ranks3 import base, dual, mul, opposite, lift, null, isolates
from peak import quick
from routing import certify, verify_gap


def xval(i, d):
    return ((i >> (d + 1)) << 1) + (i & 1)


def restrict_blocks(d, T, M, U):
    # Ascend from constant functions. Each x with a given emission has
    # a determined next x, so no cross-block reconstruction is used.
    A = defaultdict(list)
    for i in M:
        A[xval(i, d)].append(i)
    assert len(A) == 1 << d
    ind = {j: i for states in A.values() for i, j in enumerate(states)}
    branches = []
    B = {}
    for x, L in A.items():
        for b in (0, 1):
            y = (x >> 1) + (b << (d - 1))
            R = [[] for _ in A[y]]
            for s in L:
                o, p, q = cut(d, s)
                if o == b:
                    assert xval(p, d) == y == xval(q, d)
                    R[ind[p]].append(ind[s])
                    R[ind[q]].append(ind[s])
            branches.append((x, y, R))
        B[x] = {0: dict.fromkeys(range(len(L)), 1)}
    W = dual(U, len(T))
    target = {x: len(base((dict(W[M[i]]) for i in L), len(T))) for x, L in A.items()}

    def emit(R, F):
        for r in F.values():
            t = defaultdict(int)
            for j, a in r.items():
                for i in R[j]:
                    t[i] += a
            yield t

    for j in range(1, 2 * d + 1):
        c = defaultdict(list)
        for x, y, R in branches:
            c[x].extend(emit(R, B[y]))
        B = {x: base(c[x], len(L)) for x, L in A.items()}
        assert all(len(B[x]) <= target[x] for x in A)
        if j >= 2 * d - 1:
            print(
                "local depth",
                j,
                "sum",
                sum(map(len, B.values())),
                "unmatched",
                sum(len(B[x]) != target[x] for x in A),
                flush=True,
            )
    assert all(len(B[x]) == target[x] == len({M[i] for i in A[x]}) for x in A)
    return sum(target.values())


def run(d):
    T, M = machine(d, True, True)
    n = len(T)
    U = {i: {i: 1} for i in range(n)}
    loss = []
    for j in range(d):
        V = quick(U, T)
        loss.append(len(U) - len(V))
        U = V
    assert loss == [2 ** (d - 1)] * (d - 3) + [2 ** (d - 2)] * 2 + [0]
    print("loss", loss)
    # The chain of upper spaces descends. Equality gives a fixed point.
    local = restrict_blocks(d, T, M, U)
    m = 2 ** (d - 1)
    assert local == len(M) - (d - 1) * m == n + 2 * m == len(U) + d * m
    P = mul(U, U, n)
    O = opposite(U, T)
    C = lift(P, T)
    Q = base([*P.values(), *O.values()], n)
    Z = mul(U, P, n)
    (s,) = [i for i, t in enumerate(T) if t == (0, i, i)]
    print(
        "single, pair, opposite, same, joint, triple",
        len(U),
        len(P),
        len(O),
        len(C),
        len(Q),
        len(Z),
    )
    assert len(Q) == len(Z) == n and isolates(O, s)
    assert n - len(P) == 2 ** (d - 3) - 1 and n - len(O) == 2 ** (d - 2)
    print(
        "common support sizes for pair and opposite kernels",
        *(len(set().union(*null(R, n))) for R in (P, O)),
    )
    if d == 8:
        r = certify(d, T, U)
        verify_gap(d, T, U, r)


if __name__ == "__main__":
    for d in range(4, 9):
        run(d)
