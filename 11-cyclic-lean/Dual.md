# Extracting the binary quotient

`Dual.project` reads raw moment coordinates in the dual basis to the two surviving columns $a=(1,0,0)$ and $v=(1,1,0)$. A target bit of zero requests order zero xor order one. A target bit of one requests order one. Both forms vanish on $t=(0,0,1)$. The field index is shifted by one to match the raw convention that labels a field by its next eligible axis.

`Dual.linear` proves linearity of this recursive readout. `Dual.proj` identifies every tensor image. If any factor is $t$, the image is zero. Otherwise the image is the single canonical atom whose bits mark the $v$ factors. The induction for `read_atom` applies dual forms to an initial segment and keeps ordinary raw entries on all remaining axes. `Dual.project_constants` proves that every raw constant vector projects to the canonical constant vector with identical field coefficients.

This proves the forward projection formula in arbitrary dimension. Exhaustion of the kernel by tensors containing a $t$ requires the separate spanning and kernel arguments.

Lean 4.37.0 accepted `Dual.lean` without warnings.
