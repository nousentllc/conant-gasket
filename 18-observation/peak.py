from folded import machine
from ranks3 import base, dual, mul, opposite


def quick(B, T):
    w = dual(B, len(T))
    z = {}
    for i, (o, x, y) in enumerate(T):
        for a, p in w[x] + w[y]:
            r = z.setdefault((o, a), {})
            r[i] = r.get(i, 0) + p
    rows = sorted(z.values(), key=len)
    single = {next(iter(r)) for r in rows if len(r) == 1 and next(iter(r.values()))}
    return base(
        [{i: 1} for i in sorted(single)]
        + [{i: v for i, v in r.items() if i not in single} for r in rows if len(r) > 1],
        len(T),
    )


if __name__ == "__main__":
    for d in [7, 8]:
        T = machine(d, True)
        n = len(T)
        B = {i: {i: 1} for i in range(n)}
        drops = []
        for k in range(d + 1):
            V = quick(B, T)
            if len(V) == len(B):
                break
            drops.append(len(B) - len(V))
            B = V
        assert drops == [2 ** (d - 1)] * (d - 3) + [2 ** (d - 2)] * 2
        print("losses", drops, "single space", len(B), flush=True)
        P = mul(B, B, n)
        O = opposite(B, T)
        print("pair, opposite upper ranks", len(P), len(O), flush=True)
