# Aligning pulses with sweeps

`Gasket.Align.laws` discharges `Pulses.LocalLaws` in every dimension $n\ge3$. The input hypotheses are the full tensor rule `SeedProof.Rules M enc` and the quotient sweep identity `Compatible R` for a single-visit action `R : Pulses.Axis M`. The latter identity specifies that one quotient sweep visits all $n$ axes in increasing order with their cyclic predecessors. Combining these hypotheses with `LowLaws M` gives `Align.gates`.

For the desired starting field $a$, let $b,c,d$ be the next three cyclic indices. Use a pulse mask $p$ supported on $b,c$ for the pair, or $b,c,d$ for the triple. Cut at $s=b$ or $s=d$, respectively. The five sweep digits are

$$
 p\,\mathbf{1}_{j\ge s},\quad p\,\mathbf{1}_{j<s},\quad 0,\quad 0,\quad 0 .
$$

`decomp` splits the resulting chronological list into initial zero visits, three rotations beginning at $s$, and an all-zero tail. The first rotation uses $p$. The other two are zero. Within each rotation, `pair_cycle` retains offsets $0,1$ and `triple_cycle` retains offsets $0,n-2,n-1$. The proofs verify that every other visit between active ones falls outside the pulse mask. This covers wraparound and gives exactly the schedules in `Pulses`. The triple construction works for every $n\ge4$, including odd dimensions.

The omitted axis $a$ witnesses the hypothesis of `SeedProof.padded_basis`. The very same five sweeps therefore return each pure input basis vector to the pure constant subspace of the full model. This supplies the full-state condition left open by the local parity calculation in `Pulses.lean`.

Lean 4.37.0 accepted `Align.lean` with no warnings. The reported axioms of `gates` are `propext`, `Classical.choice`, and `Quot.sound`.
