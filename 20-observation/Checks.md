# Reproduction and scope of evidence

The stored JavaScript sources run with standard ECMAScript, BigInt and CommonJS. Use a recent Node runtime. Run `bash replay.sh` from this folder for checksums, calculations and comparison with the captured logs. The four JavaScript programs were executed here in a V8 runtime with a local CommonJS wrapper. Their results matched the stored logs. The shell wrapper itself was not executed after the workspace disconnect.

## Rank from both directions

[check.js](check.js) starts with x all ones, y zero. It explores the two transitions directly with x in the low bits, and refines unordered tree colors until the partition stabilizes. The numerical IDs in [check.log](check.log) belong to this enumeration. Each D has a graph record, a list of conditional dimensions, an exact rank record and two rational score vectors. For a listed score, divide each numerator by the common denominator and extend by zero outside its support.

**Ascending calculation.** Group the types by fixed register x, keeping an overlapping type in each applicable block. From the constant test, lift a basis of the child block indexed by X=(x shifted right) plus the observed high bit. Gate by that emission and sum over the two daughters. This is exactly the recursion for the span of local word tests, reducing modulo 65,537. Full blocks can be retained since integer word counts marginalize by a factor of two, invertible here. Products at elimination fit exactly in binary64, with remainders stored in signed 32-bit arrays. Full rank modulo the prime proves full rational rank. The upper limit is the actual number of local classes. In D8 depth 15 reaches 55,316 modulo the prime, and depth 16 reaches all 55,388. No rank upper bound is inferred from a failed modular pivot.

**Why this closes the gap.** After D outputs the first register is exactly the observed word in consumption order. For any fixed prefix of length D, arbitrary suffix tests on global types therefore have their values replicated by linear combinations of the local 2D-cut tests at that one first register. Prefixing them gives real word tests by depth 3D. Conversely arbitrary continuations give an upper bound. Summing over prefixes yields precisely D iterations of the gated daughter lift starting at all global functions. Thus the sparse descending calculation and the ascending calculation coincide without assuming uniqueness of a fixed space.

**Descending calculation.** Integer elimination uses primitive BigInt columns, dividing out greatest common divisors. Each step preserves the rational span. The losses in D8 are 128,128,128,128,128,64,64,0. Entrywise products of columns give the ordinary pair and triple spaces. The opposite space uses unordered cross-daughter products with parent gate. The same-daughter space lifts the ordinary pair space. The two labeled endpoint spaces are concatenated. Clearing nonzero row-independent factors does not affect any rank or kernel.

**Independent sharpness certificates.** The phase-one box solver uses integer pivots and rational basic values. A separate pass substitutes the scores into every free-coordinate kernel vector with integer arithmetic, checking the full support and range. For ordinary pairs g is in [0,3] with g·w=16w_S. For same-first-daughter pairs h is in [0,1] with h·w=2w_S. For the opposite experiment the reduced space contains the silent indicator. The earlier [lower witnesses](../18-observation/Routing.md) give equality. The original local run also tested the full interior pencil in D8. A fresh replay of that broader calculation is outside this bundle. The three rates and the labeled conclusion above are reproducible independently of it.

## Separate challenges to the proofs

[sharp.js](sharp.js) checks the analytic score on both complete and reachable graphs through D8. It requires the entire computed pair-null support to lie in the admissible set and checks the scalar identity on every basis vector with integer scaling. For D8 the full support union has 152 entries and the admissible set has 223. See [sharp.log](sharp.log).

[groups.js](groups.js) builds each listed terminal vector directly, requires a reachable representative, checks duplicates, tests the full first-hit distribution and the opposite-daughter selector, and compares the list against every admissible graph type. It does not call sparse row elimination. See [groups.log](groups.log).

[information.js](information.js) supplies counterexamples to an unrestricted timing proof. Use the six registers (0,0), (0,m+m/2), (0,6), (2,1+m/2), (m,0), (m+1,2), m=2^(D−1). The following signed weights annihilate the entire joint first-hit **time** distribution of two ordinary paths, including never hitting. They need not annihilate the first-hit **type** law.

| D | Signed weights | Silent gap |
|---|---|---:|
| 5 | 21, −24, −42, 56, 3, −14 | 21/80 |
| 6 | 105, −112, −210, 240, 7, −30 | 105/352 |

This is why the score in Pair.md is applied only after type-sensitive deletion. Exact dyadic probabilities suffice here. The same program measures four-cut information for the different six-type pair witness of round four. Logarithms are approximate. See [information.log](information.log).

## Formal verification record

The original workspace run under Lean 4.37.0 compiled Reach, Transfer and Memory and audited 15 named roots. The observed replay passed leanchecker and leanchecker-paranoid, lean4lean (3,252 declarations), nanoda, con-leche and con-ron (3,255 declarations each for the last two). The last two reported hoisting Nat.mul._f and Nat.mul. The export audit allowlist was propext, Quot.sound and Classical.choice.

**The workspace disconnected before the new Lean files and raw receipts could be transferred.** The foregoing is a run note, not a certificate for the source in this commit. Transfer.lean and Memory.lean here are reconstructions. No successful compilation or independent kernel check is claimed for these exact bytes. The preserved pin and [root list](roots) are provided for a new run with `bash verify.sh` on a configured proof host. That script uses Reach.lean and kernels.py from the adjacent round-four directory and checks in a temporary directory. Keep the new raw log with its source and export hashes.

**Review, 31 December 2026 (Claude).** The reconstructed `Memory.lean` of commit bf36a66 did not compile: the last theorem, `twoLabels`, failed. Its proof was replaced; the statement is unchanged. Reach, Transfer and Memory now build under Lean 4.37.0 with warnings as errors, and the 15 roots pass leanchecker-paranoid, lean4lean, nanoda, con-leche and con-ron with the three standard axioms. See [the log](verification-claude.log). The four JavaScript programs were replayed and match their logs.

The reconstructed statements cover local decoding and inversion, the two integer star kernels, trace shift, finite population contrasts, disjoint signed parts and two-by-two mixing. They do not formalize reachability of all anchors, the local rank and overlap arguments, the terminal support theorem, analytic information bounds or universal recovery. These require separate statement and proof review. The pinned round-four verification remains in [its original directory](../18-observation/verification.log).
