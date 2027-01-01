"""Numerical bound behind the remark after Theorem 'one bit': for the types left by the pair reduction, maximise
sum_s max_pi pi(s) over all families of mixtures pi with one common law on two paths. A hidden label carries at most log2 of it.
Floating point (scipy, HiGHS). D = 4..7."""
import contextlib, io, sys
import numpy as np, scipy.sparse as sp
from scipy.optimize import linprog
from verify_round5 import main
def kernel(D):
    with contextlib.redirect_stdout(io.StringIO()): tr, rem, hits, S, U = main(D)
    rem = sorted(rem); ix = {q: j+1 for j, q in enumerate(sorted({q for i in rem for q in hits(i)}))}
    V = np.zeros((len(rem), len(ix)+1)); V[:, 0] = 1
    for a, i in enumerate(rem):
        for q, p in hits(i).items(): V[a, ix[q]] = p/2**40
    a, b = np.triu_indices(V.shape[1]); T = (V[:, a]*V[:, b]).T; T = T[np.abs(T).sum(1) > 0]
    s, vt = np.linalg.svd(T)[1:]; return vt[(s > 1e-10).sum():]
def bound(K):
    k, n = K.shape; nv = n + n*k; obj = np.zeros(nv); obj[:n] = -1; I = []; J = []; X = []
    for s in range(n):
        obj[n+s*k:n+s*k+k] = -K[:, s]; I += range(s*n, s*n+n); J += range(n); X += [-1]*n
        a, b = np.nonzero(np.abs(K.T) > 1e-13); I += list(s*n+a); J += list(n+s*k+b); X += list(-K.T[a, b])
    return -linprog(obj, A_ub=sp.csr_matrix((X, (I, J)), (n*n, nv)), b_ub=np.zeros(n*n), A_eq=np.r_[np.ones(n), np.zeros(nv-n)][None], b_eq=[1],
                    bounds=[(0, None)]*n + [(None, None)]*(nv-n), method='highs').fun
for D in map(int, sys.argv[1:] or '4567'):
    K = kernel(D); c = bound(K); print(f'D={D}: types {K.shape[1]}, invisible directions {K.shape[0]}, c = {c:.6f}, at most {np.log2(c):.4f} bits', flush=True)
