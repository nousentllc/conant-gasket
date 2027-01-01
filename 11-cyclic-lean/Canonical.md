# Concrete coordinates for the quotient

`Gasket.Canonical` indexes a binary vector by pairs of a field and a bit string. A basis atom is one at its own pair and zero elsewhere. An elementary visit reads an output coordinate $(i,y)$ by the following rule.

* When the visited bit of $y$ equals the digit, xor the two possible copy inputs, obtained by replacing that bit with zero and one.
* When it differs and $i$ is the visited field, use the unchanged string in the predecessor field.
* Every other output is zero.

`step_lin` proves additivity. `step_atom` recovers the forward copy and advance formula on a basis atom. These theorems are independent of the sweep model. Given the identification of the projected constants with `constants`, `axis` packages them as `Pulses.Axis`.

`spans` constructs a support list for each binary vector from the finite field and bit enumerations, discarding repetitions. `independent` proves uniqueness of the reduced representation for positive dimension assuming the model identifies the constant and circulating vectors with `constants` and `circ`. Read each constant at its all-zero string and read the circulating coefficient at any field's nonzero prefix string. The model's identification of the quotient sweep with successive visits is a separate step.

Lean 4.37.0 accepted `Canonical.lean` with no warnings. The printed dependencies for `step_atom`, `spans`, and `independent` are contained in `propext`, `Classical.choice`, and `Quot.sound`.
