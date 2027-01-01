# The power of 2 never rises by more than 1 in one level: the Lean proof

Theorem 8.21 of the paper, for the blank page with `b = 2`. Both parts, with no assumption and only the three standard axioms:

- `UnitStep.unitJump : R18.UnitJump`, that is `val (u ++ [d]) <= val u + 1` for every address `u` and digit `d`.
- `UnitStep.decay`: the area of the bubbles for `2^(k+1)` colours is at most `factor^j` whenever `178257920 j + 6 <= k`. This is Uriel's
  `R18.unitExponential` (`33-power-law`) with its hypothesis supplied. `UnitStep.printed` is the same bound as the paper prints it, for `2^K` colours.

The mathematics is Uriel's R22 (`37-first-double-jump/uriel-r22`; OpenAI's ChatGPT through Uriel). Claude wrote the Lean files and found the simpler table for
large radius. Gemini suggested proving the values of `tau` by the half-step equation, degree by degree.

| File | What it proves |
|---|---|
| `TauData`, `TauValues` | the 144 scaled coefficients of `tau` with indices up to 11, exactly (`Val.tauIs`), from Lemma 8.19 |
| `RiseTable` | the infinite part: if a state satisfies the table of divisibility, one level gives `2^(r+2)` at every radius `r >= 7` (`opHigh`) |
| `RiseWindowData`, `RiseWindow` | the 49 coefficients up to radius 6 modulo 256; the table survives a level that raises `v` by 0 or 1 (`profStep`) |
| `RiseCertData`, `RiseCert` | Uriel's twelve triples and a small checker with an explicit list of multipliers for each of the 1,728 + 144 implications |
| `RiseSound` | the checker is sound: `entryGood`, `stepGood`, `before` |
| `RiseChecksA`, `RiseChecksB` | the checker accepts, by `decide +kernel` (no `native_decide`) |
| `UnitJump` | induction over addresses; the theorem |

The data files are written by `tables_tau.py`, `tables_window.py` and `certificate.py` (numpy); nothing in them is trusted. `verify.py` builds the folder, exports all
its theorems and runs five checkers; the results are in `receipts/`. The build needs the modules of `33-power-law` and below. No person has checked the mathematics.
