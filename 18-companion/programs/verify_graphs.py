"""Every wiring of three fields with two colours. Python 3.10+, numpy (for the last part). Under a minute.
adj[j][l] = 1: the cut across axis j reads field j and feeds field l."""
import numpy as np
from collections import Counter
from gasket import machine, silent
def verdict(adj):
    ph, em, ch = machine(3, [[l for l in range(3) if adj[j][l]] for j in range(3)]); S = silent(em, ch)
    if not S: return 'never silent'
    pred = {}; 
    for i, c in enumerate(ch):
        for y in c: pred.setdefault(y, []).append(i)
    R = set(S); q = list(S)
    while q:
        for p in pred.get(q.pop(), []):
            if p not in R: R.add(p); q.append(p)
    return 'silence everywhere' if len(R) == len(em) else 'both'
def in_order_circuit(adj):
    for j in range(3):
        hit = {l for l in range(3) if adj[j][l]}
        for k in ((j + 1) % 3, (j + 2) % 3):
            if k in hit: hit |= {l for l in range(3) if adj[k][l]}
        if j in hit: return True
    return False
pairs = [(0, 1), (0, 2), (1, 0), (1, 2), (2, 0), (2, 1), (0, 0), (1, 1), (2, 2)]
mixed = []
for bits, name in ((6, 'without loops'), (9, 'with loops allowed')):
    T = Counter()
    for code in range(1 << bits):
        adj = [[0]*3 for _ in range(3)]
        for b in range(bits):
            if code >> b & 1: adj[pairs[b][0]][pairs[b][1]] = 1
        c, v = in_order_circuit(adj), verdict(adj); T[c, v] += 1; assert c or v == 'never silent'
        if v == 'both': mixed.append(adj)
    print(name); [print('  ', 'some circuit in visiting order' if c else 'no circuit in visiting order  ', v, k) for (c, v), k in sorted(T.items())]

# the wirings with both outcomes: two fields that feed each other, at most one of them also itself;
# a third field that feeds only itself and is fed by one or both of the two
def described(a):
    for s in range(3):
        u, v = [x for x in range(3) if x != s]
        if a[s][s] and not a[s][u] and not a[s][v] and a[u][v] and a[v][u] and a[u][u] + a[v][v] <= 1 and a[u][s] + a[v][s] >= 1: return True
    return False
from itertools import product
assert sum(described([list(r[:3]), list(r[3:6]), list(r[6:])]) for r in product((0, 1), repeat=9)) == len(mixed) == 27 and all(map(described, mixed))
print('all 27 with both outcomes have the described shape, and no other wiring has it')
def share(adj):
    """chance that a random point ends in a silent cell"""
    ph, em, ch = machine(3, [[l for l in range(3) if adj[j][l]] for j in range(3)]); S = silent(em, ch); pred = {}
    for i, c in enumerate(ch):
        for y in c: pred.setdefault(y, []).append(i)
    R = set(S); q = list(S)
    while q:
        for p in pred.get(q.pop(), []):
            if p not in R: R.add(p); q.append(p)
    N = len(em); fate = [1 if i in S else 0 if i in R else 2 for i in range(N)]; lab = [(f, 0 if f else p) for f, p in zip(fate, ph)]
    while True:
        T = {}; new = [T.setdefault((fate[i],) if fate[i] else (0, ph[i], lab[ch[i][0]], lab[ch[i][1]]), len(T)) for i in range(N)]
        if len(T) == len(set(lab)): break
        lab = new
    K = len(T); A = np.eye(K); b = np.zeros(K); done = set()
    for i in range(N):
        k = new[i]
        if k in done: continue
        done.add(k)
        if fate[i]: b[k] = fate[i] == 1
        else:
            for y in ch[i]: A[k, new[y]] -= .5
    return float(np.linalg.solve(A, b)[new[0]])
x = sorted(map(share, mixed)); print(f'their silent shares run from {x[0]:.6f} to {x[-1]:.6f}')
