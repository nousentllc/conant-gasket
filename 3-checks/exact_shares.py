"""The shares for (b,m) = (6,8), (10,8), (14,8) and (2,16) as exact fractions.  Needs numpy and scipy.
Run: python3 exact_shares.py [--m16]      (--m16 adds (2,16): about two minutes)

Method.  As in the proof of the 17/40 theorem, z at a random deep cell has the law of a walk u -> u M_d started from the
functional z = X^2Y^2P, read on the blank page.  States that behave alike are merged (partition refinement, exact), which
leaves a small Markov chain.  Its long-run weights solve an integer linear system.  The solution is found to thousands of
binary digits by refinement with exact integer residuals, turned into fractions, and the fraction is then confirmed
modulo primes that were not used to find it.
"""
import sys
from fractions import Fraction as Fr
import numpy as np
from scipy.linalg import lu_factor, lu_solve
from verify_classification import system

def walk(b, q, K):
    """states and children of the walk modulo q, value of z on the blank page"""
    Ms, leak = system(b, q, K); assert leak == 0
    n = K + 1; D = [Ms[k] for k in sorted(Ms)]; w = np.random.default_rng(5).integers(1, 2 ** 61, 2 * n * n, dtype=np.uint64) | np.uint64(1)
    key = lambda A: (A.astype(np.uint64) * w).sum(1)
    u = np.zeros((1, 2 * n * n), np.int64); u[0, 2 * n + 2] = 1; known = key(u); ks = [known]; val = [(u[:, 0] + u[:, n * n]) % q]; fr = u; kids = []
    while len(fr):
        Ts = [fr @ X % q for X in D]; kk = [key(T) for T in Ts]; kids.append(np.stack(kk, 1)); k, i = np.unique(np.concatenate(kk), return_index=True)
        new = ~np.isin(k, known, assume_unique=True); fr = np.concatenate(Ts)[i][new]; k = k[new]; known = np.union1d(known, k)
        if len(k): ks.append(k); val.append((fr[:, 0] + fr[:, n * n]) % q)
    ks = np.concatenate(ks); o = np.argsort(ks); return o[np.searchsorted(ks[o], np.concatenate(kids).ravel())].reshape(-1, len(D)), np.concatenate(val)

def merge(ch, lab):
    """coarsest partition finer than lab that is a Markov chain; returns the class of each state and one child row per class"""
    while True:
        _, new = np.unique(np.concatenate([lab[:, None], np.sort(lab[ch], 1)], 1), axis=0, return_inverse=True); new = new.ravel()
        if new.max() == lab.max(): break
        lab = new
    _, first = np.unique(lab, return_index=True); return lab, lab[ch[first]]

def exact_share(b, m, K):
    q = m // 4; ch, val = walk(b, q, K); cls0 = np.where(val % 2 == 1, 1, np.where(val == 0, 0, 2)); lab, kid = merge(ch, cls0.astype(int)); C = len(kid); d = kid.shape[1]
    zero = np.zeros(C, bool); zero[lab[cls0 == 0]] = True
    def reach(i):
        s = {i}; st = [i]
        while st:
            for c in set(kid[st.pop()].tolist()):
                if c not in s: s.add(c); st.append(c)
        return s
    far = int(lab[0]); g = np.random.default_rng(1)
    for _ in range(5000): far = int(kid[far][g.integers(d)])
    rec = sorted(reach(far)); back = [[] for _ in range(C)]                                      # the recurrent class: everything reachable from it leads back
    for i in rec:
        for c in kid[i]: back[c].append(i)
    s = {far}; st = [far]
    while st:
        for i in back[st.pop()]:
            if i not in s: s.add(i); st.append(i)
    assert s == set(rec) and set(rec) <= reach(int(lab[0])); pos = -np.ones(C, int); pos[rec] = range(len(rec)); N = len(rec)
    A = np.zeros((N, N), np.int64); np.add.at(A, (pos[kid[rec]].ravel(), np.repeat(np.arange(N), d)), 1); A[np.arange(N), np.arange(N)] -= d; A[-1] = 1; rhs = np.zeros(N, np.int64); rhs[-1] = 1
    LU = lu_factor(A.astype(float)); z = zero[rec]; S = 24; bits = 0; acc = 0; r = rhs.copy(); need = 2 * int(N * np.log2(2 * d)) + 200
    while bits < need:                                                                            # x = sum of dx 2^(-S i); the residual stays a small integer vector
        dx = np.rint(lu_solve(LU, r.astype(float)) * 2 ** S).astype(np.int64); r = (r << S) - A @ dx; assert np.abs(r).max() < 2 ** 31; acc = (acc << S) + int(dx[z].sum()); bits += S
        if bits % (S * 40) == 0 or bits >= need:
            f = simplest(acc, bits)
            if f is not None: break
    else: raise SystemExit("not found")
    return len(ch), C, N, f, A, z, rhs, bits

def simplest(a, bits):
    """fraction with small denominator equal to a/2^bits up to rounding, or None"""
    p0, q0, p1, q1, x, y = 0, 1, 1, 0, a, 1 << bits
    while y:
        t = x // y; p0, q0, p1, q1, x, y = p1, q1, t * p1 + p0, t * q1 + q0, y, x - t * y
        if q1.bit_length() * 2 > bits - 60: return None
        if abs(a * q1 - (p1 << bits)) < q1 << 30: return Fr(p1, q1)
    return Fr(p1, q1)

def confirm(A, z, rhs, f, p):
    """solve the same system modulo a prime p and compare"""
    M = np.concatenate([A % p, rhs[:, None] % p], 1); N = len(A)
    for c in range(N):
        r = c + int(np.flatnonzero(M[c:, c])[0])
        if r != c: M[[c, r]] = M[[r, c]]
        M[c, c:] = M[c, c:] * pow(int(M[c, c]), -1, p) % p; rows = np.flatnonzero(M[:, c]); rows = rows[rows != c]
        M[rows, c:] = (M[rows, c:] - M[rows, c][:, None] * M[c, c:]) % p
    return int(M[z, -1].sum() % p) == f.numerator * pow(f.denominator, -1, p) % p

def small_factors(n, top=10 ** 5):
    out = {}; t = 2
    while t < top:
        while n % t == 0: out[t] = out.get(t, 0) + 1; n //= t
        t += 1 + (t > 2)
    return out, n

if __name__ == "__main__":
    jobs = [(2, 8, 2), (6, 8, 2), (10, 8, 2), (14, 8, 2)] + ([(2, 16, 3)] if "--m16" in sys.argv else [])
    for b, m, K in jobs:
        n0, C, N, f, A, z, rhs, bits = exact_share(b, m, K); ok = all(confirm(A, z, rhs, f, p) for p in ((2 ** 31 - 1, 2147483629) if N < 1500 else (2147483629,)))
        s = str(f.denominator); fac, rest = small_factors(f.denominator)
        print(f"b = {b}, m = {m}: {n0} states, {C} after merging, {N} recurrent; share = {float(f):.15f}; reduced denominator has {len(s)} digits" + (f": {f}" if len(s) < 6 else "") + f"; confirmed modulo a new prime: {ok}")
        print("    small prime factors of the denominator:", fac, "| what is left has", len(str(rest)), "digits"); assert ok and ((b, m) != (2, 8) or f == Fr(17, 40))
        if len(s) >= 6: open(f"expected-output/share_{b}_{m}.txt", "w").write(f"share of the white part for b={b}, m={m}\nnumerator\n{f.numerator}\ndenominator\n{f.denominator}\n")
    print("ALL CHECKS PASSED")
