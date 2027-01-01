from fractions import Fraction
from ranks3 import base, mul, null
from math import gcd
from collections import defaultdict
from itertools import combinations
from collections import Counter


def direction(w):
    g = gcd(*w.values())
    if w[min(w)] < 0:
        g = -g
    return tuple(sorted((i, v // g) for i, v in w.items()))


def inspect(d, T, s, V):
    n = len(T)
    K = list(null(mul(V, V, n), n))
    m = len(K)
    a = sorted(set().union(*K))
    groups = defaultdict(list)
    for j in a:
        groups[direction({i: r[j] for i, r in enumerate(K) if j in r})].append(j)
    print("groups", d, len(groups), list(groups.values()), flush=True)
    C = set()
    for subset in combinations(groups, m - 1):
        B = base(map(dict, subset), m)
        if len(B) < m - 1:
            continue
        (c,) = null(B, m)
        w = {j: sum(r * K[i].get(j, 0) for i, r in c.items()) for j in a}
        C.add(direction({j: v for j, v in w.items() if v}))
    print("circuits", len(C), Counter(map(len, C)), flush=True)
    print("basis from six", len(base((dict(x) for x in C if len(x) == 6), n)))

    gap = lambda x: Fraction(abs(dict(x).get(s, 0)), sum(max(v, 0) for _, v in x))
    print(
        "max silent gap",
        max(map(gap, C)),
        "circuits attaining",
        sum(gap(x) == maxgap for maxgap in [max(map(gap, C))] for x in C),
    )
    print("maximizer", max(sorted(C), key=gap))
    assert len(C) == {4: 1, 5: 20, 6: 515}[d]
    B = {}
    for length in sorted(set(map(len, C))):
        B = base([*B.values(), *(dict(x) for x in C if len(x) == length)], n)
        print("support at most", length, "spans", len(B))
        if len(B) == m:
            break
    (Z,) = [dict(x) for x in C if len(x) == 6]
    if Z[s] < 0:
        Z = {j: -v for j, v in Z.items()}
    (A,) = [j for j, v in Z.items() if v == 1]
    (B,) = [j for j, v in Z.items() if v == -4]
    (L,) = [j for j, v in Z.items() if v == 12]
    (D,) = [j for j, v in Z.items() if v == -6 and s in T[j][1:]]
    (E,) = [j for j, v in Z.items() if v == -6 and j != D]
    R = T[A][1]
    (t,) = set(T[D][1:]) - {s}

    def arms(i, x, y):
        assert T[i] == (0, *sorted([x, y]))

    arms(A, R, R)
    arms(s, s, s)
    arms(B, D, s)
    arms(L, t, D)
    arms(D, t, s)
    arms(E, R, t)
    arms(R, t, t)
    assert T[t][0] == 0 and all(T[j][0] == 1 for j in T[t][1:])

    def event(i, w):
        if not w:
            return Fraction(1)
        o, u, v = T[i]
        return (
            (event(u, w[1:]) + event(v, w[1:])) / 2 if int(w[0]) == o else Fraction(0)
        )

    order = [A, s, B, L, D, E]
    print("A S B C D E", order, "R T", R, t)
    for w, v in [("0001", [4, 0, 1, 1, 0, 2]), ("001", [0, 0, 0, 2, 2, 2])]:
        assert [4 * event(i, w) for i in order] == v
    assert sum(Z[j] * event(j, "0001") ** 3 for j in Z) / 16 == Fraction(3, 128)
    print("triple difference 3/128")
    # A separate bounded dual certificate, checked by exact integer dot products.
    g = {
        j: 3
        for j in {
            4: [77, 81, 103],
            5: [190, 191, 202, 228, 229, 261, 623, 830],
            6: [
                439,
                458,
                463,
                464,
                465,
                467,
                529,
                531,
                669,
                1098,
                1418,
                2620,
                3220,
                3375,
                3461,
                3576,
            ],
        }[d]
    }
    if d == 6:
        g.update({546: 1, 2577: 2})
    assert all(0 <= v <= 3 for v in g.values()) and all(0 <= i < n for i in g)
    for r in K:
        assert sum(g.get(i, 0) * v for i, v in r.items()) == 16 * r.get(s, 0)
    assert max(map(gap, C)) == Fraction(3, 16)
    print("dual certificate checked, support", len(g))
