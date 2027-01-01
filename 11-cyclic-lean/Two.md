# Two axes on the raw moment space

`Gasket.Two.main` proves the universal settling and both frame outputs in the same `Raw.sweep` coordinates used for the general-dimensional calculation. It assumes no model or quotient laws.

The chronological word consists of eight sweeps, with the first axis visited first in each pair.

| Input | Prefix | Common suffix | Result |
|---|---|---|---|
| Arbitrary 18-bit state | Empty | `10 11 10 01 00 10 00 00` | Zero or the corner |
| Frame | `00` | `10 11 10 01 00 10 00 00` | Zero |
| Frame | `01` | `10 11 10 01 00 10 00 00` | Corner |

`Two.functional` gives the exact output. If $b_{kij}$ is the coefficient in field name $k$ at orders $(i,j)$, the surviving bit is

$$
b_{000}+b_{001}+b_{010}+b_{012}+b_{021}+b_{022}
+b_{100}+b_{101}+b_{102}+b_{111}+b_{112}\pmod 2.
$$

Every other bit is zero. The raw convention names each field by the next eligible axis, so field name 0 is physical field 2 and the corner is $b_{022}$. The lemma `Two.fixed_corner` shows that every whole-sweep word preserves this vector. Its nonvanishing follows from `Raw.corner_ne`.

The proof represents all eighteen coefficients as arbitrary Booleans. `read_tab` proves that the representation covers every raw state. `step0` and `step1` verify each table update from the raw matrices by case analysis on the output field and orders. `reduce` normalizes XOR expressions symbolically over the eight sweeps. Thus the proof keeps every input bit free, and the two prefix checks use the same verified action.

Compile after `Synth` with `LEAN_PATH=. lean -j 1 -DwarningAsError=true -o Two.olean Two.lean`. No runtime decision procedure or external solver is used.
