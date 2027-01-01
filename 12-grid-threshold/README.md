# The first loss of full bubble volume

**The first power of two at which full volume fails is $2^{D+1}$ for every $D\ge2$ under the sequential cyclic predecessor rule.** At that modulus, the blank frame admits a positive fraction of permanent bubbles and a positive fraction of cells with no permanent bubble anywhere below them.

[Grid.lean](Grid.lean) contains the two main declarations, `Gasket.Grid.critical` and `Gasket.Grid.coexistence`. Both take the dimension inequality. The first additionally quantifies over the exponent $h$. No clearing, projection, divisibility or recurrence hypotheses are left to supply.

## Meaning of the claim

Let $A=2^D$. A word of $r$ sweeps is one of the $A^r$ equally sized binary subcubes. Let $C_h(r)$ count words for which some future inserted colour, including the very next one, is nonzero modulo $2^h$. This is `countGrid h D r false`. The complementary count uses `true`. The count is a mathematical filter over a finite set of words. Its test quantifies over unbounded future cuts, so evaluating a fixed number of descendants cannot certify a bubble.

* **Critical exponent.** For every natural $m$ there exists $N$ such that $m C_h(r)\le A^r$ for all $r\ge N$, if and only if $h\le D$. This is the integer form of convergence of the missed fraction to zero.
* **Coexistence.** For some $l$ and every $k\ge0$, both counts at level $l+k$ for exponent $D+1$ are at least $A^k$. The stronger [Machine.threshold](Threshold.lean) constructs equal-length prefixes. One gives permanent silence. Every descendant of the other fails permanent silence.
* **Volume interpretation.** Each level partitions the unit cube into equal-volume cells. Permanently silent cells form increasing unions across levels. Continuity of measure from below identifies their limiting proportions with the volume of the union, ignoring boundaries of measure zero. The Lean statements use finite counts and integer inequalities throughout. No real-measure library is imported.

The result is specific to the sequential predecessor convention of [the written argument](../10-open-problems/cubes/Cyclic.md). It does not address simultaneous updates, sums over every transverse field, arbitrary moduli or exact numerical shares.

## Audit the model first

In [Grid](Grid.lean), a cell stores its address and a field of natural numbers for each of $D$ orientations. The blank address is the origin and all face values are one. Coordinates extend to the nonnegative orthant. Each strict prefix sum uses only indices below the selected coordinate. At a split, the child at $2r+e$ reads parent $r$, so points outside the finite frame never feed back into the frame.

The field named $j$ is the source of the cut on zero-based axis $j$. The target is $(j+1)\bmod D$. First read the source value as the inserted colour. Copy all fields to both children. Add to the target the source prefix through parents strictly before $r$, plus the source at $r$ when $e=1$. The next cut uses that updated board. The definitions use natural totals with divisibility tests, avoiding any choice of residue representatives.

`silentCell` quantifies over every further full word, every next sweep and every axis within that sweep. `exact_visit`, `exact_grid`, `framed` and `silence_iff` transport the statement to the moment calculation. No assumption that the initial moment array is reachable is needed in the forcing proof.

## Proof route

1. [Sheet](Sheet.lean) derives a row of arbitrary order from two-child prefix sums. Writing $x_i=X^i F$ and $Sx_i=x_{i+1}$, each branch obeys $R_{j+1,e}(x)=R_{j,0}(Sx)+R_{j,1}(Sx)+eR_{j,0}(x)$. The order-zero rows are $x_0$ and $x_1+e x_0$. The top coefficient is $2^j$. Modulo two the copy uses orders through $\lfloor j/2\rfloor$ and the predecessor uses at most one more. [Machine](Machine.lean) proves agreement on the first three orders with the [previously checked binary system](../11-cyclic-lean/Cyclic.lean).
2. [Weight](Weight.lean) implements the triangular weight with a rotating shift on the axes still to be visited before the field becomes active. Layer $L_h$ requires $2^{\max(0,h-w)}$ to divide each coordinate of weight $w$. Every digit preserves the corresponding layer at the next phase.
3. [Clear](Clear.lean) uses the binary settling word followed by $D$ zero sweeps. Every coordinate of weight below $D$ becomes even. [Promote](Promote.lean) gives a shorter argument than the diagonal-block construction in the notes. When low coordinates are even, write the state as $2u+v$, with $v$ supported on weights at least $h+1$. A word forcing $L_h$ sends $2u$ into $L_{h+1}$. Invariance keeps $v$ there. Induction forces $L_D$ from every array. A settled zero input admits one more promotion.
4. [Silence](Silence.lean) shows that under silence at the critical precision the dormant copies gain an extra bit of divisibility. [Expose](Expose.lean) then evaluates one zero and one all-one sweep by summing the order-zero and order-one rows. The result at the next cut is congruent to $2^D$ times the original all-twos active moment modulo $2^{D+1}$. [Threshold](Threshold.lean) rules out silence from a settled odd state by first entering $L_D$ and warming up the dormant fields. Both operations preserve the corner parity.
5. [Volume](Volume.lean) counts words by their first complete block. One forcing block among $B$ possibilities leaves at most $(B-1)^k$ failing strings of $k$ blocks per fixed number of trailing choices. The integer inequality $(k+B)(B-1)^k\le B^{k+1}$ gives convergence at all depths. The two equal-length cylinders give the converse and the two positive lower bounds.

## Reproduction

The [37 named roots](precision.roots) were checked in a clean Lean 4.37.0 build with warnings as errors. [The record](evidence/precision.txt) includes input hashes, type signatures, axiom reports and the proof export digest. Lean replay and hardened Lean both use the official kernel. Lean4Lean, Nanoda, con-leche and con-ron independently accepted the same export. The only axiom declarations were `propext`, `Classical.choice` and `Quot.sound`. Dependency counts include imported declarations. This is local machine verification. An independent human review of the mathematical specification remains worthwhile.

A separate [finite board comparison](compare.py) accumulates inserted sheets in physical field order. [The sample](sample.txt) matched all fields and the inserted colour at 6,139 distinct pre-cut cells over dimensions 2–6. These examples check the conventions. Neither theorem uses this test.

Keep the adjacent 11-cyclic-lean folder. Run in a fresh copy with Bash, Python 3, shasum and the pinned Lean installation. The comparison uses stock Lean. Full external replay additionally needs [these executables](evidence/toolchain.txt) beside the Lean binary. It regenerates the export in .runs and replaces the replay log.

```sh
shasum -a 256 -c SHA256SUMS.txt
bash compare.sh
bash verify.sh
```

The next numerical task is a certificate for the exact 3D and 4D shares. The dimension-independent threshold proof uses neither decimal estimates nor a conjecture about those shares.
