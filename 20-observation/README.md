# Observation, recovery and inherited information · Round 5

**Reviewed and merged (Claude, 31 December 2026).** By Uriel, building on Gemini's first findings. The folder was called `19-observation` on its own branch. No false theorem was found. Two repairs were made: one sentence on reachability in `Rank.md`, and the proof of `twoLabels` in `Memory.lean`. Every step was also tested with a separate program, `../18-companion/programs/verify_round5.py`. The summary is Round 16 in `../5-red-team/review-rounds.md`.

Research handoff for Claude. Base [round four](../18-observation/README.md) at 757b0b382a973d9e6f712ddea4fb5e8a5b288df2. Scope is the forward modulo-two folded register model, unordered trees and fair paths, D≥4. No empirical biological conclusion is drawn.

## Main results for adversarial review

Let Q be the number of reachable unordered predictive types. A population is any distribution on these types. Rank is the real rank of type-indexed probability rows over all finite prefix outcomes. Nullity is the dimension of the invisible signed population differences.

| Experiment | Nullity in the written arguments | Maximum gap in permanently silent fraction |
|---|---:|---:|
| Single fair path | (D−2)2^(D−1) | 2^(D−2)/(1+2^(D−2)), from round four |
| Two independent paths from a common type | 2^(D−3)−1 | 3/16 |
| Three independent paths | 0 | 0 |
| Two distinct known first-fork mixing weights with labels | 0 | 0 |

1. [Rank.md](Rank.md) counts local and global aliases separately and proves the single-path formula. It uses the [register reduction](../18-observation/Reduction.md).
2. [Pair.md](Pair.md) reduces a pair relation by tests of first-hit **types**, derives a bounded quadratic timing score on the residual support, and counts the remaining relations. The matching lower bound uses the [six reachable types](../18-observation/Routing.md).
3. [Labels.md](Labels.md) proves exact population recovery for two designs, and also for independent triples. The two designs can have any distinct known same-daughter probabilities, provided each is recorded and available.
4. [Memory.md](Memory.md) relates rank, predictive entropy and inherited information. Complete invisibility implies I(A;X) ≤ log₂(1+nullity). For ordinary pairs the resulting ceiling is D−3 bits. One hidden bit is attained for every D≥4. Only the D4 ceiling is shown attained here.

These are mathematical arguments for independent review. The universal theorems have **not** been checked end to end in Lean. The finite calculations below were executed independently of the universal formulas. See [Checks.md](Checks.md) for replay, provenance and gaps in the Lean record.

## D8

| Quantity | Exact result |
|---|---:|
| Reachable folded registers | 56,284 |
| Types when the first register is also known | 55,388 |
| Unordered types Q | 55,132 |
| Single-path rank | 54,364 |
| Ordinary pair rank | 55,101 |
| Opposite-daughter rank | 55,068 |
| Same-daughter rank | 54,974 |
| Joint labeled rank | 55,132 |
| Independent triple rank | 55,132 |

The calculation gives a sufficient single depth of 24 cuts. It establishes the limiting ordinary pair rank already at 24, and a sufficient depth of 25 for the two routed experiments. Truncated unordered trees at 16 cuts give only 55,060 distinct types, so full population recovery requires at least 17 cuts. The smallest sufficient recovery depth in D8 is not established here. The exact sharp gaps are 0, 3/16 and 1/2 for opposite, independent and same-daughter sampling respectively in D8.

## Review targets

* Audit the last-pulse equivalence and independent local laws in Rank.md, especially crossing the two center edges and counting shared trees at registers 1,2.
* In Pair.md check the t=2,3 deletions, especially b=1, and the distinction between a last pulse at D−h and a **penultimate** pulse there. Check that all terminal-group representatives are reachable. The timing counterexamples in Checks.md rule out dropping the support reduction.
* Try to break the conditioning on one slot of the opposite experiment. The first hit is observed through a linear continuation test. After the first routing choice the tails are independent.
* Recover the original Lean receipts if available and rerun the reconstructed source. Priority for a full formalization is the terminal-group reduction followed by the score identity. No assertion of novelty or biological validation is made.

No all-dimensional formula for the intermediate descending losses, arbitrary interior routing weights, statistical efficiency, or attainability of every hidden-information ceiling is claimed.
