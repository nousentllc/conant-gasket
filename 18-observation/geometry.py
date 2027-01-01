"""Independent finite checks of the structure of the path laws."""

from top import load, top
from ranks3 import mul, null, opposite, dual
from math import gcd
from collections import Counter


def direction(x, y):
    v = dict(x)
    for k, a in y:
        v[k] = v.get(k, 0) - a
    z = sorted((k, a) for k, a in v.items() if a)
    assert z
    g = gcd(*(a for k, a in z)) * (1 if z[0][1] > 0 else -1)
    return tuple((k, a // g) for k, a in z)


for d in range(4, 8):
    T = load(d)
    V = top(T)
    n = len(T)
    X = dual(V, n)
    assert len(set(tuple(sorted(x)) for x in X)) == n
    P = list(null(mul(V, V, n), n))
    J = sorted(set().union(*P))
    maxline = max(
        1 + max(Counter(direction(X[i], X[j]) for j in J if j != i).values()) for i in J
    )
    F = list(null(opposite(V, T), n))
    U = set().union(*F)
    common = set.intersection(*(set(T[i][1:]) for i in U))
    print(
        d,
        "distinct",
        n,
        "pair support",
        len(J),
        "max collinear",
        maxline,
        "opposite support",
        len(U),
        "common daughter",
        sorted(common),
    )
    assert maxline == 3 and len(common) == 1
    # Every pair-null support lies in J. A positive or negative side with
    # at most two points forces all points onto its affine line.
    # At least three points on each side are therefore required.
    from folded import machine

    A, M = machine(d, extra=True)
    X = dual(top(A), n)
    s, u, v, w = M[0], M[3], M[6], M[(1 << (2 * d - 1)) | 6]
    a = 2 ** (d - 2)

    def vanishes(weights):
        terms = Counter()
        for i, b in weights:
            for j, p in X[i]:
                terms[j] += b * p
        return not any(terms.values())

    assert len({s, u, v, w}) == 4 and vanishes([(s, a), (w, 1), (u, -2), (v, 1 - a)])
    # Distinct support points give separate pivot coordinates for each relation.
    points = {s, u}
    assert len(points) == 2
    for k in range(1, d - 1):
        z = M[3 << (d - k - 1)]
        x = M[1 << (d + k + 1)]
        assert vanishes([(z, 2**k), (s, 1 - 2**k), (x, -1)])
        y = M[(3 << (d - k - 1)) | (1 << (d + k + 1))]
        assert not points.intersection([x, y, z]) and len({x, y, z}) == 3
        points.update([x, y, z])
        if k < d - 2:
            r = M[1 << (d + k + 2)]
            assert vanishes([(y, 2**k), (x, 1 - 2**k), (r, -1)])
    assert len(points) == 3 * (d - 2) + 2 and w in points
    f = [1] * n
    for _ in range(d):
        f = [0 if o else f[l] + f[r] for o, l, r in A]
    g = [0 if o else f[l] + f[r] for o, l, r in A]
    score = [2**d + b - c for b, c in zip(f, g)]
    active = score[:s] + score[s + 1 :]
    assert score[s] == 0 and min(active) == 4 and max(active) == 2**d + 4
    print("single sharp", a, a + 1, "score range", min(active), max(active))
