"""The short proof of Theorem 8.4 and Corollary 8.6, followed literally for b = 2, 6, 10, 14.  Python 3.10+, numpy.
Uses the matrices of verify_unequal_proof.py, which compares them with drawn rays."""
import io, contextlib
from math import comb
import numpy as np
with contextlib.redirect_stdout(io.StringIO()): from verify_unequal_proof import Cuts
s = [(1,0), (1,1), (1,0), (0,1), (0,0), (1,0), (0,0), (0,0)]; Z = [(0, 0)]; start = [(0, 1)] + s + s
seven = list(zip(map(int, '0001001'), map(int, '0101111'))); last = seven + Z*2 + seven
tally = [('P',0,0), ('R',0,0), ('P',1,0), ('P',0,1), ('R',0,1), ('P',1,1)]
def unit(K, a, N):                                                                  # the sums that go with binom(p,a) in the top row
    v = np.zeros(len(N), object)
    for g in [('P', a, 0), ('R', a, 0), ('R', a-1, 0)]:
        if g in N: v[N[g]] = 1
    return v
for b in (2, 6, 10, 14, 18, 22):                                                    # modulo 4, orders <= 2
    K = Cuts(b, b, 2, 2); N = {g: i for i, g in enumerate(K.names())}; M = K.word(start, 4); z = N['P', 2, 2]
    one = M.dot(unit(K, 1, N)) % 4; assert [i for i in range(len(N)) if one[i] % 2] == [z]
    assert not (M.dot(unit(K, 2, N)) % 4).any() and not (M.dot(unit(K, 3, N)) % 4).any()
    K3 = Cuts(b, b, 3, 3)                                                           # closed modulo 4: orders 3 come only with multiples of 4
    for e in range(min(b, 4)):
        for f in range(min(b, 4)):
            A = K3.mat(e, f); nm = K3.names()
            assert not any(A[i, j] % 4 for i, (F, x, y) in enumerate(nm) if max(x, y) <= 2 for j, (G, x2, y2) in enumerate(nm) if max(x2, y2) == 3)
print('modulo 4: alpha_1 odd, alpha_2 = alpha_3 = 0 for b = 2, 6, ..., 22; orders <= 2 are closed')
for b, top in ((2, 8), (6, 5), (10, 5), (14, 5)):
    for k in range(3, top+1):
        r = k-2; K = Cuts(b, b, k+1, k+1); N = {g: i for i, g in enumerate(K.names())}; z = N['P', 2, 2]; mod = 2**k
        rounds = start + (s + Z*k)*r; M = K.word(rounds, mod); al = [int(M[z].dot(unit(K, a, N)) % mod) for a in range(k+2)]; al[0] = int(M[z].dot(unit(K, 0, N)) % mod)
        for a in range(2, k+2): assert al[a] % min(2**max(comb(a, 2)-2, 0), mod) == 0
        f = lambda p: sum(al[a]*comb(p, a) for a in range(k+2)) % 2**r
        assert sorted(f(p) for p in range(2**r)) == list(range(2**r))               # a bijection
        def end(p, word):
            v = np.zeros(len(N), object)
            for a in range(k+2): v[N['P', a, 0]] = comb(p, a); v[N['R', a, 0]] = comb(p+1, a+1)
            return K.word(word, mod).dot(v) % mod
        p = next(p for p in range(2**r) if f(p) == 0); v = end(p, rounds + last); assert not any(v[N[g]] for g in tally)
        p2 = next(p for p in range(2**r) if f(p) == 2**(r-1))                       # Corollary 8.6
        w = end(p2, start + (s + Z*k)*(r-1)); assert not any(x % 2**(r-1) for x in w)
        v = end(p2, start + (s + Z*k)*(r-1) + last); assert not any(v[N[g]] % 2**(k-1) for g in tally); assert int(end(p2, rounds)[z]) % 2**r == 2**(r-1)
    print(f'b = {b}: f is a bijection, a bubble for 2^k colours in column p with f(p) = 0, k = 3..{top}; and one for 2^(k-1) that holds none for 2^k')
