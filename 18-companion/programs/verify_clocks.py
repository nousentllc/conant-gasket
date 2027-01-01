"""Cells that take different times to divide. Two colours, dimensions 2 and 3. Python 3.10+, standard library only. Under a minute.
A cell that reads 0 is cut after c0 ticks, a cell that reads 1 after c1 ticks."""
from collections import Counter
from fractions import Fraction as F
from gasket import machine, silent
for D in (2, 3):
    ph, em, ch = machine(D, [(j + 1) % D for j in range(D)]); S = silent(em, ch)
    for cost in ((1, 2), (2, 1)):
        n = Counter({(0, 0): 1}); m = Counter({(0, 0): F(1)})
        for t in range(1, 1001):
            nn = Counter(); mm = Counter()
            for (i, a), x in n.items():
                w = m[i, a]
                if a + 1 < cost[em[i]]: nn[i, a+1] += x; mm[i, a+1] += w
                else:
                    for k in ch[i]: nn[k, 0] += x; mm[k, 0] += w/2
            n, m = nn, mm
            if t == 36:
                N = sum(n.values()); print(f'D={D} costs {cost}: after 36 ticks {N} cells, not silent {100*(1 - sum(x for (i, _), x in n.items() if i in S)/N):.3f} %; random line of descent not silent {100*float(1 - sum(x for (i, _), x in m.items() if i in S)):.3f} %')
            if t > 60: N = sum(n.values()); n = Counter({k: x/N for k, x in n.items()}); m = Counter({k: 0 for k in m})
        print(f'    silent share of the cells after 1000 ticks: {sum(x for (i, _), x in n.items() if i in S):.10f}')
