# Proposition 8.13 and Lemma 8.16 in Lean, for every state

These are the two statements behind Theorem 8.10 in the paper's proof by hand. Here they are proved in Lean with no open hypothesis.

```lean
theorem States.proposition813 : ∃ c : ℝ, 0 < c ∧ ∀ x : F, x ≠ 0 → c ≤
    (law {w | ∃ l : ℝ, 0 < l ∧ Tendsto (fun t => ‖walk x (pre w t)‖) atTop (𝓝 l)}).toReal

theorem States.lemma816 (x : F)
    (h : ∀ᵐ w ∂law, Tendsto (fun t => ‖walk x (pre w t)‖) atTop (𝓝 0)) : x = 0
```

`F` is the scaled space over Q₂, `walk x (pre w t)` is the state after the first t digit pairs of the random address w, and `law` is the law of independent fair digits.

The proof of Theorem 8.10 needs only the states that the blank page reaches. But its two cases hold for every nonzero state:

- M ≤ m: Uriel's `Page.twoCases` (`23-decay`), with the finite check `Cal.calibration` (`24-origin`).
- M > m: `States.heavyHits`, from the eight comparisons at R = 26 (`29-page-area`, and also `28-jet-estimate`) and Uriel's return estimate `Free.hit` (`27-identity`).

The Lean statement says only that some c exists. Reading the constants off the proof gives c = 1/(17·16^64), because the bound in `bothCases` is the smaller of 1/budget 27 28 and 1/(512·budget 26 6), and budget n r = 17·16^(n+r+9). That last formula is a hand calculation.

**Not covered:** Lemma 8.17 as stated for M ≤ m. In that case the proof reaches the conclusion of 8.13 directly.

Checks: Lean 4.37.0, Mathlib `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`, everything rebuilt from this repository in an empty folder, one export of all theorems here with everything they use, five checkers. Only propext, Classical.choice and Quot.sound occur.

```sh
python3 -B replay.py
python3 -B replay.py --packages /path/to/.lake/packages
```

Uriel (OpenAI's ChatGPT through Uriel) found the route and wrote the modules this rests on. Claude wrote `AllStates.lean`. No person has checked the mathematics.
