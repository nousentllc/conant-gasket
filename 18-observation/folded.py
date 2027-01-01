"""Normalized parity register, with w indexing the daughter relative to history."""


def cut(d, s):
    f = s & ((1 << (d + 1)) - 1)
    o = f.bit_count() & 1
    b = s >> (d + 1)
    k = (b & 1) | ((b >> 1) << (d + 1)) | (o << (2 * d - 1))
    return o, k | (f & (1 << d)), k | ((f & ((1 << d) - 1)) << 1)


def machine(d, show=False, extra=False):
    seed = (1 << (2 * d)) - (1 << (d + 1)) + 1
    q = [seed]
    ids = {seed: 0}
    rows = []
    for s in q:
        o, a, b = cut(d, s)
        for t in (a, b):
            if t not in ids:
                ids[t] = len(q)
                q.append(t)
        rows.append((o, ids[a], ids[b]))
    v = [0] * len(q)
    sizes = []
    for j in range(200):
        idx = {}
        u = []
        for o, a, b in rows:
            i, k = v[a], v[b]
            if k < i:
                i, k = k, i
            u.append(idx.setdefault((o, i, k), len(idx)))
        if u == v:
            break
        v = u
        sizes.append(len(idx))
    else:
        raise ValueError
    if show:
        print(
            "D",
            d,
            "folded",
            len(q),
            "quotient",
            len(idx),
            "last",
            sizes[-3:],
            "depth",
            j,
            flush=True,
        )
    if extra:
        return list(idx), dict(zip(q, v))
    return list(idx)


def compare(d, T):
    from top import load

    U = load(d)
    assert len(T) == len(U)
    v = [0] * (2 * len(T))
    n = len(T)
    for h in range(2 * d + 3):
        idx = {}
        u = []
        for m, A in ((0, T), (n, U)):
            for o, a, b in A:
                i, k = sorted([v[m + a], v[m + b]])
                u.append(idx.setdefault((o, i, k), len(idx)))
        if u == v:
            break
        v = u
    assert v[0] == v[n] and len(set(v[:n])) == len(set(v[n:])) == len(idx) == n
    print("joint isomorphism", d, n)


if __name__ == "__main__":
    for d in range(2, 9):
        T = machine(d, True)
        if 4 <= d <= 7:
            compare(d, T)
