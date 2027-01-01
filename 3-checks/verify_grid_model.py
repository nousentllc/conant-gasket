"""Compare the cells of 12-grid-threshold/Grid.lean with a weaving written from the paper.
At axis i the fields change by F_i' = F_i + (X_i + e) F_{i-1}.
Input: the output of `lean --run Sample.lean` (see 12-grid-threshold/compare.sh).
usage: python3 verify_grid_model.py sample.jsonl"""
import json, sys
import numpy as np
lean = {}
for line in open(sys.argv[1]):
    n, a, j, *z = json.loads(line)
    key, val = (n, a, j, tuple(z[:n])), z[n:]
    assert lean.setdefault(key, val) == val
for n, depth in [(2, 4), (3, 3), (4, 2), (5, 2), (6, 2)]:
    G = [np.ones((1,) * n, dtype=object) for _ in range(n)]   # F_1 .. F_D
    seen = 0
    for a in range(depth):
        for i in range(n):
            src = G[i - 1]                       # predecessor, already updated in this sweep
            for pos in np.ndindex(src.shape):
                mine = [int(src[pos])] + [int(G[(l - 1) % n][pos]) for l in range(n)]
                assert lean[(n, a, i, pos)] == mine, (n, a, i, pos)
                seen += 1
            strict = np.cumsum(src, axis=i) - src
            G = [np.repeat(g, 2, axis=i) for g in G]
            even = [slice(None)] * n; even[i] = slice(0, None, 2)
            odd = [slice(None)] * n; odd[i] = slice(1, None, 2)
            G[i][tuple(even)] += strict
            G[i][tuple(odd)] += strict + src
    assert seen == sum(1 for k in lean if k[0] == n)
    print(f"D={n}: {seen} cells before cuts, all equal")
