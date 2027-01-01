# From surviving histories to binary parity

`Lift.lean` proves the following for every dimension and every linear model with a compatible encoding of mixed basis states. Each digit of `Word n` specifies one whole sweep. Write `finish` for two all-zero sweeps followed by two all-one sweeps.

- `Lift.cleanup` sends any vector in the projection kernel to zero or the corner vector after `finish`. The stronger `Lift.padded` allows any prefix before these four sweeps.
- `Lift.readyHit` sends a ready generator to the corner vector after any prefix and `finish`. A ready state is aligned at field D, begins with t, and has only v or t on every axis.

`Lift.run_closed` transports any property closed under XOR and containing zero from all surviving endpoints to the result of the linear action. In particular, the output is zero when no history survives. `Lift.run_unique` proves that exactly one surviving history gives the encoded endpoint. The argument keeps every intermediate state, so two paths merging at a later sweep still count as two histories. The last step applies the collapse and uniqueness theorems from `High.lean`.

## Assumptions still to instantiate

In addition to the linear model in `Settlement.lean`, `Lift M enc` requires three local identities.

1. The aligned all-t state encodes the corner vector.
2. Every kernel vector is an XOR of encoded width-n states with a valid field and at least one t.
3. A single sweep of each such generator equals the XOR of the encodings of all successor states under `High.Sweep`, counting each possible successor exactly once.

These are hypotheses about a concrete model. The file assumes neither a cleanup identity nor parity of any multisweep expansion.

## Replay

After compiling `Control`, `Drop`, `Settlement` and `High` in the pinned toolchain, run `LEAN_PATH=. lean -o Lift.olean Lift.lean`. Checking `#print axioms` on the three results reports only `propext`, `Classical.choice`, and `Quot.sound`.
