"""The order of the cuts (Section "The order of the cuts"). Python 3.10+, standard library only. A few seconds.
1. The model against rays drawn one after the other, for three orders of drawing; and in the plane
   "directions take turns" drawn ray by ray against the rule with b = 4, also drawn ray by ray.
2. The clearing addresses of the proof, applied to every sum of order at most 2.
3. Every fixed order in dimensions 3 and 4, and three in dimension 5: is any cell ever white for good?"""
from collections import defaultdict
from itertools import permutations, product

def pen(order, m):
    """Literal drawing. Each stage halves all gaps in one direction; a ray adds up the colours it crosses."""
    W = H = 1; v = {(0, 0): 1}; h = {(0, 0): 1}; out = []
    for s in order:
        new = {}
        if s == 'V':
            v = {(2*x, y): c for (x, y), c in v.items()}
            h = {(2*x + a, y): c for (x, y), c in h.items() for a in (0, 1)}; W *= 2
            for x in range(1, W, 2):
                ink = 0
                for y in range(H): ink = (ink + h.get((x, y), 0)) % m; new[x, y] = ink
            v.update(new)
        else:
            h = {(x, 2*y): c for (x, y), c in h.items()}
            v = {(x, 2*y + a): c for (x, y), c in v.items() for a in (0, 1)}; H *= 2
            for y in range(1, H, 2):
                ink = 0
                for x in range(W): ink = (ink + v.get((x, y), 0)) % m; new[x, y] = ink
            h.update(new)
        out.append(new)
    return out

def model(order, m):
    """F1 is read by vertical cuts, F2 by horizontal ones; the cut adds (X+e)F to the other field."""
    F = [{(0, 0): 1}, {(0, 0): 1}]; W = H = 1; out = []
    for s in order:
        j = 0 if s == 'V' else 1; S = F[j]; out.append(S); A = {}
        lines = range(H) if j == 0 else range(W)
        for t in lines:
            run = 0
            for u in range(W if j == 0 else H):
                p = (u, t) if j == 0 else (t, u)
                for e in (0, 1):
                    A[(2*u + e, t) if j == 0 else (t, 2*u + e)] = run + e*S[p]
                run += S[p]
        G = [{((2*x + e, y) if j == 0 else (x, 2*y + e)): c for (x, y), c in f.items() for e in (0, 1)} for f in F]
        G[1 - j] = {p: (c + A[p]) % m for p, c in G[1 - j].items()}; F = G
        if j == 0: W *= 2
        else: H *= 2
    return out

