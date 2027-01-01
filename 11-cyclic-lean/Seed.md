# The seed word and the spare-axis lemma

For every dimension $n\ge 2$, start with the pure constant in field 1. Give each axis digit one in the first sweep, then zero in each of three more sweeps. In the complete order-zero through order-two binary tensor system the output has the form

$$
K(y) + e_n\otimes t\otimes v^{\otimes(n-1)} + u,
\qquad M_e u=0\ \text{for every next sweep }e.
$$

Here $e_n$ selects field $n$. The term $K(y)$ can involve several fields. The proof needs no formula for $y$. The residual $u$ can be nonzero at the boundary. A universal settling word requires the separate quotient and cleanup arguments.

## What Lean proves

- `Gasket.SeedProof.seed_word` gives the displayed decomposition. `seed` packages the witnesses, the nonzero input and readiness for `Gasket.Settlement.Seed`.
- `Raw.seed` specializes to any settlement model on the concrete raw coordinates whose constant map and full step are `Raw.constants` and `Raw.sweep`. The seed result uses no gate or quotient law. `Local.rules` alternatively derives the expansion from linear elementary visits with their basis actions.
- `Raw.axis_tensor` computes the action on each tensor directly from the raw moment matrices. `Raw.sweep_lin`, `Raw.kLin`, `Raw.corner_ne` and `Raw.fixes` verify linearity, nonvanishing and invariance needed for a model.
- `padded_basis` proves a second result for arbitrary words. If one axis receives only zeros, three trailing zero sweeps send each initial constant basis vector to the constant subspace. This supplies the full-space return required for pulse schedules with a spare axis. It does not construct the schedules.

## Conventions and proof

Axis indices start at zero. A field is named by its next eligible axis. Field 1 therefore has name 1 and field $n$ has name 0. Raw coordinates are a field name and a function from axes to orders zero, one or two. The local columns are $a=(1,0,0)$, $v=(1,1,0)$ and $t=(0,0,1)$. The raw copy and advance maps on a column $(z_0,z_1,z_2)$ are

$$
A_d z=(z_0,dz_0,z_1),\qquad
B_d z=(dz_0+z_1,(1+d)z_1,dz_1+z_2).
$$

The recursive function `walk` visits axes chronologically. It adds all copy and advance contributions over the binary field, retaining multiplicities.

1. An $a$ at axis $h$ during the zero sweeps persists and prevents an advance into $h$. Cutting the circle there assigns an increasing position to each possible advance. In three sweeps a surviving path advances at most once on each axis. Its other two visits are copies, forcing $a$ on that axis. The lemmas `progress`, `three` and `zeros_pure` implement this argument. An arbitrary earlier sequence leaving $h$ unpulsed also preserves this obstruction.
2. In the ones sweep any advance from field 1 requires the first advance on axis index 1. It leaves $a$ there, so these summands end in the constant subspace. The unique branch with no advances produces $v$ everywhere in field 1.
3. The first zero copy on axis index 0 yields $a+t$. The $a$ branch again encounters the obstruction. The $t$ branch can advance all the way to field $n$. Any stop leaves it in a lower field with that first factor still $t$, so the next sweep kills it immediately. The complete chain contributes one copy of the displayed tensor. Further zero sweeps repeat this calculation, replacing the short-lived tails.

The order-two truncation and the connection to the original integer process are outside this module. The result uses the stated mod-two raw matrices.

## Reproduction

With the pinned Lean 4.37.0 toolchain and the dependencies of `Reach` compiled, run `LEAN_PATH=. lean -j 1 -DwarningAsError=true -o Seed.olean Seed.lean`. The seed, seed-word and padded-basis axiom checks list only `propext`, `Classical.choice` and `Quot.sound`.
