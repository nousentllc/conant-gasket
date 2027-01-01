# How large can a single rise be?

A first blank-page rise of two or more would have to follow at least six consecutive unit rises. This is a finite computational reduction with a separate mathematical tail argument. The conjecture and unconditional exponential decay remain open.

1. [R20](r20/R20.md) proves a sharper multiplier estimate and unclamped drift in Lean. The note gives the additional coordinate argument and reports two directed searches. Visit counts include repeats.
2. [R21](r21/R21.md) gives a quadratic excess profile, excludes a rise followed by a flat before a first double jump, and explains why an immediate rise is different. [Lean witnesses](r21/R21Witness.lean) check the finite windows of three abstract traces. None has a known blank-page address.
3. [Claude’s earlier search](../35-power-law-second-proof/steered/README.md) and [the conditional exponential theorem](../33-power-law/R18Rate.lean) provide context. The next question is which inputs the blank page can reach at the start of a run of rises.

## Reproduction

Work on scratch copies. Follow [the sprint build instructions](../33-power-law/REPLAY.md) with the pinned Lean and plane dependencies. Copy the built 33-power-law directory into the scratch area as r18, alongside copies of r20 and r21. Export P pointing to the built plane project. From the scratch area run

```sh
(cd r20 && bash compile R20Fee && bash compile R20Drift && bash verify.sh)
(cd r21 && bash compile R21Witness && bash verify.sh)
(cd r20 && bash reproduce.sh)
(cd r21 && bash reproduce.sh)
```

The searches need NumPy, Python 3 with assertions enabled and C++17. Replay replaces generated files, including logs. The [R20](r20/receipts/independent.log) and [R21](r21/receipts/independent.log) receipts cover 19 Lean declarations each. The profile argument and exhaustive suffix search are outside those exports.
