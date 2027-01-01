"""One random path of any length: the exact rational rank of its laws over the unordered types. Python 3.10+, standard library only.
Under a second. The space spanned by the word laws on ALL states grows with the length; once it stops, it has stopped for good."""
from fractions import Fraction as F
from gasket import machine, types
def reduce(v, red):
    for p, b in red:
        if v[p]: f = v[p]; v = [x - f*y if y else x for x, y in zip(v, b)]
    return v
def add(v, red):
    v = reduce(v, red); p = next((i for i, x in enumerate(v) if x), None)
    if p is None: return False
    red.append((p, [x/v[p] if x else x for x in v])); return True
for D in (2, 3, 4):
    ph, em, ch = machine(D, [(j + 1) % D for j in range(D)]); q = types(ph, em, ch, True); K = len(set(q)); E = [0]*K; C = [None]*K; H = [0]*K
    for i, a in enumerate(q): E[a] = em[i]; C[a] = (q[ch[i][0]], q[ch[i][1]]); H[a] = ph[i]
    T = [i for i in range(K) if H[i] == 0]; one = [F(1)]*K; red = []; add(one, red); new = [one]; L = 0; sizes = []
    while new:
        nxt = []; L += 1
        for v in new:
            g = [(v[a] + v[b])/2 for a, b in C]
            for o in (0, 1):
                u = [x if e == o else F(0) for x, e in zip(g, E)]
                if add(u, red): nxt.append(u)
        new = nxt; sizes.append(len(red))
    top = []; r = sum(add([v[i] for i in T], top) for _, v in red)
    print(f'D={D}: {len(T)} types; space on all {K} states grows as {sizes}; rank of one path of any length on the types: {r}')
