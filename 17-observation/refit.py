"""Stratified, cluster-resampled, refitted leave-lineage-out sensitivity."""

import numpy as np


def resample(X, y, fam, groups, ids, reference):
    # Centering and scaling only condition the unregularized normal equations.
    # Every training and prediction problem has a free intercept.
    Z = np.column_stack([X, y])
    Z[:, 1:] -= Z[:, 1:].mean(0)
    Z[:, 1:-1] /= Z[:, 1:-1].std(0)
    M = np.stack([Z[fam == i].T @ Z[fam == i] for i in groups])
    rng = np.random.default_rng(221104)
    W = np.ones((2001, len(groups)))
    for i in ids:
        idx = np.where(groups // 1000 == i)[0]
        W[1:, idx] = rng.multinomial(len(idx), np.ones(len(idx)) / len(idx), size=2000)
    results = []
    for w in np.array_split(W, 41):
        # Subtract *all* copies of the test family from training.
        A = np.einsum("bf,fij->bij", w, M)[:, None, :, :] - w[:, :, None, None] * M
        beta = np.linalg.solve(A[:, :, :-1, :-1], A[:, :, :-1, -1:])
        v = np.concatenate([beta, -np.ones_like(beta[:, :, :1, :])], axis=2)
        s = (v.swapaxes(-1, -2) @ M @ v)[:, :, 0, 0]
        results.extend((w * s).sum(1))
    assert np.isclose(results[0], reference, rtol=1e-7, atol=1e-7)
    return results[1:]
