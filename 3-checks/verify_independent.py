"""Checks for 'How many independent colours' (complete paper, section 10).  Needs numpy, scipy.  Run: python3 verify_independent.py   (a few seconds)

For a prime p not dividing b(b-1) the colours at depth <= k span exactly k^2+k+2 formal functions.  The proof uses a power series lambda(s,t), a continued fraction in
kappa(s) = 1/(s-1) - 1/(s^b-1).  Here: (1) the functions, by exact linear algebra; (2) the series; (3) every function is X^aY^cP minus the terms of lambda;
(4) the series satisfies the two functional equations; (5) for b = 2 its edge is -x/sqrt(1+x); (6) what happens when p divides b(b-1).
"""
from collections import defaultdict
from fractions import Fraction as Fr
import numpy as np
from scipy.signal import fftconvolve
from verify_classification import transfer

memo = {}
def T1(b, i, s, e):
    if (b, i, s, e) not in memo: memo[b, i, s, e] = transfer(b, i, s, e)
    return memo[b, i, s, e]
def pull(F, b, e, f, p):
    """a combination of sums at the child (e,f), written in the sums at the parent"""
    B = b - 1; out = defaultdict(int)
    TT = {'P': [(1,0,0,'P',0,0), (B,0,0,'R',0,1), (B*B,0,0,'P',1,1), (B,1,0,'P',0,1), (1,0,1,'R',0,0), (B,0,1,'P',1,0), (1,1,1,'P',0,0)], 'R': [(1,0,0,'R',0,0), (B,0,0,'P',1,0), (1,1,0,'P',0,0)]}
    for (g, i, j), c in F.items():
        for co, sx, sy, g2, dx, dy in TT[g]:
            for i2, a in enumerate(T1(b, i, sx, e)):
                if a % p:
                    for j2, d in enumerate(T1(b, j, sy, f)):
                        if d % p: out[g2, i2+dx, j2+dy] = (out[g2, i2+dx, j2+dy] + c*co*a*d) % p
    return {k: v for k, v in out.items() if v}
def basis(b, p, k):
    """reduced basis of the colours of depth <= k without v and h; P-terms lead"""
    key = lambda t: (t[0] == 'P', t[1] + t[2], t[1]); piv = {}
    def add(F):
        F = dict(F)
        while F:
            l = max(F, key=key)
            if l not in piv: i = pow(F[l], -1, p); piv[l] = {t: v*i % p for t, v in F.items()}; return True
            q = F[l]
            for t, v in piv[l].items():
                w = (F.get(t, 0) - q*v) % p
                if w: F[t] = w
                else: F.pop(t, None)
        return False
    new = [F for F in [{('P',0,0): 1}] + [{t: v for t, v in {('R',0,0): 1, ('P',1,0): (b-1) % p, ('P',0,0): e % p}.items() if v} for e in range(b)] if add(F)]
    for _ in range(k - 1): new = [G for F in new for e in range(b) for f in range(b) for G in [pull(F, b, e, f, p)] if add(G)]
    for l in sorted(piv, key=key):
        for m in piv:
            if m != l and l in piv[m]:
                q = piv[m][l]
                for t, v in piv[l].items():
                    w = (piv[m].get(t, 0) - q*v) % p
                    if w: piv[m][t] = w
                    else: piv[m].pop(t, None)
    return piv

def power(num, den, n, p):
    """(1+x)^(num/den) mod p"""
    out = []; c = Fr(1)
    for k in range(n): out.append(c.numerator * pow(c.denominator, -1, p) % p); c = c * (Fr(num, den) - k) / (k + 1)
    return np.array(out, dtype=np.int64)
def mul(A, B, p): return np.rint(fftconvolve(A.astype(float), B.astype(float))[:A.shape[0], :A.shape[1]]).astype(np.int64) % p
def inv(A, p):
    g = np.zeros_like(A); g[0, 0] = pow(int(A[0, 0]), -1, p); k = 1
    while k < 2 * len(A): k *= 2; e = (-mul(A, g, p)) % p; e[0, 0] = (e[0, 0] + 2) % p; g = mul(g, e, p)
    return g
def inv1(u, p):
    r = np.zeros(len(u), np.int64); i0 = pow(int(u[0]), -1, p); r[0] = i0
    for k in range(1, len(u)): r[k] = -i0 * int((u[1:k+1] * r[k-1::-1][:k]).sum() % p) % p
    return r
