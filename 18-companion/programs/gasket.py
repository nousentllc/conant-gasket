"""Shared code: the parity machine of the D-dimensional gasket, one cut at a time.
A cell stores, for every field, the running sums of orders 0 and 1 along each axis, modulo 2 (a bit mask)."""
def machine(D, target, order=None, limit=10**7):
    """Axis j reads field j and adds (X+e)F_j to the fields target[j] (an int or a list).
    Returns phase, colour read next, and the two daughters of every reachable cell state."""
    order = order or range(D); tg = [t if isinstance(t, (list, tuple)) else [t] for t in target]
    n = 1 << D; low = [sum(1 << i for i in range(n) if not i >> j & 1) for j in range(D)]
    start = (0, (1,)*D); ix = {start: 0}; st = [start]; ch = []; em = []; i = 0
    while i < len(st):
        k, x = st[i]; j = order[k]; s = 1 << j; M = low[j]; em.append(x[j] & 1); row = []
        for e in (0, 1):
            a, b = x[j] & M, (x[j] >> s) & M
            y = [(v & M) | (((v & M) << s) if e else 0) for v in x]
            add = ((a if e else 0) ^ b) | ((0 if e else b) << s)
            for t in tg[j]: y[t] ^= add
            q = ((k + 1) % D, tuple(y))
            if q not in ix:
                ix[q] = len(st); st.append(q); assert len(st) < limit
            row.append(ix[q])
        ch.append(row); i += 1
    return [k for k, _ in st], em, ch
def silent(em, ch):
    S = {i for i, e in enumerate(em) if not e}
    while True:
        T = {i for i in S if ch[i][0] in S and ch[i][1] in S}
        if T == S: return S
        S = T
def types(ph, em, ch, swap):
    """Merge states with the same future. swap=True: daughters may be interchanged at every cut."""
    lab = [2*k + e for k, e in zip(ph, em)]
    while True:
        T = {}; new = []
        for i, (a, b) in enumerate(ch):
            a, b = lab[a], lab[b]
            if swap and a > b: a, b = b, a
            new.append(T.setdefault((ph[i], em[i], a, b), len(T)))
        if len(T) == len(set(lab)): return new
        lab = new
