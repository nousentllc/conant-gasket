# Pulse operations on constants

`Gasket.Pulses.gates` proves `Settlement.Gates M` for every dimension $n\ge3$ given `LowLaws M` and `Pulses.LocalLaws M`. Of the low laws only uniqueness of the reduced representation is used, to distinguish pure constants on the quotient.

## Chronological calculation

Write $a,b,c,d$ for consecutive cyclic fields. A visit $B$ updates $b$ from $a$, a visit $C$ updates $c$ from $b$, and $D$ updates $d$ from $c$. Subscripts denote digits. The last visit per axis resets the bit retained by a possible advance on the preceding return to zero.

| Pulse times | Active visits in chronological order | Off-diagonal additions |
|---|---|---|
| $0,1$ | $B_1 C_1 B_0 C_0 B_0 C_0$ | $a\to c$ |
| $2-n,0,1$ | $D_1 B_1 C_1 D_0 B_0 C_0 D_0 B_0 C_0$ | $a\to c$, $b\to d$, $a\to d$ |

The first two visits per axis in the second row have time pairs $(2-n,2),(0,n),(1,n+1)$. The double advance from $a$ to $c$ has three admissible choices. Only the choice at $0,1,2$ makes the triple advance. The Lean proofs `pair_paths` and `triple_paths` compute the parities directly by branching on the current field and retained bit. They require only distinctness of the named fields. The separate results `pair_clean` and `triple_clean` prove that every terminal branch has all bits zero. Two applications of the first row cancel the unwanted additions in the second. The final theorem uses the second row only for even $n\ge4$.

## Interface and remaining obligations

`Axis.rule` gives the linear action of a single visit on a quotient basis state. Copy overwrites the visited bit. If the source is active and that bit differs from the digit, a second term advances with the old bits. `act_eval` proves that zero visits outside the active set can be inserted throughout the schedule, and that arbitrary zero tails preserve the cleaned output. `act_zero` handles initial phase padding. `implement` extends the calculation from each constant basis vector to every constant input.

The chronological calculation is unconditional. Connecting it to the concrete moment system requires `Padded` for each indicated schedule. This entails exhibiting an aligned word with a quotient action given by the elementary visits, verifying its phase and visit order, and proving that the full action returns pure inputs to the pure constant subspace. In particular, exclusion of second-order residuals remains a full-system obligation. The code assumes no target coefficients in this last condition.

Checked with Lean 4.37.0 using `LEAN_PATH=. lean Pulses.lean` after building `Settlement`. The reported axioms of `gates` are `propext`, `Classical.choice`, and `Quot.sound`.
