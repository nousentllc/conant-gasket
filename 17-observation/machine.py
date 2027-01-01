"""Parity prefix masks. Compress pairs, then rotate the processed axis to the highest bit."""

import functools, sys


@functools.lru_cache(None)
def build(D):
    m = 1 << D
    half = m // 2

    def zip8(x):
        return sum((x >> (2 * i) & 1) << i for i in range(4))

    tbl = [zip8(x) for x in range(256)]

    def even(x):
        r = 0
        for shift in range(0, m, 8):
            r |= tbl[(x >> shift) & 255] << (shift // 2)
        return r

    root = (1,) * D
    lookup = {root: 0}
    X = [root]
    E = []
    for s in X:
        x = tuple(map(even, s))
        b = even(s[0] >> 1)
        row = [s[0] & 1]
        for e in (0, 1):
            a = 1 + (e << half)
            v = (
                ((x[1] * a) ^ (x[0] ^ b if e else b * (1 + (1 << half))),)
                + tuple(t * a for t in x[2:])
                + (x[0] * a,)
            )
            if v not in lookup:
                lookup[v] = len(X)
                X.append(v)
            row.append(lookup[v])
        E.append(tuple(row))
    for free in (False, True):
        q = [0] * len(E)
        for k in range(1000):
            ids = {}
            w = []
            for o, x, y in E:
                i = q[x]
                j = q[y]
                if free and i > j:
                    i, j = j, i
                w.append(ids.setdefault((o, i, j), len(ids)))
            if w == q:
                break
            q = w
        else:
            raise ValueError
        print(
            "dimension",
            D,
            "raw",
            len(E),
            "free",
            free,
            "types",
            len(ids),
            "depth",
            k,
            flush=True,
        )
    return list(ids)


if __name__ == "__main__":
    for d in sys.argv[1:]:
        build(int(d))
