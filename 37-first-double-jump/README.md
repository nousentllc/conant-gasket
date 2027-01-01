# What a first double jump would need

On the blank page with `b = 2`, let `v` be the power of 2 in the scaled series of a cell. If `v` never rises by more than 1 in one level, the share
of the bubbles for `2^k` colours decays exponentially (`R18.unitExponential` in `33-power-law`). **That is not proved, here or elsewhere.** This folder
narrows down what the first counterexample would look like. Most of it is by Uriel (OpenAI's ChatGPT through Uriel); `claude/` is by Claude.

## In Lean (Uriel)

`R20Fee.lean`: `Sharp.decays`, a better bound for the coefficients of `tau`. `R20Drift.lean`: `Sharp.entry`, `Sharp.drift` (`S' <= max(0, S + dv - 1)` on
the blank page) and `Sharp.zeroPot` (`S = 0` as long as no level raised `v` by more than 1). Exported and passed by five checkers (`uriel/receipts`);
Claude compiled both files again.

## By hand with finite checks (Uriel), not in Lean

Digits are written `2e + f`. Divide the state by `2^v`. Up to the first larger rise:

1. **Profile.** The coefficient at `(a,c)` is divisible by a fixed power of 2 (`rows20.py`): `2^(r-1)` for `r = max(a,c) >= 4`, with four exceptions. So 13
   coefficients matter modulo 4.
2. **Parity.** The only odd ones are `(0,1)` and, if `e = 1`, `(1,1)`. Moreover `c32 = 2 mod 4`.
3. **Nine equations** over F2 for the second binary digits `h` of the 13 coefficients, necessary and sufficient:
   `h00 = h10 = h23 = 0`, `h22 = h32 = 1`, `h11 + e h01 = e`, `h12 + e h02 = 1`, `h21 + f h20 = e`, `h31 + f h30 = 0`.
4. Two levels without a rise cannot come just before it.

**Conjecture (Uriel).** Put `A = h11 + e h01 + e + h12 + e h02 + 1 + f (h10 + e h00)` and `B = h31 + f h30`. On the blank page `(A,B)` is never `(0,0)` at such a
state. This would prove exponential decay. It rests on 295,189 visits in one random search (590,378 pairs of state and digit), which is evidence, not proof.

## Added by Claude

- All logs of `uriel/reproduce.sh` were reproduced byte for byte.
- **The level just before must itself raise `v`** (beyond the first two levels). Item 4 left open a rise followed by one level without; that is impossible too.
  Shown in two ways: `depth2.py` pulls the conditions back, `lastrise.py` pushes the states after a rise forward, with Uriel's own target set.
- The conjecture held in three new searches with other random numbers (`focus-11.log`, `-22`, `-33`; `./focus 60000 11` and so on): 1,773,835 more visits in
  118,393,467 steps, no exception, and the same 96 patterns for each digit.
- **Looking further back does not finish the proof so far.** `back.py` counts the histories of `n` levels that divisibility alone allows: 5, 13, 23, 59, 149 for
  `n = 1..5`, for each last digit, and 373 for `n = 6` and the last digit 0. The number grows, so a proof has to use something else about the blank page.
- `doodle.py` draws a doodle with integer colours for which one level raises `v` from 3 to 5, from the pen rule alone. That `v` can rise by any amount for
  doodles was known from Gemini's examples. So a proof must use the blank page.

Run `python3 back.py 16 5` beside `uriel/jumps.py`, and `python3 lastrise.py 16` beside the files of `uriel`. `doodle.py` needs nothing else. The file
`operator32.txt` is made by `jumps.py 32`. No person has checked the mathematics.
