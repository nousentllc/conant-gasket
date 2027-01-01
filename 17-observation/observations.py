"""Read-only reanalysis of Kuchen et al., eLife 51002, Fig. 1 source data 2."""

from pathlib import Path
from refit import resample
import hashlib, subprocess, openpyxl, numpy as np
from collections import Counter
import sys

extra = "--other" in sys.argv
url = "https://cdn.elifesciences.org/articles/51002/elife-51002-fig1-data2-v2.xlsx"
if extra:
    url = url.replace("fig1-data2", "fig4-data1")
file = Path("trees4.xlsx" if extra else "trees.xlsx")
if not file.exists():
    subprocess.run(["curl", "-fLsS", url, "-o", str(file)], check=True)
sha = hashlib.sha256(file.read_bytes()).hexdigest()
if extra:
    assert sha == "0065797f9d1cb12dc695bf9baa516f68afea1d6c6077b75c2a9830389806a6f3"
else:
    assert sha == "8ecdd5c66a466b71b5ee4790c79c2b9ce38fd1ec6daf59f88347d67e4fa1b86e"
print("source", url, sha, "numpy", np.__version__, "openpyxl", openpyxl.__version__)


def valid(y):
    return isinstance(y, (float, int)) and y > 0


records = []
for rep, w in enumerate(openpyxl.load_workbook(file, read_only=True), 1):
    a = list(w.values)[1:]
    t = {}
    if extra:
        assert w.title == ["-myc1", "-myc2", "rap1", "rap2"][rep - 1]
        a = [r[:11] + (0, 0, 0, 0) + r[11:15] for r in a]
    else:
        assert w.title == "rep" + str(rep)
    print(w.title)
    children = {(r[0], r[10]): r for r in a}
    assert len(children) == len(a)
    for r in a:
        for i, j in [(8, 1), (9, 4)]:
            key = r[0], r[i]
            assert key not in t
            t[key] = (r[j], r[17 - i], r[10], r[15])
    print(rep, len(a), "pairs", len({r[0] for r in a}), "lineages")
    for g in sorted({r[15] for r in a}):
        b = [r for r in a if r[15] == g]
        c = Counter(
            "cycle" if valid(r[j]) else "death" if valid(r[j + 1]) else "loss"
            for r in b
            for j in (1, 4)
        )
        print(
            rep,
            "gen",
            g,
            "cycle death loss",
            *[c[k] for k in ("cycle", "death", "loss")],
        )
    for r in a:
        family, g = r[0], r[15]
        if g < 4 or not all(valid(r[j]) for j in (1, 4, 16, 17)):
            continue
        m, aunt, gm, mg = t[family, r[10]]
        assert (
            mg == g - 1
            and gm == r[18]
            and abs(m - r[16]) < 1e-6
            and abs(t[family, gm][0] - r[17]) < 1e-6
        )
        au, _, ag, age = t[family, aunt]
        assert ag == gm and age == mg
        if not valid(au):
            continue
        cousins = children.get((family, aunt))
        c = np.nan
        if cousins and valid(cousins[1]) and valid(cousins[4]):
            assert cousins[15] == g and cousins[18] == gm
            c = (np.log(cousins[1]) + np.log(cousins[4])) / 2
        for i, j, x in [(1, 4, 11), (4, 1, 13)]:
            records.append(
                (rep, family, g, r[7], r[x], r[x + 1], r[i], m, r[17], r[j], au, c)
            )


def compare(caps, hold_rep=False, related=False):
    a = np.array(
        [
            r
            for r in records
            if r[2] <= caps[r[0] - 1] and (not related or np.isfinite(r[-1]))
        ],
        float,
    )
    rep, f, g, t, x, y, z, m, gm, sis, aunt, c = a.T
    ids = range(1, len(caps) + 1)
    fam = rep * 1000 + f
    groups = np.unique(fam)
    split = rep if hold_rep else fam
    print(
        "cap",
        caps,
        "held",
        "rep" if hold_rep else "tree",
        "cousin subset",
        related,
        "targets",
        len(z),
        "families",
        len(groups),
    )
    print(
        "rep / targets / trees",
        [(i, int(sum(rep == i)), len(set(fam[rep == i]))) for i in ids],
    )
    yy = np.log(z)
    X = [np.ones(len(z)), g, t] + ([] if extra else [x, y])
    if not hold_rep:
        X.extend([rep == i for i in ids if i > 1])
    losses = []
    refits = []
    blocks = [
        [],
        [np.log(m), np.log(gm)],
        [np.log(sis)],
        [np.log(aunt)],
        [np.log(sis) * np.log(aunt), np.log(m) * np.log(aunt), np.log(sis) * np.log(m)],
    ]
    if related:
        blocks.insert(4, [c])
    for block in blocks:
        X.extend(block)
        xx = np.column_stack(X)
        err = np.zeros_like(yy)
        for i in np.unique(split):
            test = split == i
            train = ~test
            beta = np.linalg.lstsq(xx[train], yy[train], rcond=None)[0]
            err[test] = (yy[test] - xx[test] @ beta) ** 2
        losses.append(err)
        if caps == primary and not hold_rep:
            refits.append(resample(xx, yy, fam, groups, ids, err.sum()))
    L = np.column_stack(losses)
    print("RMSE", np.sqrt(L.mean(axis=0)).round(5))
    for i in ids:
        a = L[rep == i].mean(axis=0)
        print("rep", i, "relative MSE gains", np.round(1 - a[1:] / a[:-1], 4))
    G = np.array([L[fam == i].sum(0) for i in groups])
    A = np.array([L[fam == i].mean(0) for i in groups]).mean(0)
    print("family-equal gains", np.round(1 - A[1:] / A[:-1], 4))
    rng = np.random.default_rng(3627)
    sums = np.zeros((10000, L.shape[1]))
    for i in ids:
        j = np.where(groups // 1000 == i)[0]
        sums += G[rng.choice(j, (10000, len(j)))].sum(axis=1)
    print("pooled gains", np.round(1 - G.sum(0)[1:] / G.sum(0)[:-1], 5))
    print(
        "fixed predictions 95% bootstrap",
        np.quantile(1 - sums[:, 1:] / sums[:, :-1], [0.025, 0.975], axis=0).round(5),
    )
    if refits:
        r = np.column_stack(refits)
        print(
            "refit 95% bootstrap",
            np.quantile(1 - r[:, 1:] / r[:, :-1], [0.025, 0.975], axis=0).round(5),
        )


caps = primary = (5, 5, 5, 5) if extra else (7, 6, 5)
compare(caps)
compare(caps, related=True)
if not extra:
    for limits in [(5, 5, 5), (6, 6, 6), (11, 11, 11)]:
        compare(limits)
    compare(caps, True)
