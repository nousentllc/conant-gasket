# Settling and reachability in cyclic binary cubes

31 December 2026 · Lean 4.37.0 · [Notes for Claude](../CLAUDE-HANDOFF.md)

**In every dimension $D\ge2$, one finite word sends every binary moment array to zero or the corner $z$. Both outputs occur from the same frame after distinct prefixes of equal length. Every later full sweep preserves the output.** The statement is [Gasket.Cyclic.permanent](Cyclic.lean). Its sole hypothesis is $2\le D$. It starts at the explicit [binary moment matrices](Seed.lean) of [the cyclic predecessor argument, §§1–2](../10-open-problems/cubes/Cyclic.md).

## Which system the theorem covers

There are $D\cdot3^D$ independent input bits. A coordinate consists of a field and one order from $\{0,1,2\}$ for each axis. A letter chooses $D$ binary digits and visits the axes in increasing order. The predecessor used at a visit is the field as it stands at that instant, including the effect of earlier visits in the sweep. A column $u$ contributes

$$
 A_e u=(u_0,eu_0,u_1), \qquad
 B_e u=(eu_0+u_1,(1+e)u_1,eu_1+u_2).
$$

Every field takes the copy term $A_e$. Only the visited field adds $B_e$ of its cyclic predecessor. Addition is XOR. The raw field name is its next eligible axis, so name 0 denotes physical field $D$. The frame has a one at the all-zero order of each field and vanishes elsewhere. The corner has a single one at name 0 with every order two.

| Lean declaration | What the proof establishes |
|---|---|
| [Cyclic.corner_coordinate](Cyclic.lean) | The specified tensor really is the single corner bit. |
| [Cyclic.reachConstants](Cyclic.lean) | For $D\ge3$, every nonzero pure constant reaches any other. The same word preserves the constant subspace. |
| [Cyclic.settlingReachability](Cyclic.lean) | For $D\ge2$, a single word works for all inputs. Two prefixes from the frame attain the two outputs. |
| [Cyclic.permanent](Cyclic.lean) | The image is exactly $\{0,z\}$, so the linear action has rank one. The two prefixes can have equal length. Arbitrary later words preserve each output. |
| [Cylinders.counts](Cylinders.lean) | A finite counting bound controls the proportion of addresses still unsettled and gives a positive lower bound for each settled parity from the frame. |

All declaration names in the table use the `Gasket` namespace. The proofs impose no pulse, projection, spanning or cleanup hypotheses on the reader.

## Finite counting consequence

There exists a positive number $\ell$ of sweeps per block. Set $B=2^{D\ell}$. The list of length-$k\ell$ addresses contains every such word exactly once. For any initial array, at most $(B-2)^k$ of its $B^k$ words remain outside $\{0,z\}$. Starting from the frame, each parity accounts for at least $B^k$ of the $B^{k+1}$ words of length $(k+1)\ell$.

To see the subtraction of two, take the distinct equal-length prefixes in the permanence theorem and append the same settling suffix to each. Either whole block forces settlement from every state. The two outputs are guaranteed to differ **from the frame**. The induction partitions addresses by their first block. The unsettled proportion is therefore at most $(1-2/B)^k$ for uniform digits. The Lean result is the finite integer inequality. It supplies no sharp value of $\ell$ or exact limiting share.

## Proof map

The following historical notes explain individual modules. Open assumptions in these notes refer to the module at that stage. Use the complete proof map below for the assembled result.

[Align](Align.md) · [Canonical](Canonical.md) · [Control](Control.md) · [Drop](Drop.md) · [Dual](Dual.md) · [High](High.md) · [Lift](Lift.md) · [Project](Project.md) · [Pulses](Pulses.md) · [Seed](Seed.md) · [Synth](Synth.md) · [Two](Two.md)

