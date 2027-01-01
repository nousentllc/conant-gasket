"""How fragile is the fate of a point? b=2, eight colours. Python 3.10+, numpy. A few seconds.
A point is a sequence of binary digits, one per cut. Flip each digit with probability eps.
A finite chain on pairs of cells gives the chance that one point ends white and the other does not."""
import numpy as np
A = {0: [[1,0,0],[0,0,0],[0,1,0]], 1: [[1,0,0],[1,0,0],[0,1,0]]}
B = {0: [[0,1,0],[0,1,0],[0,0,1]], 1: [[1,1,0],[0,0,0],[0,1,1]]}
A = {e: np.array(v) for e, v in A.items()}; B = {e: np.array(v) for e, v in B.items()}
def cut(X, j, e):
    Y = np.stack([A[e] @ x if j == 0 else x @ A[e].T for x in X])
    Y[1-j] += B[e] @ X[j] if j == 0 else X[j] @ B[e].T
    return Y % 2
X0 = np.zeros((2, 3, 3), int); X0[:, 0, 0] = 1
key = lambda j, X: (j, X.tobytes())
ix = {key(0, X0): 0}; st = [(0, X0)]; ch = []; i = 0
while i < len(st):
    j, X = st[i]; r = []
    for e in (0, 1):
        Y = cut(X, j, e); k = key(1-j, Y)
        if k not in ix: ix[k] = len(st); st.append((1-j, Y))
        r.append(ix[k])
    ch.append(r); i += 1
ch = np.array(ch); N = len(st)
# settled cells: from every descendant the start of the closed class can be reached again
def closed(i):
    seen = {i}; q = [i]
    while q:
        for y in ch[q.pop()]:
            if y not in seen: seen.add(y); q.append(y)
        if len(seen) > 4: return None
    return seen
fate = np.zeros(N, int)
for i in range(N):
    c = closed(i)
    if c and len(c) == 2: fate[i] = 1 if any(not st[k][1].any() for k in c) else 2
label = fate.copy()
while True:
    T = {}; new = np.array([fate[i] if fate[i] else 3 + T.setdefault((label[ch[i][0]], label[ch[i][1]]), len(T)) for i in range(N)])
    if len(set(new)) == len(set(label)): break
    label = new
names = {v: k for k, v in enumerate(sorted(set(label)))}; q = np.array([names[x] for x in label]); K = len(names)
c2 = np.zeros((K, 2), int); f = np.zeros(K, int); c2[q] = q[ch]; f[q] = fate; r = q[0]
print('states', N, 'kinds', K)
F = (f[:, None] != f[None, :]).astype(float); fix = (f[:, None] > 0) & (f[None, :] > 0); a, b = c2.T
def disagree(eps):
    Z = np.where(fix, F, 0)
    for _ in range(8000):
        S = .5*((1-eps)*(Z[np.ix_(a, a)] + Z[np.ix_(b, b)]) + eps*(Z[np.ix_(a, b)] + Z[np.ix_(b, a)])); S = np.where(fix, F, S)
        if abs(S - Z).max() < 1e-16: break
        Z = S
    return S
for eps, claim in ((.5, 391/800), (1., 11/20)):
    x = disagree(eps)[r, r]; print(f'eps={eps}: {x:.12f}  claimed {claim}'); assert abs(x - claim) < 1e-11
print('eps=0.01:', disagree(.01)[r, r])
D0 = disagree(0.); cur = np.zeros(K); cur[r] = 1; total = 0
want = [11/30, 13/30, 7/16, 13/30, 13/30, 11/24]
for k in range(4000):
    inf = float(cur @ D0[c2[:, 0], c2[:, 1]]); total += inf
    if k < 6: print(f'digit {k+1} flipped alone: {inf:.10f}'); assert abs(inf - want[k]) < 1e-10
    nx = np.zeros(K); np.add.at(nx, c2[:, 0], cur/2); np.add.at(nx, c2[:, 1], cur/2); nx[f > 0] = 0; cur = nx
print(f'sum over all digits (slope at 0): {total:.10f}  claimed {5903/240:.10f}'); assert abs(total - 5903/240) < 1e-8
