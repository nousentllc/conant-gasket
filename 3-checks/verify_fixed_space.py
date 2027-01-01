#!/usr/bin/env python3
"""Lemma 8.16: the fixed points of D = T11 - T10 - T01 + T00, and the determinant certificate.

Written from the definitions.  tau is found from the defining equation itself
(no square roots of x inside tau), in exact rational arithmetic; everything else
is integer arithmetic on scaled coefficients modulo 2^PREC.
"""
import itertools, sys
from fractions import Fraction as Fr
from math import comb
import numpy as np

def run(N, PREC, reps=16):
    M = 1 << PREC
    n = N + 1
    c2 = lambda i: i * (i - 1) // 2

    # ---- tau: tau(l(2+l), m(2+m)) = l(2+l) Y / (x Y + l(2+l) m(2+m)),  Y = y + tau m(2+m)
    def mul(a, b):
        r = [[Fr(0)] * n for _ in range(n)]
        for i in range(n):
            for j in range(n):
                if a[i][j]:
                    for k in range(n - i):
                        for l in range(n - j):
                            if b[k][l]:
                                r[i + k][j + l] += a[i][j] * b[k][l]
        return r
    def inv(a):                       # a has constant term 1
        r = [[Fr(0)] * n for _ in range(n)]
        for d in range(2 * n - 1):
            for i in range(max(0, d - N), min(d, N) + 1):
                j = d - i
                s = Fr(1 if d == 0 else 0)
                for k in range(i + 1):
                    for l in range(j + 1):
                        if (k, l) != (0, 0) and a[k][l]:
                            s -= a[k][l] * r[i - k][j - l]
                r[i][j] = s
        return r
    def mono(entries):
        r = [[Fr(0)] * n for _ in range(n)]
        for (i, j), v in entries.items():
            if i < n and j < n:
                r[i][j] = Fr(v)
        return r
    # s(u) = sqrt(1+u) - 1, the inverse of l -> l(2+l)
    half = [Fr(1)]
    for k in range(1, n):
        half.append(half[-1] * (Fr(1, 2) - (k - 1)) / k)
    s = [Fr(0)] + half[1:]
    powers = [[Fr(1)] + [Fr(0)] * N]
    for i in range(1, n):
        prev = powers[-1]
        powers.append([sum(prev[a] * s[k - a] for a in range(k)) for k in range(n)])
    x = mono({(0, 0): 1, (1, 0): 1})
    y = mono({(0, 0): 1, (0, 1): 1})
    lam = mono({(1, 0): 2, (2, 0): 1})
    mus = mono({(0, 1): 2, (0, 2): 1})
    add = lambda a, b: [[p + q for p, q in zip(r, t)] for r, t in zip(a, b)]
    tau = mono({})
    for it in range(2 * n + 2):
        Y = add(y, mul(tau, mus))
        F = mul(mul(lam, Y), inv(add(mul(x, Y), mul(lam, mus))))
        half1 = [[sum(F[i][j] * powers[j][b] for j in range(n) if F[i][j]) for b in range(n)] for i in range(n)]
        new = [[sum(powers[i][a] * half1[i][b] for i in range(n) if half1[i][b]) for b in range(n)] for a in range(n)]
        if new == tau:
            break
        tau = new
    else:
        raise SystemExit("tau did not stabilise")

    def red(q):                       # a 2-integral rational modulo 2^PREC
        assert q.denominator % 2 == 1, "scaled coefficient is not 2-integral"
        return q.numerator * pow(q.denominator, -1, M) % M
    tau_s = np.array([[red(tau[i][j] * 2 ** (c2(i) + c2(j))) for j in range(n)] for i in range(n)], dtype=np.int64)

    # ---- one-variable operators on b_i = 2^{-C(i,2)} l^i
    def poly(p, q):
        r = [0] * (len(p) + len(q) - 1)
        for i, a in enumerate(p):
            for j, b in enumerate(q):
                r[i + j] += a * b
        return r
    def scaled(c, src, dst):          # c * l^dst, read from b_src into b_dst
        v = Fr(c) * Fr(2) ** (c2(dst) - c2(src))
        return red(v)
    def Jmat(e):                      # J_e l^i = (1+l)^{1+e} l^{i-1} (2+l)^{i-1};  J_e 1 = e
        A = np.zeros((n, n), dtype=np.int64)
        A[0, 0] = e
        for i in range(1, n + 1):     # the source index N+1 is zero modulo 2^PREC on L
            if i == n:
                break
            p = [1]
            for _ in range(1 + e): p = poly(p, [1, 1])
            for _ in range(i - 1): p = poly(p, [2, 1])
            for k, c in enumerate(p):
                if i - 1 + k <= N:
                    A[i - 1 + k, i] = scaled(c, i, i - 1 + k)
        return A
    def Smat(e):                      # x^e F(x^2):  l^i -> (1+l)^e l^i (2+l)^i
        B = np.zeros((n, n), dtype=np.int64)
        for i in range(n):
            p = [1]
            for _ in range(e): p = poly(p, [1, 1])
            for _ in range(i): p = poly(p, [2, 1])
            for k, c in enumerate(p):
                if i + k <= N:
                    B[i + k, i] = scaled(c, i, i + k)
        return B
    A = [Jmat(0), Jmat(1)]
    B = [Smat(0), Smat(1)]
    # multiplication by tau: b_i b_k = 2^{ik} b_{i+k}
    Tm = np.zeros((n * n, n * n), dtype=np.int64)
    for i in range(n):
        for j in range(n):
            for a in range(n - i):
                for c in range(n - j):
                    Tm[(i + a) * n + (j + c), i * n + j] = tau_s[a, c] * pow(2, a * i + c * j, M) % M
    def T(e, f):
        return (np.kron(A[e], A[f]) % M + np.kron(B[e], B[f]) % M
                + (Tm @ (np.kron(A[e], B[f]) % M)) % M) % M
    Ts = {d: T(*d) for d in itertools.product((0, 1), repeat=2)}
    D = (Ts[1, 1] - Ts[1, 0] - Ts[0, 1] + Ts[0, 0]) % M

    idx = lambda i, j: i * n + j
    low = [(0, 0), (0, 1), (1, 0), (1, 1)]
    print(f"N={N}, modulo 2^{PREC}")
    # D only raises indices
    for i in range(n):
        for j in range(n):
            nz = np.nonzero(D[:, idx(i, j)])[0]
            assert all(r // n >= i and r % n >= j for r in nz)
    print("  D on the indices i,j <= 1 :", [[int(D[idx(*r), idx(*c)]) for c in low] for r in low])

    def extend(start):
        v = np.zeros(n * n, dtype=np.int64)
        for (i, j), c in zip(low, start):
            v[idx(i, j)] = c
        for d in range(2 * N + 1):
            for i in range(max(0, d - N), min(d, N) + 1):
                j = d - i
                if max(i, j) < 2:
                    continue
                r = idx(i, j)
                diag = int(D[r, r])
                rest = (int(D[r] @ v) - diag * int(v[r])) % M
                v[r] = rest * pow((1 - diag) % M, -1, M) % M
        return v
    for k, name in enumerate(low):
        v = extend([int(m == k) for m in range(4)])
        res = (D @ v - v) % M
        bad = [(int(r // n), int(r % n), int(res[r])) for r in np.nonzero(res)[0]]
        print(f"  start at {name}: nonzero entries of (D-1)phi = {bad}")
    sols = [extend([int(m == k) for m in range(4)]) for k in (1, 2, 3)]
    for v in sols:
        assert not ((D @ v - v) % M).any()

    W = [(1, 0), (1, 1), (1, 0), (0, 1), (0, 0), (1, 0), (0, 0), (0, 0)]
    def apply(addr, v):
        for d in addr:
            v = Ts[d] @ v % M
        return v
    prefixes = [[], [(0, 0)], [(0, 1)]]
    out = [[apply(p + W * reps, v) for v in sols] for p in prefixes]
    # all outputs are multiples of one vector of parity 1
    at = idx(2, 2)
    val = lambda c: ((c & -c).bit_length() - 1) if c else PREC
    best = min((o for row in out for o in row), key=lambda o: val(int(o[at])))
    k = val(int(best[at]))
    assert all(not (best % (1 << k)).any() for _ in [0])
    u = (best >> k) * pow(int(best[at]) >> k, -1, M) % (M >> k)
    # every result is (its value at l^2 m^2) times u, modulo 2^PREC
    assert all(not ((o - o[at] * u) % M).any() for row in out for o in row), "not rank one"
    print("  smallest valuation at l^2 m^2 among the results:", k)
    parity = sum(int(u[idx(i, j)]) for i in range(2, n) for j in range(2, n)) % 2
    mat = [[int(o[at]) for o in row] for row in out]
    det = sum(sg * mat[0][p[0]] * mat[1][p[1]] * mat[2][p[2]]
              for p, sg in [((0, 1, 2), 1), ((1, 2, 0), 1), ((2, 0, 1), 1),
                            ((0, 2, 1), -1), ((2, 1, 0), -1), ((1, 0, 2), -1)]) % M
    v2 = (det & -det).bit_length() - 1
    print("  all nine results are multiples of one vector; its parity is", parity)
    print("  values at l^2 m^2 (scaled):", mat)
    print(f"  determinant {det}: divisible by 2^{v2} exactly")
    assert parity == 1 and v2 == 6

run(16, 14)
if "--big" in sys.argv:
    run(20, 16, reps=18)
