"""Exact arithmetic over Q. All cut lengths include the starting emission."""


from ranks3 import base, dual, lift, opposite, mul, isolates
from machine import build
from circuits import inspect


def data(d):
    if d < 5:
        return build(d)
    with open("t" + str(d)) as f:
        return [tuple(map(int, r.split())) for r in f]


def audit(d):
    T = data(d)
    n = len(T)
    if d == 5:
        assert build(5) == T
    (s,) = [i for i, t in enumerate(T) if t == (0, i, i)]
    # Successor-closed reachable and already minimal as unordered trees
    assert all(o in (0, 1) and 0 <= x <= y < n for o, x, y in T)
    R = {0}
    queue = [0]
    for j in queue:
        for a in T[j][1:]:
            if a not in R:
                queue.append(a)
                R.add(a)
    assert len(R) == n
    B = {0: dict.fromkeys(range(n), 1)}
    old = 0
    q = [0] * n
    for h in range(1, 50):
        V = lift(B, T)
        pure = len(set(tuple(sorted(a)) for a in dual(V, n)))
        assert pure >= old and len(V) >= len(B)
        old = pure
        print(d, "h", h, "distinct", pure, "single", len(V), flush=True)
        ids = {}
        q = [ids.setdefault((o, *sorted((q[x], q[y]))), len(ids)) for o, x, y in T]
        if h == 2 * d and d >= 4:
            print("depth bound from unordered truncations", len(ids))
            assert len(ids) == {4: 193, 5: 902, 6: 3815}[d] < n
        if h == 2 * d + 1 and d >= 4:
            assert len(ids) == pure == n
        if h in [2 * d, 2 * d + 1] and d in (4, 5):
            P = mul(V, V, n)
            O = opposite(B, T)
            C = mul(V, P, n)
            J = base([*P.values(), *O.values()], n)
            print("at", h, "iid2 iid3 opposite joint", len(P), len(C), len(O), len(J))
            if h == 2 * d:
                assert pure < n and len(J) < n
            else:
                assert len(J) == len(C) == n
        if len(V) == len(B):
            assert pure == n
            break
        B = V
    else:
        raise ValueError
    assert len(ids) == n
    A = {i: {i: 1} for i in range(n)}
    drops = []
    while True:
        W = lift(A, T)
        if len(A) == len(W):
            break
        drops.append(len(A) - len(W))
        A = W
    assert len(A) == len(V)
    assert len(base([*A.values(), *V.values()], n)) == len(V)
    print("top-down rank losses", drops)
    P = mul(V, V, n)
    O = opposite(V, T)
    C = mul(V, P, n)
    J = base([*P.values(), *O.values()], n)
    print(
        "stable ranks single pair triple opposite joint",
        *[len(X) for X in (V, P, C, O, J)],
    )
    print("silent", s, "recoverable", *[int(isolates(X, s)) for X in (V, P, C, O, J)])
    assert len(C) == len(J) == n
    if d >= 3:
        assert drops == [2 ** (d - 1)] * (d - 3) + [2 ** (d - 2)] * 2
        assert n - len(P) == 2 ** (d - 3) - 1 and n - len(O) == 2 ** (d - 2)
    if d >= 4:
        inspect(d, T, s, V)


if __name__ == "__main__":
    for d in range(2, 7):
        audit(d)
