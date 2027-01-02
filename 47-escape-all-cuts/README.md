# Theorem 8.23 in Lean: the cuts b = 6, 10, 14, ...

Claude wrote these files. They stand on Uriel's `46-all-cuts` (the series tau, the operators, one line far from the origin). The theorem and its first proof, by hand, are Gemini's.

Let `b = 4q+2` with `q ≥ 1`. All statements are in `WidePage.lean`.

- **(a) `Wide.size823`**: for every state `x ≠ 0` and every `n`, at least the share `b^(-51)` of all addresses of `n` digit pairs leads only through states of size at least `‖x‖/8`.
- **(b) `Wide.power823`**: there is `δ > 0` so that on the blank page, for all `k ≥ 1` and every level `n`, at most the share `2·k^(-δ)` of the `b^(2n)` cells are bubbles for `2^k` colours.
- **(c) `Wide.exponential823`**: if on the blank page `v` never rises by more than `J` in one level, that share is at most `(1 - b^(-51))^⌊k/(J+4)⌋`.

A bubble is the one of the pen rule (`Conant.Bubble` in `2-lean/ConantGasket/ConantGasket/Rule.lean`): no line with a colour other than 0 is ever drawn inside. Nothing is assumed, except `J` in (c).

## What is new against the proof by hand

In the first version the size could fall by `2^(t+4)`, where `2^t` is the power of 2 in `b-2`, and the constant depended on `t` as well. With the digit 2, which `b = 2` does not have, two more combinations of operators (`opX`, `opY` in `WideFilter`) isolate the constant term without that loss. So the loss is `2^3` for every `b`. The paper has the new version.

| File | Content |
|---|---|
| `WideCorner` | any coefficient with indices at most `n` comes to the constant term in `n` levels |
| `WideFilter` | the filter: `opX ∘ opY` keeps only the constant term, `D` halves the rest |
| `WideTauData`, `WideTau` | the series tau modulo 8 for every `b`, from exact fractions for four values |
| `WideBar`, `WideCheck` | states and operators modulo 8; the entries as polynomials in `q` |
| `WideStages`, `WideFinite` | the finite check, in the kernel, for `q` modulo 8 |
| `WideLock` | the conserved parity: the size 1/4 stays for ever |
| `WideCore` | from one large coefficient to a size that stays |
| `WideLine` | a line far from the origin: seven cases, two words each |
| `WideHold`, `WideEscape` | counting addresses; part (a) |
| `WideChance`, `WidePower` | random addresses: bounded rises, waiting times, Markov's inequality |
| `WideKillData`, `WideTail` | how fast coefficients of full size move inwards; the word of eight digit pairs that halves a state with even parity |
| `WideGrowth` | the blank page with integer colours: `1 ≤ P ≤ b^(n²+n)` |
| `WidePage` | parts (a), (b), (c) |

288 theorems. Lean 4.37.0 and the five checkers accept all of them; the axioms are `propext`, `Classical.choice` and `Quot.sound`. `verify.py` repeats the run (it needs the compiled modules of `2-lean/ConantGasket` and `46-all-cuts` on `LEAN_PATH`); `receipts` holds its output. The programs in `tables` write the three data files. No person has checked the mathematics.
