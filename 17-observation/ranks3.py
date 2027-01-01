"""Exact sparse rational row reduction by primitive integer operations."""

from math import gcd
from collections import defaultdict


def sub(x, y, i):
    a = x[i]
    b = y[i]
    z = {j: b * u for j, u in x.items()}
    for j, u in y.items():
        v = z.get(j, 0) - a * u
        if v:
            z[j] = v
        else:
            z.pop(j, None)
    if z:
        d = gcd(*z.values())
        if d > 1:
            z = {j: u // d for j, u in z.items()}
    return z


def base(rows, n):
    B = {}
    for x in rows:
        x = {j: v for j, v in x.items() if v}
        while x:
            i = min(x)
            if i not in B:
                B[i] = x
                break
            x = sub(x, B[i], i)
        if len(B) == n:
            break
    for i in sorted(B, reverse=True):
        b = B[i]
        for j in list(b):
            if j != i and j in B:
                b = sub(b, B[j], j)
        B[i] = b
    assert all(b[i] and len(b.keys() & B.keys()) == 1 for i, b in B.items())
    return B


def dual(B, n):
    w = [[] for _ in range(n)]
    for i, b in B.items():
        for j, v in b.items():
            w[j].append((i, v))
    return w


def mul(B, C, n):
    x = dual(B, n)
    y = dual(C, n)
    z = defaultdict(dict)
    for s in range(n):
        for i, a in x[s]:
            for j, b in y[s]:
                if B is C and i > j:
                    continue
                z[i, j][s] = a * b
    return base(z.values(), n)


def opposite(B, T):
    w = dual(B, len(T))
    z = defaultdict(dict)
    for i, (o, x, y) in enumerate(T):
        for a, p in w[x]:
            for b, q in w[y]:
                row = z[o, min(a, b), max(a, b)]
                row[i] = row.get(i, 0) + p * q
    return base(z.values(), len(T))


def lift(B, T):
    w = dual(B, len(T))
    z = defaultdict(dict)
    for i, (o, x, y) in enumerate(T):
        for a, p in w[x] + w[y]:
            r = z[o, a]
            r[i] = r.get(i, 0) + p
    return base(z.values(), len(T))


def null(B, n):
    from fractions import Fraction
    from math import lcm

    for j in sorted(set(range(n)) - B.keys()):
        w = {i: Fraction(-b[j], b[i]) for i, b in B.items() if j in b}
        w[j] = Fraction(1)
        d = lcm(*(x.denominator for x in w.values()))
        yield {i: int(v * d) for i, v in sorted(w.items())}


def isolates(B, s):
    return s in B and len(B[s]) == 1
