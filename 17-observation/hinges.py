"""Conditional magnitude observation on archived q4 event locations.
The unknown query is sampled once. Replicates are independent event addresses.
Positive column factors (log p) and row normalizations preserve all ranks.
"""

from math import isqrt
from ranks3 import base


def events(N):
    A = set()
    for p in range(3, N + 1, 2):
        if all(p % j for j in range(2, isqrt(p) + 1)):
            q = p
            while q <= N:
                A.add(q)
                q *= p
    B = set()
    for n in range(3, N + 1, 2):
        x = n
        i = 3
        while i * i <= x and x % i:
            i += 2
        if i * i > x:
            i = x
        while x % i == 0:
            x //= i
        if x == 1:
            B.add(n)
    assert A == B
    return sorted(A)


def knots(a, i, L, limit):
    end = a[i + 1] if i + 1 < len(a) else limit
    # Store y numerators in units 1/(L+1).
    return [a[i] * (L + 1) + j * (end - a[i]) for j in range(1, L + 1)]


def test(a, L, limit):
    m = len(a)
    print("events", m, "anchor plus queries", 1 + L * (m - 1))
    for k in range(1, L + 2):
        l = min(k, L)
        for i in range(1, m):
            # Square diagonal minor after factoring out positive column and row scales.
            rows = []
            for y in knots(a, i, L, limit)[:l]:
                x = y - (L + 1) * a[0]
                z = y - (L + 1) * a[i]
                assert x > z > 0 and y <= (L + 1) * limit
                rows.append({j: x ** (k - j) * z**j for j in range(1, l + 1)})
            assert len(base(rows, l)) == l
        print("k", k, "joint", 1 + (m - 1) * l, "one interval from #2", min(L, k + 1))
    # Raw, unnormalized full tensor columns as a small-instance cross-check.
    if m <= 10:
        Y = [knots(a, 0, L, limit)[0]] + [
            y for i in range(1, m) for y in knots(a, i, L, limit)
        ]
        X = [[max(y - (L + 1) * t, 0) for y in Y] for t in a]
        V = {0: dict.fromkeys(range(len(Y)), 1)}
        for k in range(1, L + 2):
            V = base(
                (
                    {j: r[j] * w for j, w in v.items() if r[j]}
                    for v in V.values()
                    for r in X
                ),
                len(Y),
            )
            assert len(V) == 1 + (m - 1) * min(k, L)
        print("direct product check passed")


if __name__ == "__main__":
    a = events(4096)
    assert len(a) == 592
    print(a[:10], a[-5:])
    test(a[:9], 6, a[9] - 1)
    test(a, 6, 4096)
