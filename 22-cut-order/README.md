# The order of the cuts, in Lean

Theorem 11.5 of the paper. Every level still uses the same cube rule, but the axes may be cut in any order.
[CutOrder.lean](CutOrder.lean) builds on the grid model of [../12-grid-threshold](../12-grid-threshold/README.md):
`visit j e` is one cut across axis `j` with digit `e`, and nothing in it asks for the cuts to come in order.
Axes are numbered from 0, so the paper's orders 1,2,3 and 1,3,2 are `0,1,2` and `0,2,1` here.

| Lean name (in `Gasket.CutOrder`) | Statement |
|---|---|
| `part_a` | One fixed order that is not a rotation of `0,…,n-1`, blank start: from every cell, whatever the next `n` digits, one of the next `n` sheets is odd. |
| `part_a_never` | So for an even number of colours no cell is ever white. |
| `part_b` | Orders `0,1,2` and `0,2,1` in turn: for every power of two of colours one word whitens every cell of every starting board, and the white cells fill the cube. |
| `part_c` | Plane, orders `0,1` and `1,0` in turn: the same. |
| `fills`, `fills_volume` | Any periodic schedule in which every axis appears: one word that makes all sums of order at most 2 even is enough for the statements in `part_b`. |
| `example_a` | The hypotheses of `part_a` are met by `0,2,1`. |

## What to check by eye

The statements rest on three definitions: `follow` (cut after cut along the schedule), `white M w s` (every
sheet inserted in the cell reached by `w`, or below it, is 0 modulo `M`) and `dirty M r s` (how many of the
`2^r` cells after `r` cuts are not white).

The theorems are about the cube rule. In the plane that rule is the pen rule; the program
[../3-checks/verify_orders.py](../3-checks/verify_orders.py) compares it with rays drawn one at a time, and
this comparison is not part of the Lean proof.

## Proof route

**(a)** Work modulo 2. Right after a cut across `i`, every field but field `i` has equal values in the two
halves along `i`. This can be lost only one field at a time, in the natural order, so before the next cut
across `i` the field read there still has it (`paired_again`). Its running sum is then settled by the value
in the cell (`local_`), and the vector of the `n` values in a cell changes by an invertible step at each cut.
It starts as all ones, so it never vanishes.

**(b), (c)** The sums of order at most 2 are closed modulo 2. The certificate is a 27-digit word (plus three
zeros, to end a period) in space and an 11-digit word (plus one zero) in the plane. It is checked by
`decide`, on 81 and 18 bit masks (`zero3`, `zero2`). `fills` lifts it: zeros make all sums of order at most
`h` even (`even_zeros`), the sums of order at most `h` are closed modulo `2^h` (`low_cut`), and each further
copy of the word gains one factor of 2.

## Reproduction

The seven names in [cutorder.roots](cutorder.roots) were checked with Lean 4.37.0, warnings as errors. The
export was accepted by leanchecker-paranoid (the official kernel), lean4lean, nanoda, con-leche and
con-ron. The only axioms are `propext`, `Classical.choice` and `Quot.sound`; there is no `sorry` and no
`native_decide`. [The log](evidence/cutorder.txt) records input hashes, statements, axioms and the export
digest. Keep the folders `11-cyclic-lean` and `12-grid-threshold` beside this one.

```sh
shasum -a 256 -c SHA256SUMS.txt
bash verify.sh        # needs the checkers listed in evidence/toolchain.txt
```