def xkappa(b, j, n, p):
    """x * kappa(s^(b^-j)), s = 1+x, as a power series"""
    return (inv1(power(1, b**j, n + 1, p)[1:], p) - inv1(power(b, b**j, n + 1, p)[1:], p))[:n] % p
def series(b, p, n):
    """lambda = 1/(-k(s^(1/b)) + 1/(-k(t^(1/b)) + 1/(-k(s^(1/b^2)) + ...))) to order n in x and y"""
    val = np.zeros((n, n), np.int64)
    for j in range(n + 1, 0, -1):
        g = -xkappa(b, j, n, p) % p
        d = np.zeros((n, n), np.int64); d[0, :] = g; d[:, 1:] += val[:, :-1]; m = inv(d % p, p); mu = np.zeros_like(m); mu[:, 1:] = m[:, :-1]
        d = np.zeros((n, n), np.int64); d[:, 0] = g; d[1:, :] += mu[:-1, :]; m = inv(d % p, p); val = np.zeros_like(m); val[1:, :] = m[:-1, :]
    return val, mu
def substitute(A, b, axis, p):
    """s -> s^b (axis 0) or t -> t^b (axis 1), s = 1+x"""
    A = A if axis == 0 else A.T; n = len(A); y = power(b, 1, n, p); y[0] = 0; out = np.zeros_like(A); q = np.zeros(n, np.int64); q[0] = 1
    for i in range(n): out = (out + np.outer(q, A[i])) % p; q = np.array([int((q[:k+1] * y[k::-1]).sum() % p) for k in range(n)])
    return out if axis == 0 else out.T

if __name__ == "__main__":
    for b, p, k in ((2,3,8), (2,5,8), (2,7,7), (2,11,7), (3,5,6), (3,7,6), (4,5,5), (4,7,5), (5,3,5), (6,7,4), (7,5,4), (8,3,3)):
        B = basis(b, p, k); L, _ = series(b, p, k + 2)
        assert set(B) == {('P', a, c) for a in range(k + 1) for c in range(k)}
        for (_, a, c), F in B.items():
            want = {('P', a, c): 1}
            for i in range(a + 1):
                for j in range(c + 1):
                    v = int(-L[a-i, c-j]) % p
                    if v: want['R', i, j] = v
            assert want == F
        print("b =", b, "p =", p, "depth", k, ": 2 +", len(B), "= k^2+k+2 =", k*k + k + 2, "functions, all given by the series: True")
    for b, p in ((2,3), (2,5), (3,5), (5,3), (4,7)):
        # functional equations, cleared of denominators: 1 + k(s) lam(s^b,t) = lam(s^b,t) mu(s,t)  and  1 + k(t) mu(s,t^b) = mu(s,t^b) lam(s,t)
        n = 14; L, _ = series(b, p, n); one = np.zeros((n, n), np.int64); one[0, 0] = 1
        Lb = substitute(L, b, 0, p); K = xkappa(b, 0, n, p); Lx = np.zeros_like(L); Lx[:-1] = Lb[1:]                    # lam(s^b,t)/x
        kl = mul(np.pad(K[:, None], ((0, 0), (0, n - 1))), Lx, p); rhs = (one + kl) % p                                   # = lam(s^b,t) mu(s,t)
        d = np.zeros((n, n), np.int64); d[:-1] = rhs[1:]; mu = mul(d, inv(np.where(np.arange(n)[:, None] < n - 1, Lx, 0) % p, p), p)   # mu, correct to order n-2 in x
        assert not rhs[0].any() and not mu[:n-2, 0].any()
        Mb = substitute(mu, b, 1, p); My = np.zeros_like(mu); My[:, :-1] = Mb[:, 1:]; kt = mul(np.pad(K[None, :], ((0, n - 1), (0, 0))), My, p); r = (one + kt) % p; assert (r[:n-2] == mul(Mb, L, p)[:n-2])[:, :n-2].all()
    print("both functional equations hold for (b,p) = (2,3), (2,5), (3,5), (5,3), (4,7), to order 12: True")
    p = 10007; L, _ = series(2, p, 12); h = power(-1, 2, 12, p); assert all(int(L[k+1, 0]) == -int(h[k]) % p for k in range(11)); print("b = 2, edge t = 1: lambda = -x/sqrt(1+x): True")
    for b, p, want in ((3,2,4), (4,3,4), (6,5,4), (3,3,6), (4,2,6), (5,5,6), (2,2,8), (6,2,8), (10,2,8)): n = 2 + len(basis(b, p, 5)); print("b =", b, "p =", p, ": stops at", n); assert n == want
    print("ALL CHECKS PASSED")