n = 0
for order in ('VH'*5, 'VHHV'*2 + 'VH', 'VVH'*3):
    for m in (2, 5, 8):
        for s, a, b in zip(order, pen(order, m), model(order, m)):
            for (x, y), c in a.items():
                assert c == b[(x//2, y) if s == 'V' else (x, y//2)] % m; n += 1
print(f'1. model against drawn rays: {n} pieces, no mismatch')

def page(order, m):
    """all segments on the final grid"""
    W = H = 1; v = {(0, 0): 1}; h = {(0, 0): 1}
    for s, new in zip(order, pen(order, m)):
        if s == 'V': v = {(2*x, y): c for (x, y), c in v.items()}; h = {(2*x + a, y): c for (x, y), c in h.items() for a in (0, 1)}; W *= 2; v.update(new)
        else: h = {(x, 2*y): c for (x, y), c in h.items()}; v = {(x, 2*y + a): c for (x, y), c in v.items() for a in (0, 1)}; H *= 2; h.update(new)
    return v, h
def quarters(m, levels):
    """gaps cut into four, horizontals first, from the page after the first vertical ray"""
    W, H = 2, 1; v = {(0, 0): 1, (1, 0): 1}; h = {(0, 0): 1, (1, 0): 1}
    for _ in range(levels):
        h = {(x, 4*y): c for (x, y), c in h.items()}; v = {(x, 4*y + a): c for (x, y), c in v.items() for a in range(4)}; H *= 4
        new = {}
        for y in range(H):
            if y % 4:
                ink = 0
                for x in range(W): ink = (ink + v.get((x, y), 0)) % m; new[x, y] = ink
        h.update(new); v = {(4*x, y): c for (x, y), c in v.items()}; h = {(4*x + a, y): c for (x, y), c in h.items() for a in range(4)}; W *= 4
        new = {}
        for x in range(W):
            if x % 4:
                ink = 0
                for y in range(H): ink = (ink + h.get((x, y), 0)) % m; new[x, y] = ink
        v.update(new)
    return v, h
for m in (2, 3, 8): assert page('V' + 'HHVV'*2, m) == quarters(m, 2)
print('   V HH VV HH VV is the rule with b = 4 after the first ray: same page for 2, 3 and 8 colours')

COPY = [[[0], [], [1]], [[0], [0], [1]]]               # order r of a copied field after digit e
PUSH = [[[1], [1], [2]], [[0, 1], [], [1, 2]]]         # order r of (X+e)F after digit e
def step(D, state, j, e):
    """state: set of (field, orders) with odd sums"""
    new = defaultdict(int)
    for f in range(D):
        for o in product(range(3), repeat=D):
            t = 0
            for r in COPY[e][o[j]]: t ^= (f, o[:j] + (r,) + o[j+1:]) in state
            if f == (j + 1) % D:
                for r in PUSH[e][o[j]]: t ^= (j, o[:j] + (r,) + o[j+1:]) in state
            if t: new[f, o] = 1
    return set(new)
def clears(D, period, digits):
    for f in range(D):
        for o in product(range(3), repeat=D):
            s = {(f, o)}
            for k, e in enumerate(digits): s = step(D, s, period[k % len(period)], e)
            if s: return False
    return True
two = [int(c) for c in '00001010000']
three = [int(c) for c in '000010110100100011100101110']
print('2. plane, directions take turns, 11 cuts:', clears(2, (0, 1, 1, 0), two))
print('   space, 123 and 132 in turn, 27 cuts:', clears(3, (0, 1, 2, 0, 2, 1), three))
assert clears(2, (0, 1, 1, 0), two) and clears(3, (0, 1, 2, 0, 2, 1), three)

def ever_white(D, order):
    """Cut the axes in the given order, over and over; axis j reads field j and feeds field j+1. Two colours."""
    n = 1 << D; low = [sum(1 << i for i in range(n) if not i >> j & 1) for j in range(D)]
    start = (0, (1,)*D); ix = {start: 0}; st = [start]; ch = []; i = 0
    while i < len(st):
        k, x = st[i]; j = order[k]; s = 1 << j; M = low[j]; row = []
        for e in (0, 1):
            a, b = x[j] & M, (x[j] >> s) & M
            y = [(v & M) | (((v & M) << s) if e else 0) for v in x]
            y[(j + 1) % D] ^= ((a if e else 0) ^ b) | ((0 if e else b) << s)
            t = ((k + 1) % D, tuple(y))
            if t not in ix: ix[t] = len(st); st.append(t)
            row.append(ix[t])
        ch.append(row); i += 1
    dark = [not x[order[k]] & 1 for k, x in st]
    while True:
        new = [dark[i] and dark[ch[i][0]] and dark[ch[i][1]] for i in range(len(st))]
        if new == dark: break
        dark = new
    return sum(1 for k, _ in st if k == 0), sum(1 for i, (k, _) in enumerate(st) if k == 0 and dark[i])
print('3. order of the axes: cells that differ, white for good')
for D in (3, 4):
    for p in permutations(range(1, D)):
        o = (0,) + p; a, b = ever_white(D, o); good = o == tuple(range(D))
        print('  ', ''.join(str(x + 1) for x in o), a, b); assert (b > 0) == good
for o in ((0, 2, 1, 3, 4), (0, 4, 3, 2, 1), (0, 2, 4, 1, 3)):
    a, b = ever_white(5, o); print('  ', ''.join(str(x + 1) for x in o), a, b); assert b == 0
