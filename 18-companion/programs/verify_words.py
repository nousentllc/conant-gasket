"""The two-word model of folder 18-observation: unordered types and ranks in dimensions 4 to 7. Python 3.10+, numpy.
State: two D-bit words x, y. Colour read: x[0]+parity(y). New x: x[1:]+colour. New y: (y[0],0,...,0) in one half, y[1:]+x[0] in the other.
Type counts for D = 4, 5 are compared with the grid machine. Ranks are modulo a prime, so they are lower bounds. D = 7 takes about an hour."""
import sys
import numpy as np
P = 2**20 - 3; rng = np.random.default_rng(3)
def model(D):
    s = ((1,)*D, (0,)*D); ix = {s: 0}; st = [s]; ch = []; em = []; i = 0
    while i < len(st):
        x, y = st[i]; o = (x[0] + sum(y)) % 2; em.append(o); r = []; nx = x[1:] + (o,)
        for t in ((nx, (y[0],) + (0,)*(D-1)), (nx, y[1:] + (x[0],))):
            if t not in ix: ix[t] = len(st); st.append(t)
            r.append(ix[t])
        ch.append(r); i += 1
    lab = em[:]
    while True:
        T = {}; new = [T.setdefault((em[i],) + tuple(sorted((lab[a], lab[b]))), len(T)) for i, (a, b) in enumerate(ch)]
        if len(T) == len(set(lab)): break
        lab = new
    n = len(T); E = np.zeros(n, int); C = np.zeros((n, 2), int)
    for i, a in enumerate(new): E[a] = em[i]; C[a] = new[ch[i][0]], new[ch[i][1]]
    return len(st), E, C, new[ix[((0,)*D, (0,)*D)]]
def echelon(M, reduce=False):
    """row echelon form modulo P in blocks"""
    M = M % P; r = 0; m, n = M.shape; piv = []; c = 0; W = 64
    while c < n and r < m:
        # factor a panel of columns, then update the rest with one matrix product
        e = min(c + W, n); A = M[r:, c:e].copy(); L = np.eye(0); ops = np.concatenate([A, np.zeros((m-r, W), dtype=np.int64)], 1); k = 0; order = np.arange(m-r); w = e - c
        for j in range(w):
            nz = np.flatnonzero(ops[k:, j])
            if not len(nz): continue
            p = k + nz[0]
            if p != k: ops[[k, p]] = ops[[p, k]]; order[[k, p]] = order[[p, k]]
            inv = pow(int(ops[k, j]), -1, P); f = ops[k+1:, j]*inv % P; i = np.flatnonzero(f)
            ops[k+1+i, w+k] = 0; ops[k+1+i] = (ops[k+1+i] - f[i][:, None]*ops[k]) % P; ops[k+1+i, w+k] = (-f[i]) % P
            piv.append(c+j); k += 1
            if k == m - r: break
        B = M[r:][order]; T = ops[:, w:w+k]           # row i = B_i + sum_j T_ij B_j(original pivot rows), triangular
        if k:
            U = np.eye(k, dtype=np.int64); U += np.tril(T[:k], -1); top = B[:k, e:]
            res = (U.astype(float) @ top.astype(float) % P).astype(np.int64)
            low = (B[k:, e:] + (T[k:].astype(float) @ top.astype(float) % P).astype(np.int64)) % P
            M[r:r+k, e:] = res; M[r+k:, e:] = low; M[r:, c:e] = ops[:, :w]
        r += k; c = e
    return M[:r]
rank = lambda M: len(echelon(M))
def mix(B, m): return (rng.integers(P, size=(m, len(B))).astype(float) @ B.astype(float) % P).astype(np.int64)
if __name__ == '__main__':
    for D in [int(a) for a in sys.argv[1:]] or (4, 5, 6):
        N, E, C, S = model(D); n = len(E); print(f'D={D}: {N} two-word states, {n} unordered types', flush=True); m = n + 6
        B = np.stack([E == 0, E == 1]).astype(np.int64); L = 1; ind = np.zeros((1, n), dtype=np.int64); ind[0, S] = 1
        while L < 3*D + 1:
            prev = B; G = (B[:, C[:, 0]] + B[:, C[:, 1]]) % P; B = echelon(np.concatenate([G*(E == 0), G*(E == 1)])); L += 1
            if L in (2*D, 2*D + 1):
                X, Y, Z = (mix(B, m) for _ in range(3)); two = X*Y % P; three = two*Z % P; U, V = mix(prev, m), mix(prev, m); e = rng.integers(1, P, size=(m, 2)); a, b = C.T
                opp = (U[:, a]*V[:, b] + U[:, b]*V[:, a]) % P*e[:, E] % P; r2 = rank(two); ro = rank(opp)
                print(f'   {L} cuts: one path {len(B)}, two {r2}, three {rank(three)}, opposite {ro} (silent share {"" if rank(np.concatenate([opp, ind])) == ro else "not "}determined), two designs together {rank(np.concatenate([two, opp]))}', flush=True)
            if len(B) == len(prev): break
        print(f'   one path, {L} cuts: {len(B)}, short by {n - len(B)}', flush=True)
