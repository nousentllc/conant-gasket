from ranks3 import base, mul, lift, null, opposite, isolates
import sys


def load(d):
    with open("t" + str(d)) as f:
        return [tuple(map(int, r.split())) for r in f]


def top(T, show=False):
    n = len(T)
    B = {i: {i: 1} for i in range(n)}
    for j in range(50):
        N = lift(B, T)
        if show:
            print("upper", j + 1, len(N), "loss", len(B) - len(N), flush=True)
        if len(N) == len(B):
            return B
        B = N
    raise ValueError


if __name__ == "__main__":
    d = int(sys.argv[1])
    T = load(d)
    n = len(T)
    B = top(T, True)
    (s,) = [i for i, t in enumerate(T) if t == (0, i, i)]
    print("S", s)
    P = mul(B, B, n)
    O = opposite(B, T)
    for name, V in [
        ("single", B),
        ("pair", P),
        ("opposite", O),
        ("triple", mul(P, B, n)),
        ("joint", base([*P.values(), *O.values()], n)),
    ]:
        print(name, len(V), n - len(V), isolates(V, s), flush=True)
    K = list(null(P, n))
    J = sorted(set().union(*K))
    print("support", len(J), [len(r) for r in K])
    print("small", [(len(r), r) for r in K if len(r) <= 6])
