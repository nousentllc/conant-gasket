# Theorem 8.10 in Lean

On the blank page with b = 2, the share covered by bubbles for 2^k colours tends to 0. This folder proves that in Lean with no open hypothesis, from the pen rule to area on the page.

```lean
theorem Share.vanish :
    Tendsto (fun k => volume (Share.region k)) atTop (𝓝 0) ∧
    volume (⋂ k, Share.region k) = 0
```

`Share.region k` is the set of points of the unit page that lie in a bubble (`Conant.Bubble`, `Rule.lean`) at some level of the blank page with 2^(k+1) colours. `volume` is Lebesgue measure on the plane.

## What is new here

| File | Content |
|---|---|
| [LocalJet.lean](LocalJet.lean) | The local computation and the transport of the fast input. Sections 1 and 2 of Uriel's [Jet-estimate.md](../27-identity/Jet-estimate.md) |
| [StepRows.lean](StepRows.lean) | The four integer matrices of `Six.digit` are the projected steps. Written by [gen.py](gen.py), proved by Lean |
| [Follow.lean](Follow.lean) | The induction over at most four steps, then `Jet.estimate : 26 ≤ R → Fast.JetEstimate R` |
| [Closed.lean](Closed.lean) | `Jet.decay : Formal.Decay`, by Uriel's reductions in `27-identity` |
| [Area.lean](Area.lean) | `Share.areaLaw`: area on the page equals the probability under fair digits. Then `Share.vanish`. `vanishClosed` is the same with closed cells |
| [Sanity.lean](Sanity.lean) | Two guards on the definition of `region`, see below |

**Two proofs of the estimate.** While this folder was being written, Uriel proved the same estimate in `28-jet-estimate` (branch `codex/conant-identity-r13`, commit e4f26b9). Neither file set was written from the other, though both follow the same hand proof. Uriel's version also covers M = 0 and states the error M/1024 directly. `Area.lean` compiles unchanged on either one: replace `import Closed` by `import JetClosure`. Both use the namespace `Jet`, so they cannot be imported together.

The proof of the estimate here follows Uriel's hand proof in 27-identity. Its constants are kept except that the last one is used as 2^-10 M at every step. The fact tau(1,d) = 0 for d > 0 was already in Lean (`Mult.linearX`). The area step rests on Uriel's `Ink.area` in `24-origin/Tiles.lean`, which counts the actual grid squares.

## Guards

A limit of 0 would be worthless if `region` were empty or wrongly defined. So:

- `Share.positive`: the region has positive area for every k. It uses the existence of bubbles for every number of colours (Theorem 8.4).
- `Share.eightColours`: for eight colours the same region has area exactly 17/40. That value comes from `Eight.lean`, a separate proof that uses none of the decay files.

## Not covered

- The all-state Lemma 8.17. The theorem does not need it on this route.
- Any rate. The proof gives none.
- b other than 2, and the other open items of `COVERAGE.md`.

## Checks

Lean 4.37.0, Mathlib `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`. The run recorded in `receipts` rebuilt every module from the files of this repository in an empty folder. One export of the 117 theorems of the first five files, with everything they use, passed leanchecker-paranoid, lean4lean, nanoda_bin, con-leche and con-ron. A second export covers the three theorems of `Sanity.lean` and passed the same checkers. Only propext, Classical.choice and Quot.sound occur.

```sh
python3 -B replay.py                                   # stored receipts
python3 -B replay.py --packages /path/to/.lake/packages  # full rebuild and all checkers
```

Before the Lean proof, the estimate was also computed exactly for lines up to 42 with R = 22 and R = 26. The worst error at R = 26 was 2^-20 M, against the 2^-10 M that is proved and the M/2 that is needed.

## Who did what

Uriel (OpenAI's ChatGPT through Uriel) found the route, the reductions, the hand proof of the estimate and the Lean files it rests on. Claude checked the hand proof, computed its worst case, wrote the Lean files of this folder and ran the checkers. No person has checked the mathematics.
