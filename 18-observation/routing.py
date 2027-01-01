"""Exact matrix-pencil and ambiguity-diameter checks. No optimizer is used."""

from collections import defaultdict
from fractions import Fraction
from pathlib import Path
import json
from sympy import Matrix, Symbol, factor, Poly
from ranks3 import base, dual, lift, mul, null, opposite, isolates, sub
from top import load, top


def pencil(B, T):
    w = dual(B, len(T))
    F = defaultdict(lambda: ({}, {}))
    for i, (o, x, y) in enumerate(T):
        for j, (u, v) in enumerate(((x, y), (y, x), (x, x), (y, y))):
            for a, p in w[u]:
                for b, q in w[v]:
                    if a > b:
                        continue
                    Z = F[o, a, b][j // 2]
                    Z[i] = Z.get(i, 0) + p * q
    return F


def restrict(B, T):
    n = len(T)
    K = list(null(B, n))
    m = len(K)
    D = dual(dict(enumerate(K)), n)

    def col(X):
        y = defaultdict(int)
        for j, v in X.items():
            for k, a in D[j]:
                y[k] += v * a
        return {k: a for k, a in y.items() if a}

    F = [(col(x), col(y)) for x, y in pencil(B, T).values()]
    return K, [(x, y) for x, y in F if x or y]


def shift(x, k):
    return {j + k: v for j, v in x.items()}


def poly(K, F, l):
    m = len(K)

    def mat():
        for j in range(l + 1):
            for x, y in F:
                yield {
                    **(shift(x, j * m) if j < l else {}),
                    **(shift(y, (j - 1) * m) if j else {}),
                }

    R = base(mat(), l * m)
    N = list(null(R, m * l))
    for r in N:
        a = [defaultdict(int) for _ in range(l)]
        for i, w in r.items():
            j, z = divmod(i, m)
            for q, v in K[z].items():
                a[j][q] += v * w
        yield [{q: v for q, v in t.items() if v} for t in a]


def rowdual(F, m):
    D = dual(dict(enumerate(F)), m)
    return [dict(x) for x in D]


def coeff(A, B, m):
    # solve cA=dB. Return basis of possible cA, cB.
    r = len(A)
    ab = rowdual(A + B, m)
    Z = list(null(base(ab, 2 * r), 2 * r))

    def comb(u, D):
        v = defaultdict(int)
        for i, w in u.items():
            if i < r:
                for j, t in D[i].items():
                    v[j] += w * t
        return {j: t for j, t in v.items() if t}

    return [comb(z, A) for z in Z], [comb(z, B) for z in Z]


def paired(F, m, rev=False):
    if rev:
        F = [(b, a) for a, b in F]
    X = base(({**x, **shift(y, m)} for x, y in F), 2 * m)
    return [
        (
            {i: v for i, v in r.items() if i < m},
            {i - m: v for i, v in r.items() if i >= m},
        )
        for r in X.values()
    ]


def certify(d, T, V):
    K, F = restrict(V, T)
    m = len(K)
    for l in range(100):
        L = paired(F, m)
        R = paired(F, m, True)
        X = [b for a, b in L if not a]
        Y = [b for a, b in R if not a]
        C = base([*X, *Y], m)
        if len(C) == len(X) == len(Y):
            break
        F = L + [(a, {}) for a in C.values()] + [({}, a) for a in C.values()]
    else:
        raise ValueError

    # Clear both sides together, preserving their relative scale.
    def rem(a, b):
        x = {**a, **shift(b, m)}
        for i in a.keys() & C.keys():
            x = sub(x, C[i], i)
        for i in b.keys() & C.keys():
            x = sub(x, shift(C[i], m), i + m)
        return {i: v for i, v in x.items() if i < m}, {
            i - m: v for i, v in x.items() if i >= m
        }

    L = paired([rem(a, b) for a, b in L], m)
    A, B = map(list, zip(*[(a, b) for a, b in L if a and b]))
    assert len(A) == len(base(A, m)) == len(base(B, m))
    r = m - len(C) - len(A)
    print("residual", d, m, len(C), len(A), "nullity", r)
    dims = []
    while A:
        dims.append(len(A))
        A, B = coeff(A, B, m)
        if len(A) == dims[-1]:
            break
        assert len(A) < dims[-1]
    print("invariant", dims, len(A))
    if A:
        t = Symbol("t")
        cols = list(base(A, m))
        proof_minor(
            Matrix(
                [[a.get(j, 0) + t * b.get(j, 0) for j in cols] for a, b in zip(A, B)]
            ).det(method="domain-ge")
        )

    assert r == 2 ** (d - 3) - 1
    return r


def proof_minor(det):
    # A nonzero polynomial with one coefficient sign never vanishes on (0,infinity).
    terms = Poly(det, Symbol("t")).all_coeffs()
    assert det != 0 and (min(terms) >= 0 or max(terms) <= 0)
    print("positive-axis nonvanishing minor", factor(det))


def verify_gap(d, T, V, r):
    (s,) = [i for i, t in enumerate(T) if t == (0, i, i)]
    n = len(T)
    K, F = restrict(V, T)
    W = list(poly(K, F, d - 2))
    # Select a polynomial basis at t=1, prove the same minor works for every t>0.
    Z = [{i: sum(row.get(i, 0) for row in v) for i in set().union(*v)} for v in W]
    piv = list(base(Z, n))
    idx = list(base(rowdual(Z, n), len(W)))
    assert r == len(piv) == len(idx)
    t = Symbol("t")
    L = Matrix(
        [
            [sum(t**k * row.get(i, 0) for k, row in enumerate(W[j])) for j in idx]
            for i in piv
        ]
    )
    proof_minor(L.det(method="domain-ge"))
    J = sorted(set().union(*(a for w in W for a in w)))
    info = json.loads(Path("bounds.json").read_text())[str(d)]
    G = [list(map(Fraction, line.split())) for line in info["g"]]
    assert all(len(vec) == len(J) and min(vec) >= 0 and max(vec) <= 3 for vec in G)
    assert len(G) in (1, 2)

    # Bounded g(t) = G[0] or (G[0]+t G[1])/(1+t).
    def get(w, i):
        return w[i] if 0 <= i < len(w) else {}

    for w in W:
        assert w[0].get(s, 0) == 0
        for k in range(len(w) + len(G) - 1):
            lhs = rhs = 0
            for j, vec in enumerate(G):
                a = get(w, k - j)
                lhs += sum(a.get(i, 0) * v for i, v in zip(J, vec))
                rhs += 8 * (a.get(s, 0) + get(w, k - j + 1).get(s, 0))
            assert lhs == rhs
    print(
        "interior diameter 3p/8, dual support domain",
        len(J),
        "polynomial vectors",
        len(W),
    )
    # Endpoints use their own exact kernels.
    P = mul(V, V, n)
    O = opposite(V, T)
    A = lift(P, T)
    assert isolates(O, s)
    assert n - len(O) == 2 ** (d - 2)
    N = list(null(A, n))
    J = sorted(set().union(*N))
    h = list(map(Fraction, info["h"][0].split()))
    assert len(h) == len(J) and min(h) >= 0 and max(h) <= 1
    for w in N:
        assert sum(w.get(i, 0) * v for i, v in zip(J, h)) == 2 * w.get(s, 0)
    assert len(P) == n - r
    assert len(base([*P.values(), *O.values()], n)) == n
    assert len(mul(V, P, n)) == n
    print(
        "nullity opposite/interior/same",
        n - len(O),
        r,
        len(N),
        "endpoint diameters 0 and 1/2",
    )


if __name__ == "__main__":
    for d in range(4, 8):
        T = load(d)
        V = top(T)
        assert (len(T), len(V)) == {
            4: (196, 180),
            5: (913, 865),
            6: (3841, 3713),
            7: (6083, 5763),
        }[d]
        r = certify(d, T, V)
        verify_gap(d, T, V, r)
