"""Is there a fourth behaviour among periodic orders of the cuts?  Own check of the thread W3-A (follow-up).  Python 3.10+, numpy.
For two colours the sums of order at most 2 along each axis are closed modulo 2 (D 3^D of them).  A cut is one matrix.
If the product of the cuts along SOME address is 0, white boxes fill the cube for every power of two (Theorem 'order of the cuts', proof of (b)).
Here the address is random: multiply until the product is 0.  A schedule is locked if no axis i sees the cuts i+1, i+2, ..., i-1 in this order between two of its own cuts;
then nothing is ever white."""
import itertools, sys, time
import numpy as np
from verify_unequal_powers import coef
def cuts(D):
    N = D*3**D; ix = {(f, a): f*3**D + sum(x*3**i for i, x in enumerate(a)) for f in range(D) for a in itertools.product(range(3), repeat=D)}; out = {}
    for i in range(D):
        for e in (0, 1):
            M = np.zeros((N, N), np.uint8)
            for (f, a), r in ix.items():
                def put(h, u, z):
                    if z % 2:
                        assert u <= 2, 'not closed'; M[r, ix[h, a[:i]+(u,)+a[i+1:]]] ^= 1
                c0, c1 = coef(2, a[i], 0, e), coef(2, a[i], 1, e)
                for u, z in enumerate(c0): put(f, u, z)
                if f == i:                                              # F_i += (X_i + digit) F_{i-1}
                    for u, z in enumerate(c0): put((i-1) % D, u+1, z)
                    for u, z in enumerate(c1): put((i-1) % D, u, z)
            out[i, e] = [np.flatnonzero(M[r]) for r in range(N)]
    return N, out
def locked(s, D):
    L = len(s)
    for t in range(L):
        i = s[t]; want = 1; k = t+1
        while s[k % L] != i:
            if s[k % L] == (i+want) % D: want += 1
            k += 1
        if want == D: return False
    return True
def cyclic(s, D): return all((s[(k+1) % len(s)] - s[k]) % D == 1 for k in range(len(s)))
def canon(s, D, shift): L = len(s); return min(tuple((x+r) % D for x in s[k:]+s[:k]) for r in range(D) for k in range(0, L, shift))
def clears(s, N, C, rng, limit):
    B = np.packbits(np.eye(N, dtype=np.uint8), axis=1); t = 0
    while t < limit:
        for i in s:
            rows = C[i, int(rng.integers(2))]
            Z = np.bitwise_xor.reduceat(B[np.concatenate(rows)], np.r_[0, np.cumsum([len(r) for r in rows])[:-1]], axis=0); Z[[k for k, r in enumerate(rows) if not len(r)]] = 0
            B = Z; t += 1
        if not B.any(): return t
    return None
if __name__ == '__main__':
    rng = np.random.default_rng(1)
    for D, fam, name, shift, limit in [(3, [sum(p, ()) for p in itertools.product(itertools.permutations(range(3)), repeat=2)], 'pairs of orders', 3, 10**6), (3, [sum(p, ()) for p in itertools.product(itertools.permutations(range(3)), repeat=3)], 'triples of orders', 3, 10**6),
                            (3, [sum(p, ()) for p in itertools.product(itertools.permutations(range(3)), repeat=4)], 'quadruples of orders', 3, 10**6), (3, [s for s in itertools.product(range(3), repeat=6) if len(set(s)) == 3], 'six single cuts', 1, 10**6),
                            (4, [sum(p, ()) for p in itertools.product(itertools.permutations(range(4)), repeat=2)], 'pairs of orders', 4, 3*10**5)]:
        N, C = cuts(D); cl = sorted({canon(s, D, shift) for s in fam}); lk = [s for s in cl if locked(s, D)]; cy = [s for s in cl if cyclic(s, D)]; rest = [s for s in cl if s not in lk and s not in cy]; T = []; t0 = time.time(); bad = []
        for s in rest:
            x = clears(s, N, C, rng, limit); (T if x else bad).append(x or s)
        print(f'D={D}, {name}: {len(fam)} schedules, {len(cl)} up to rotation and time shift; natural {len(cy)}, locked {len(lk)}, cleared by a random address {len(T)} (longest {max(T)} cuts), undecided {len(bad)} {bad[:3]}   {time.time()-t0:.0f}s', flush=True)
