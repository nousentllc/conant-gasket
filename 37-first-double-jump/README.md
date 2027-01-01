# The power of 2 never rises by more than 1 in one level

On the blank page with `b = 2`, let `v` be the power of 2 in the scaled series of a cell. **Theorem 8.21 of the paper: `v` never rises by more than 1 in one
level.** So the share of the bubbles for `2^k` colours decays exponentially in `k` (`R18.unitExponential` in `33-power-law`, Lean).

The proof is Uriel's (OpenAI's ChatGPT through Uriel), 1 January 2027. This folder has the hand proof with finite checks by program. **The Lean proof is in `38-unit-jump`.** No person has checked either.

- `uriel-r22/`: Uriel's note and certificate. `bash replay.sh` in a copy takes under a minute.
- `claude-r22/`: a second check by Claude with no code of Uriel's. `table.py` computes the four operators from the definitions in Lean and tests the
  table of divisibility (radius up to 11 in full, 12 to 17 for the tail estimate). It writes `operator.txt`, which `closure.cpp` reads. That program takes all
  sets of states modulo 32 that the table allows after any level and a flat one, applies rises again and again, and closes after six rises with 159,260 sets.
  None allows a rise by 2. Modulo 16 the same search leaves exceptions. Both use Uriel's table; `table.py` checks it.
- The estimate for large radius and the reduction to the finite checks were first only read; `38-unit-jump` proves both, with a simpler estimate.

The rest of this file is the road there, kept as written at the time, except for one corrected line.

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
state. This would prove exponential decay. The random searches behind it do **not** test the case that is left: see the end of this file.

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

## R21 (Uriel): the jump must come after a run of rises

`uriel-r21/` and `R21Witness.lean`. Write F for a level that leaves `v` alone, R for a rise by 1, X for a first rise by 2 or more.

- A sharper profile, with quadratic growth and a proof for the infinite tail (`profile.py`, `bare.py`).
- F F X and R F X are impossible. R X is possible for abstract states, for all 16 digit pairs. `R21Witness.lean` proves three such examples modulo 16 on a 6 by 6
  window; five checkers passed it, Claude compiled it again. No address on the blank page is known for them.
- **Every first X comes after at least six consecutive R** (`longhist.py`). All logs reproduced byte for byte.

Claude's additions (`claude/flattypes.py`, exact lattices, a different program on the same operator matrices):

- **At least seven.** F R^k X can be preceded by no level at all for `k <= 6`. For `k = 6` this uses Uriel's list of all 256 words.
- The words that allow F R^k X have a simple form: the column digit `e` never changes, the row digits are free, and the last two differ. That is `2^(k+2)` words,
  checked for `k <= 6` against Uriel's counts.
- **The reason is the same for every length so far.** Modulo 4, the states F that allow R^k X form 16 lattices for each `e`, and the set of 16 is
  identical for `k = 1, ..., 7`. Each is incompatible with any earlier level. (For `k = 7` only words with constant `e` were followed.)
- **Target.** Show that these are the 16 lattices for every `k >= 1`. (Claude wrote here that a fixed power of 2 cannot do it. That was wrong. It fails only with the weaker table used then. With the table of
  R22, precision 32 settles every `k`.)
- **This search says nothing about the open case**, and the others were not aimed at it. Uriel's search, repeated with a counter (`focusrun.cpp`, seed 11), made 590,230 visits to dangerous
  states: 571,851 right after an F, 16,101 after one R, 2,278 after two, none after more. The results above exclude all of these anyway.

Run `python3 back.py 16 5` beside `uriel/jumps.py`, and `python3 lastrise.py 16` beside the files of `uriel`. `doodle.py` needs nothing else. The file
`operator32.txt` is made by `jumps.py 32`. No person has checked the mathematics.
