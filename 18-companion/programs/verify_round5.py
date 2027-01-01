"""Own check of the proofs in folder 20-observation-r5 (Rank.md, Pair.md, Labels.md), step by step.
Python 3.10+, numpy. Written from the rule, not from the programs in that folder.
Bits are numbered from 0 = head. Tree types are compared exactly; ranks are modulo a prime (full rank is then certain)."""
import sys, collections, itertools
from fractions import Fraction as F
import numpy as np
P = 1048573
def rank(rows):
    piv = {}
    for r in rows:
        r = {k: v % P for k, v in r.items() if v % P}
        while r:
            k = min(r)
            if k not in piv:
                i = pow(r[k], -1, P); piv[k] = {a: b*i % P for a, b in r.items()}; break
            c = r[k]
            for a, b in piv[k].items():
                v = (r.get(a, 0) - c*b) % P
                if v: r[a] = v
                else: r.pop(a, None)
    return len(piv)
def main(D):
    M = 1 << D; m = M >> 1; par = [bin(i).count('1') & 1 for i in range(M)]
    def step(s):
        x, y = s % M, s >> D; o = (x & 1) ^ par[y]; X = (x >> 1) + m*o
        return o, X + M*(y & 1), X + M*((y >> 1) + m*(x & 1))
    seen = {M-1}; fr = [M-1]; G = {}
    while fr:
        s = fr.pop(); G[s] = step(s)
        for c in G[s][1:]:
            if c not in seen: seen.add(c); fr.append(c)
    say = lambda *a: print(f'D={D}:', *a, flush=True)
    # reachability
    assert all(x in seen and x + M in seen for x in range(M)), 'anchors'
    got = set()
    for u in range(1, M, 2):
        s = u
        for _ in range(D): s = G[s][2]
        s = G[s][1]; assert s >> D == 1; got.add(s % M)
    assert got == {x for x in range(M) if (x >> (D-1) & 1) != (x >> (D-2) & 1)}
    say('all anchors reachable; D turns and a reset give exactly the first words whose LAST TWO BITS DIFFER, not all those ending in 0:', got != {x for x in range(m)})
    # types
    c = {s: G[s][0] for s in G}; k = 2
    while True:
        T = {}; n = {s: T.setdefault((o, *sorted((c[a], c[b]))), len(T)) for s, (o, a, b) in G.items()}
        if len(T) == k: break
        c, k = n, len(T)
    c = n; tr = [None]*k
    for key, i in T.items(): tr[i] = key
    # children in the final numbering
    for s, (o, a, b) in G.items(): tr[c[s]] = (o, c[a], c[b])
    reps = [[] for _ in range(k)]
    for s in G: reps[c[s]].append((s % M, s >> D))
    local = {(s % M, c[s]) for s in G}; assert len(G) - len(local) == (D-1)*m and len(local) - k == 2*m
    # joins between registers
    pairs = collections.Counter(); joins = collections.Counter()
    for i in range(k):
        xs = sorted({x for x, _ in reps[i]}); comp = {x: x for x in xs}
        def find(x):
            while comp[x] != x: x = comp[x]
            return x
        for a, b in sorted(itertools.combinations(xs, 2), key=lambda q: (q[0] ^ q[1]).bit_length()):
            pairs[a, b] += 1
            if find(a) != find(b): comp[find(b)] = find(a); joins[(a ^ b).bit_length()] += 1
    assert joins == {1: m, 2: m//2, 3: m//2}, joins
    say('joins by highest differing bit', dict(joins), 'register pairs', sorted(pairs))
    # independence of the laws at one fixed first register, and of all types that emit one
    if D <= 8:
        K = M + 8; rng = np.random.default_rng(1); E = np.array([t[0] for t in tr]); A = np.array([t[1] for t in tr]); B = np.array([t[2] for t in tr])
        R = [rng.integers(0, P, (K, K)).astype(float) for _ in range(2)]; one = rng.integers(0, P, K).astype(float); W = np.tile(one, (k, 1))
        for _ in range(3*D):
            S = np.fmod(W[A] + W[B], P); Z = np.empty_like(W)
            for o in (0, 1): Z[E == o] = np.fmod(S[E == o] @ R[o], P)
            W = np.fmod(Z + one, P)
        by = collections.defaultdict(list)
        for x, i in local: by[x].append(i)
        def nrank(H):
            H = H.astype(np.int64) % P; r = 0
            for j in range(H.shape[1]):
                q = np.flatnonzero(H[r:, j])
                if not len(q): continue
                H[[r, r+q[0]]] = H[[r+q[0], r]]; H[r] = H[r]*pow(int(H[r, j]), -1, P) % P
                w = np.flatnonzero(H[r+1:, j]) + r + 1; H[w] = (H[w] - H[w, j][:, None]*H[r]) % P; r += 1
                if r == len(H): break
            return r
        assert all(nrank(W[v]) == len(v) for v in by.values()); say('laws at a fixed first register are independent, for all', M, 'registers')
    if D > 8: return
    # first hits (time, type) as exact dyadic numbers scaled by 2^40
    Sz = c[0]; memo = {Sz: {}}
    sys.setrecursionlimit(10000)
    def hits(i):
        if i not in memo:
            o, a, b = tr[i]; d = {}
            if o: d[0, i] = 1 << 40
            else:
                for q in (a, b):
                    for (t, u), p in hits(q).items(): assert p % 2 == 0; d[t+1, u] = d.get((t+1, u), 0) + p//2
            memo[i] = d
        return memo[i]
    law = lambda i: {**hits(i), (-1, -1): 1 << 40}
    U = c[M]; assert U == c[1]          # [0,e] = [1,0]
    rem = {i for i in range(k) if tr[i][0] == 0 and tr[tr[i][1]][0] == 0}; start = len(rem)
    reg = {i: max(x for x, _ in reps[i]) for i in rem}
    # time two
    for j in range(2, M >> 2):
        H = [i for i in rem if any(t == 2 for t, _ in hits(i)) and reg[i] >> 2 == j]
        act = 2*j + (0 if j & 1 else 1); rest = [i for i in H if reg[i] >> 1 != act]; grp = [i for i in H if reg[i] >> 1 == act]
        g2 = lambda i: {u: p for (t, u), p in hits(i).items() if t == 2}
        assert rank([g2(i) for i in rest] + [g2(i) for i in grp]) == len(rest) + rank([g2(i) for i in grp])   # no relation touches the rest
        assert len(grp) == sum(reg[i] >> 1 == act for i in rem) and rank([law(i) for i in grp]) == len(grp)
        rem -= set(H)
    for i in rem:
        for x, y in reps[i]: assert x < 8 or len({x >> 1 & 1, x >> 2 & 1, y & 1, y >> 1 & 1}) == 1
    # principle (1): if the rows a linear test sees have independent laws, they all drop out
    def drop(test, allowed=None):
        H = [i for i in rem if test(i)]
        if allowed: assert all(allowed(i) for i in H)
        assert rank([law(i) for i in H]) == len(H), 'dependent'; rem.difference_update(H); return len(H)
    for b in range(1, M >> 3):
        z = c[b + M*(m if b % 2 == 0 else m + m//2)]
        drop(lambda i: (3, z) in hits(i), lambda i: reg[i] >> 1 == 4*b + 3)
        assert not any(reg[i] >> 1 == 4*b + 3 for i in rem)
    for t in range(3, D):
        for b in range(2, M >> t):
            H = [i for i in rem if reg[i] >> t == b]; assert all(reg[i] >> 1 == b << (t-1) for i in H)
            assert all(q >= t for i in H for q, _ in hits(i))
            drop(lambda i: reg[i] >> t == b and any(q == t for q, _ in hits(i)))
    form = lambda x, y: (x < 2 and y % 2 == 0) or x in (6, 7) or any(x - (1 << q) in (0, 1) and y % (1 << (q-1)) == 0 and (q > 1 or y & 1) for q in range(1, D))
    assert all(form(x, y) for i in rem for x, y in reps[i] if x == reg[i])
    n3 = drop(lambda i: any(t == D+2 for t, _ in hits(i)), lambda i: reg[i] >> 1 == 3); assert n3 and not any(reg[i] >> 1 == 3 for i in rem)
    assert max(t for i in rem for t, _ in hits(i)) <= D+1
    drop(lambda i: (D+1, U) in hits(i))
    ext = {i for i in rem if any(x > 2 and x & 1 for x, _ in reps[i]) and not any(x < 2 or (x & (x-1)) == 0 for x, _ in reps[i])}
    for z in {tu for i in ext for tu in hits(i) if tu[1] != U}: drop(lambda i: z in hits(i), lambda i: i in ext)
    assert not ext & rem
    assert len(rem) == 7*2**(D-3) - 1
    say('pair reduction: every deletion holds;', start, 'types with two leading zeros ->', len(rem), '= 7*2^(D-3)-1')
    # what is left: quadratic tests, score, nullity
    p = lambda t: F(2, 2**t)
    def score(u):
        s = F(13)
        for t in range(2, D+1):
            z = u.get(t, 0); s += (13-64*z+48*z*z if t == 3 else 13*(1-z)*(1-z/p(t))) - 13
        for i in range(2, D+1):
            for j in range(i+1, D+1): s += (20 if i < 4 else F(39, 2))*u.get(i, 0)*u.get(j, 0)/p(j)
        return s
    val = {}
    for i in rem:
        u = collections.defaultdict(F)
        for (t, _), q in hits(i).items(): u[t] += F(q, 1 << 40)
        val[i] = score(u)
    assert val.pop(Sz) == 13 and min(val.values()) == -3 and max(val.values()) == 0
    rows = []
    for i in sorted(rem):
        v = [(a, b >> 30) for a, b in law(i).items()]; v = [((str(a),), b) for a, b in v]; v.sort()
        rows.append({(a, b): x*y for (a, x), (b, y) in itertools.combinations_with_replacement(v, 2)})
    names = {q: j for j, q in enumerate(sorted({q for r in rows for q in r}))}; nul = len(rows) - rank([{names[q]: w for q, w in r.items()} for r in rows])
    assert nul == 2**(D-3) - 1; say('score is 13 at silence and in [-3,0] elsewhere on the true types; pair nullity', nul, '= 2^(D-3)-1')
    return tr, rem, hits, Sz, U
if __name__ == '__main__':
    for D in map(int, sys.argv[1:] or '45678'): main(D)
