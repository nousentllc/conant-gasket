# From proofs by hand to Lean

Statements of the two papers that had only been proved by hand. Gemini (Google's AI Co-Scientist) wrote the plan, Claude the files. Lean 4.37.0,
Mathlib `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`. Except where noted, everything starts from the pen rule in `2-lean/ConantGasket/ConantGasket/Rule.lean`.

| File | Statement | Main theorems |
|---|---|---|
| `Doubling`, `DoublingArea` | Corollary 8.6: every doubling loses area | `Conant.Doubling.exists_strict`, `area_strict` |
| `Waiting` | Corollaries 6.3 and 6.4: waiting time `q + 1`, continued fractions | `Conant.Waiting.line_within`, `sharp`, `continued_fraction` |
| `Mirror`, `Trains` | Proposition 5.4(b), Corollary 5.5 | `Conant.Mirror.same_iff`, `Conant.Trains.trains` |
| `Blanking` | Corollary 7.2 and the two strokes | `Conant.Blanking.blanking_frame`, `two_strokes` |
| `Twins` | Theorem 11.2, and the "same points" half of Theorem 11.1 | `Conant.Twins.twins`, `twins_central`, `quaternion_dihedral` |
| `WiringLock`, `WiringBridge` | Companion, Theorem 3.2 | `WiringLock.wiring_lock` |
| `Rational`, `Quadrant`, `Series`, `NotAutomatic` | Theorem 10.3 without the count `k^2+k+2` | `Blank.independent`, `Blank.not_automatic` |

**Definitions to read first.** What Lean cannot check is whether these say what the papers say.

- `Waiting.Empty`: no line strictly inside the cell during the next `N` levels. `fraction`: the continued fraction.
- `Mirror.Same`: the lines inside two cells are mirror images (left-right, top-bottom or both) at every later level.
- `Twins.GPic`, `gstep`: the rule for labels in a group. A label is the ordered product along the ray, each new factor on the right. `white h v` is
  a set of points of the plane; the theorem is about Lebesgue measure.
- `WiringLock.cut`, `Hears`, `Silent`: equation (2) and the definitions of Section 3 of the companion. `WiringBridge.same_cut` shows that for the ring
  `1 -> 2 -> ... -> D -> 1` the cut is the one in `25-grid` on which Theorem 11.5 rests.
- `Quad.page`: the infinite page. `page_level` says that its corner of size `b^n` is the blank page after `n` levels.
- `Blank.kernel`: the `b`-kernel. That a picture is `b`-automatic exactly if its kernel is finite is the standard criterion and is not proved here.

**What changed in the papers.** In the proof that Corollary 6.3 is sharp, the step from one level to the next needs all sums `X^a Y^i P`, `X^a Y^i R`,
not only `Y^i P` and `Y^i T_e`. The statement was right.

**Not covered.** Uniqueness in Proposition 5.4(a) is only in `2-lean/ConantExtensions.lean`. The count in Theorem 10.3 needs Theorem 10.1, which is not
in Lean. The value of the area in Theorem 11.1 is a computation.

Checks: `verify.py` builds the files, prints statements and axioms, exports all theorems with everything they use and runs five checkers. Its output
is in `receipts`. It needs the compiled modules of `ConantGasket` and, for `WiringBridge`, of `25-grid` and `22-cut-order` in `LEAN_PATH`.
No person has checked the mathematics.