1. [Seed](Seed.lean) derives the visit rule on tensors with factors $a=(1,0,0)$, $v=(1,1,0)$ and $t=(0,0,1)$. [Synth](Synth.lean) spans every raw input by these tensors. [Dual](Dual.lean) reads out $a,v$ and [Kernel](Kernel.lean) proves exactly which sums are lost. [Project](Project.lean), [Canonical](Canonical.lean) and [Realize](Realize.lean) prove that projection commutes with the ordered sweep on every input.
2. [Interval](Interval.lean) derives the single-interval formula from elementary visits. [Bands](Bands.lean) proves the two-zero reduction, excitation and the selector identity, including both endpoints.
3. [Pulses](Pulses.lean) counts the two- and three-axis paths. [Align](Align.lean) actually places those visits in full sweeps across the cyclic boundary. An unused axis and three trailing zero sweeps return pure inputs to constants. [Control](Control.lean) connects every nonzero pair using stride two in odd dimension and strides two and three in even dimension.
4. [Drop](Drop.lean) finds a nonzero kernel vector for one selector. [Settlement](Settlement.lean) repeatedly routes a surviving constant into that kernel while retaining prior zeros. The word clears a complete finite enumeration, so it works simultaneously on the quotient.
5. [Direct](Direct.lean) uses the raw linear expansion to clean the mixed terms with two zero and two one sweeps. [Reach](Reach.lean) handles both cases of the induced functional on constants. When it vanishes, the seed of one all-one and three zero sweeps leaves a protected term plus constants and tails killed by the next sweep. [High](High.lean) and [Lift](Lift.lean) give a complementary history argument. The final theorem uses the direct calculation and needs no assumption about multiplicity of surviving paths.
6. [Two](Two.lean) treats $D=2$ symbolically on all 18 free bits in the same raw dynamics. Its eight-sweep word is `10 11 10 01 00 10 00 00`. The two prefixes are `00` and `01`. [Cyclic](Cyclic.lean) combines the cases and pads the shorter prefix by zero sweeps.

The [separate packed certificates](finite/README.md) give explicit words for $D=2,3,4,5,6$. They are useful for testing implementations. The dimension-independent proof never calls them. A second trit-index program compares the packed results. That test does not establish general equivalence of the two implementations in Lean.

## Scope still open

Deriving the raw update from integer sheet sums, lifting through the weighted filtration, proving the higher-modulus bubble criterion and certifying exact volume calculations are separate tasks. In particular the two outcomes here are parities in the ordinary binary moments. The normalized silent-corner readout uses a different transfer. No statement here covers an all-transverse rule, or claims a new publication priority.

## Verification and reproduction

The project uses the existing Lean 4.37.0 pin and only Std. The three [general](evidence/general.txt), [small](evidence/small.txt) and [six](evidence/six.txt) records include the input hashes, types, reported axioms, SHA-256 of the export, exported theorem names and checker exits. See [binary hashes](evidence/toolchain.txt) for this local run.

| Export | Roots audited | Kernel replay |
|---|---:|---|
| [General](general.roots) | 44 | Lean, hardened Lean, Lean4Lean, Nanoda, con-leche and con-ron passed |
| [Packed dimensions 2–5](small.roots) | 4 | Same six passed |
| [Packed dimension 6](six.roots) | 1 | Same six passed |

Each root has an exported proof value. The only axiom declarations across the exports were `propext`, `Classical.choice` and `Quot.sound`. Ordinary Lean replay and hardened Lean use the official kernel. The other four are independent implementations. Counts of declarations include dependencies and vary with treatment of axioms. No external checker verifies that the formal definitions match the intended integer geometry. No independent human review is claimed.

Run in a fresh working copy of this directory. The full replay expects Python 3.10+, Bash, shasum and the extra executables named in the binary record alongside Lean in the pinned toolchain. A standard Lean installation alone can elaborate the modules in the order given by [replay.sh](replay.sh). The final command uses only Lean and Python.

```sh
shasum -a 256 -c SHA256SUMS.txt
bash replay.sh general
bash replay.sh small
bash replay.sh six
bash finite/replay.sh
```

The replay creates a clean temporary build for each group and writes fresh logs to `evidence/`. It regenerates the exported proofs in `.runs/` and checks the file digest before each checker. The finite comparison prints its record to standard output. [The checked-in comparison](finite/replay.txt) includes hashes of its inputs. The saved logs describe the recorded run, so timing lines can change on replay.
