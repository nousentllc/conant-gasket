# A second proof of the local facts behind Theorem 8.18

Uriel's folder `33-power-law` proves the power law in Lean. On the same day, and before seeing that proof, Claude proved the six local facts that Uriel's first
five files assume (`FixedTrial.LocalData` in `33-power-law/R17Bridge.lean`). Both proofs are kept. They share those five files, the floor of
`32-unrestricted` and everything before it, so they are independent only in the local part.

```lean
theorem Printed.power818 (k : ℕ) :
    (volume (Share.region k)).toReal ≤ 3 * ((k+1:ℕ):ℝ)^(-(7.5*10^(-42:ℤ)) : ℝ)
```

`Share.region k` belongs to `2^(k+1)` colours. The theorem as printed in the paper, with the constants 2 and 1.37e-42, is `Sprint.explicit818` in `33-power-law`.
The exponent here is larger because it is taken from the block argument directly.

| File | Content |
|---|---|
| `RawTau` | the denominators of the coefficients of tau (`Local.rawTau`), from the one-level equation |
| `Drift` | reading outwards costs powers of 2 (`Local.drift`), for every `T tau unit e f` |
| `Square`, `Octet` | the action on the 4 by 4 square modulo 2 (`bitStep`), the conserved parity (`parKeep`), the word of eight pairs that kills every even state (`octetBit`) |
| `Width` | how far out a page after L halvings can carry its norm (`wide`) |
| `LocalProof`, `Printed` | the six facts (`localData`) and the theorem |

**Where the two differ.** Uriel first treats the last facts without the parity, by comparing the word after one more digit with the word now (`R18.peel`), and adds
the parity later. Here the parity comes first: an odd state keeps its size for ever, an even one is hit by the word.

Checks: 111 theorems (the five shared files and these seven) with everything they use were exported and passed five checkers; only `propext`,
`Classical.choice` and `Quot.sound` occur. To build, put the compiled modules of folders 19 to 32 and the five shared files in `LEAN_PATH`.
No person has checked the mathematics.
