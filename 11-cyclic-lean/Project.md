# Projection commutes with the chronological sweep

`Gasket.Project.raw_act` compares the raw three-order moment update against the two-symbol quotient on every basis tensor, including those with a second-order factor. It assumes a linear projection $P$ with the specified values on the tensors, and an elementary quotient action satisfying `Pulses.Axis`. The quotient encoding kills tensors containing $t$ and otherwise records $v$ as one and $a$ as zero.

`Project.axis` proves the equality at a single axis. If the visited factor is $t$, a copy vanishes and any advance retains that factor. Every tensor with $t$ elsewhere likewise stays in the projection kernel. On the remaining columns the copy writes the digit and the advance retains the old bit precisely when it differs from the digit and the source field is eligible. The identity `src` converts a field named by its next eligible axis into a zero-based field index.

`segment` composes the one-axis equality over an ordered list of visits. `walk_act` takes that list to be the whole sweep. `raw_forward` expands the raw coordinate operators into the forward walk, yielding `raw_act` without assuming any compatibility of the model's full step and quotient step. The full-space type on the quotient action's model can differ from the domain of the projection.

The theorem is on basis tensors. To extend it to every raw input, apply `Gasket.Synth.span` to the equality of the two linear maps.

Compile after `Seed` and `Pulses` with `LEAN_PATH=. lean -j 1 -DwarningAsError=true -o Project.olean Project.lean`. The axiom checks on `walk_act` and `raw_act` list only `propext`, `Classical.choice` and `Quot.sound`.
