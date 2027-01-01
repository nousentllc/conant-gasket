"""Wirings of three fields, two colours: two different models, and Gemini's graph criterion (thread W3-A).  Python 3.10+, standard library.
Model A (our companion paper): the cut across axis j draws F_j and adds (X_j+e)F_j to every field l with g[j][l]=1.
Model B (Gemini): the cut across axis j draws S_j = sum of the F_l with g[j][l]=1 and adds (X_j+e)S_j to F_j."""
import itertools, collections
def run(g, model, D=3):
    n = D << D; idx = lambda f, s: f*(1 << D)+s                         # sum of field f over strict prefixes along the axes in s, modulo 2
    def cut(j, e):
        # a repeated field: X_j^1 of it is 2X+e -> 0 + e*F (mod 2); a field times the digit: X_j^1 -> X F (first) + 0
        rows = []
        for f in range(D):
            for s in range(1 << D):
                r = collections.Counter(); src = [j] if model == 'A' and g[j][f] else [l for l in range(D) if g[j][l]] if model == 'B' and f == j else []
                # child field = F_f + X_j S + e S
                if not s >> j & 1:
                    r[idx(f, s)] += 1
                    for l in src: r[idx(l, s | 1 << j)] += 1; r[idx(l, s)] += e
                else:
                    t = s & ~(1 << j)
                    # strict prefix sum over children at digit e: full blocks give sum(2F + 2XS + S) = X S; own block gives, for e=1, the digit-0 child F + X S
                    if e: r[idx(f, t)] += 1
                    for l in src: r[idx(l, s)] += 1 + e
                rows.append(sum(1 << k for k, v in r.items() if v % 2))
        return rows
    C = {(j, e): cut(j, e) for j in range(D) for e in (0, 1)}; app = lambda M, x: sum((bin(r & x).count('1') & 1) << k for k, r in enumerate(M))
    draws = [idx(j, 0) for j in range(D)] ; start = sum(1 << idx(f, 0) for f in range(D)); seen = {(0, start): 0}; st = [(0, start)]; ch = []; em = []
    for ph, x in st:
        em.append((x >> idx(ph, 0) & 1) if model == 'A' else sum(x >> idx(l, 0) & 1 for l in range(D) if g[ph][l]) % 2); c = []
        for e in (0, 1):
            y = ((ph+1) % D, app(C[ph, e], x))
            if y not in seen: seen[y] = len(st); st.append(y)
            c.append(seen[y])
        ch.append(c)
    N = len(st); S = {i for i in range(N) if not em[i]}
    while True:
        T = {i for i in S if all(c in S for c in ch[i])}
        if len(T) == len(S): break
        S = T
    if not S: return 'never'
    R = set(S); pred = collections.defaultdict(list)
    for i, c in enumerate(ch):
        for y in c: pred[y].append(i)
    q = list(S)
    while q:
        for p in pred[q.pop()]:
            if p not in R: R.add(p); q.append(p)
    return 'fills' if len(R) == N else 'both'
def gemini(g, F=(1, 1, 1)):
    """edges l -> j iff g[j][l]; active = reachable from the j with (gF)_j odd"""
    V = {j for j in range(3) if sum(g[j][l]*F[l] for l in range(3)) % 2}
    while True:
        n = V | {j for j in range(3) for l in V if g[j][l]}
        if n == V: break
        V = n
    good = lambda a, b: g[a][b] and g[b][a] and not (g[a][a] and g[b][b])
    if not V: return 'fills'
    if len(V) == 1: return 'never'
    if len(V) == 2: return 'fills' if good(*V) else 'never'
    reach = {l: {l} for l in V}
    for _ in range(3):
        for l in V: reach[l] |= {j for j in V for k in reach[l] if g[j][k]}
    if all(len(reach[l]) == 3 for l in V):
        fwd = g[1][0] and g[2][1] and g[0][2]
        return 'fills' if any(good(a, b) for a, b in ((0, 1), (0, 2), (1, 2))) or (fwd and sum(map(sum, g)) < 9) else 'never'
    for c in range(3):
        a, b = [x for x in range(3) if x != c]
        if good(a, b) and not g[a][c] and not g[b][c] and (g[c][a] or g[c][b]): return 'both' if g[c][c] else 'fills'
    return 'never'
W = [[list(r[:3]), list(r[3:6]), list(r[6:])] for r in itertools.product((0, 1), repeat=9)]
A = [run(g, 'A') for g in W]; B = [run(g, 'B') for g in W]; tr = lambda g: [list(c) for c in zip(*g)]
print('A (ours):  ', collections.Counter(A)); print('B (Gemini):', collections.Counter(B)); print('criterion against B: errors', sum(gemini(g) != b for g, b in zip(W, B)), 'of 512')
at = {str(g): a for g, a in zip(W, A)}; print('criterion against A, edges as in A: errors', sum(gemini(tr(g)) != a for g, a in zip(W, A)))
def ours(g):
    """criterion for model A; arrows j -> l iff g[j][l] = 1"""
    n = range(3)
    if any(sum(v) % 2 and all(sum(g[j][l]*v[l] for l in n) % 2 == 0 for j in n) for v in itertools.product((0, 1), repeat=3)): return 'never'     # an odd set of fields that every cut feeds evenly: its sum stays odd
    good = lambda a, b: g[a][b] and g[b][a] and not (g[a][a] and g[b][b]); reach = [{j} for j in n]
    for _ in n: reach = [{l for k in r for l in n if g[k][l]} | r for r in reach]
    if all(len(r) == 3 for r in reach): return 'fills' if (good(0, 1) or good(0, 2) or good(1, 2) or (g[0][1] and g[1][2] and g[2][0])) and sum(map(sum, g)) < 9 else 'never'
    for c in n:
        a, b = [x for x in n if x != c]
        if good(a, b) and not g[c][a] and not g[c][b] and (g[a][c] or g[b][c]): return 'both' if g[c][c] else 'fills'
    return 'never'
print('our criterion against A: errors', sum(ours(g) != a for g, a in zip(W, A)), 'of 512')
X = collections.Counter((a, b) for a, b in zip(A, B)); print('same wiring in both models (A, B):', dict(X))
Y = collections.Counter((a, run(tr(g), 'B')) for a, g in zip(A, W)); print('A against B with the arrows reversed:', dict(Y))
