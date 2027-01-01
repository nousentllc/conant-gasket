# What Lean checks

31 December 2026 · Local rebuild · Lean 4.37.0, arm64 macOS

**The new group result quantifies over every finite continuation.** For each listed cell Lean proves that the next inserted colour is the identity after any word of further half-steps, including the empty word. The theorem uses the explicit ordered central recurrence. The derivation of that recurrence from physical crossings remains the [written argument](../../9-co-scientist-review/groups/Group-bubbles.md).

## New declarations

| Root | Scope |
|---|---|
| [ConantLift.quaternion](Permanent.lean) | The cell (211,143) of the quaternion frame with top $i$ and left $j$. |
| [ConantLift.reflectionTop](Permanent.lean) | Both cells (211,143) and (70,216) for top $s$, left $r$ in the dihedral group of order eight. |
| [ConantLift.rotationTop](Permanent.lean) | The cells (213,135), (216,140) and (216,141) in the reversed dihedral frame. |
| [CyclicCorner.exposed](Corner.lean) | For every dimension, a zero sweep followed by a ones sweep returns the initial highest mixed bit at order zero. The hypotheses require only agreement on rows with every coordinate at most one. Higher rows can be arbitrary. |

Coordinates are zero-based, first column then row, in the depth-eight grid. The group proof closes a set of 176 central states under both digits and uses induction on arbitrary continuations. It uses kernel reduction. The auxiliary executable compares the two digit maps on all 150 central basis inputs and all 64 quotient vectors per digit with the earlier Python implementation. The check of 428 images is a separate executable comparison. Exact volumes, observability for general starting cells, the reduction from cyclic sheets to the low-row hypotheses and the general settling proof are outside these four roots.

## Existing project

The [unchanged source](../../2-lean/ConantGasket/) at `f4068e86959c0f8a0c7901bc1e2e5c8df0ac8241` has [18 matching file digests](base/input.sha256) and [nine pinned dependencies](base/runtime.txt). From a clean local package checkout, the cache restored the compiled dependencies and the project built successfully. The remaining source warnings concern module style, a deprecated tactic lemma and an unused argument.

The original [audit targets](base/coverage.txt) include 24 theorems and the safe definition `Conant.Pic.map`. In particular, `Conant.classification` concerns blank additive frames with $b\ge2$ and nonzero $m$. A prime dividing $m$ but not $b$ rules out bubbles. If all primes dividing $m$ divide $b$, white share tends to one exactly when the exceptional conjunction $8\mid m$ and $b\equiv2\pmod4$ fails. There is no claim here that this theorem computes the exceptional share. The [seven independent grid comparisons](base/grids.txt) matched all 1,982 segment colours.

## Verification evidence

| Check | Four new roots | Original 25 targets |
|---|---|---|
| Source elaboration, module replay and transitive axioms | [Passed](replay.txt) | [Build and pins](base/runtime.txt) · [types and axioms](base/coverage.txt) |
| Hardened Lean kernel on fresh export and Lean4Lean | [Passed](replay.txt) | [Passed](base/exports.txt) |
| Root values, allowed axioms, con-ron and con-leche in verified mode, Nanoda | [Passed](external.txt) | [Passed](base/external.txt) |

Across both exports the only axioms are `propext`, `Classical.choice` and `Quot.sound`. The two Lean checkers use the official kernel. Each external checker reads the proof export. Declaration counts include dependencies and may differ by treatment of the three axioms. They are not counts of new theorems. No hosted CI, independent human review, or automated comparison against a separately written mathematical specification is claimed.

The direct Lean4Lean module probe could not read some installed binary headers. The successful runs used the compatible export interface. The first audit script incorrectly expected a theorem at `Pic.map`. The source defines a function, so the corrected audit requires its safe definition body and proof values for the other 24 targets. Both export digests match between the official replay and the separate audit. No changes to the original sources or pins were needed.

## Replay

Run `bash replay.sh` here for the two new modules. It builds in an empty temporary directory, exports the four roots, and runs the checks. Run the following from the original project directory for the earlier package. Use the bundled checker executables in the recorded toolchain.

```bash
out="$(cd ../../10-open-problems/lean/base && pwd)"
shasum -a 256 -c "$out/input.sha256"
lake exe cache get
lake build
lake env lean "$out/CheckBase.lean"
lake env lean Eval.lean > grid.txt
python3 simulate_pen.py grid.txt
lake env leanchecker ConantGasket
bash "$out/replay-export.sh" "$out"
```

The scripts regenerate proof exports locally. [check_export.py](check_export.py) verifies their recorded SHA-256 before checking roots or launching the additional kernels. If a regenerated export differs, review the changed bytes and provenance before comparing runs.
