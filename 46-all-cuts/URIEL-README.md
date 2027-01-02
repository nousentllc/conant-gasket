# Theorem 8.23 | τ and the scaled entries

For every natural q, set b = 4q+2. The derivation includes b = 2 and hence all q ≥ 1 required by the theorem. The field is the project's K = ℚ_[2]. See Tau-proof.md for the argument and WITNESSES.md for the separate numerical correction.

## What Lean proves

| Claim | Declarations |
|---|---|
| Inverse increment and ε with denominator bounds | Cut.rootLaw, Cut.epsilonLaw, Cut.rootB, Cut.epsB, Cut.boundP |
| Existence and uniqueness of the half-step solution | CutEq.halfLaw, CutEq.uniqueHalf, CutEq.rotRead |
| Weighted series in the project's space F, raw coefficients, unit norm and (T) | Cut.goesZero, Cut.rawEq, Cut.unit, Cut.decays, Cut.boundT |
| Rational operator identity after clearing denominators, both digit differences | CutOps.jLaw, CutOps.sDiff, CutOps.jDiff |
| Actual matrix entries on normalized monomials, including exact division | CutOps.matrixJ, CutOps.matrixS, CutOps.rawSuper |
| Substitution and transfer for arbitrary formal P and R under the displayed series update | CutShift.undoRoot, CutShift.epsPull, CutShift.star, CutShift.child, CutShift.colour |

The stronger estimate replaces the finite divisibility test for (T). It does not prove all congruences in b or replace the later corner certificate. The series recurrence uses the b-th root in each variable. The square-root wording in the inherited comment in CutTau refers to its halving antecedent. The underlying cost lemmas come from 23-decay, and the formal power series interface comes from 27-identity. The earlier REVIEW.md is preserved as the historical hand audit. Its outstanding formal scope is superseded here.

The child theorem takes the series updates as definitions. It does not derive them from a general-b pen trajectory. The full transfer norm on the weighted space, the later descent, filter and probability statements, and Theorem 8.23 as a whole are outside these checked roots. No jump bound is assumed.

## Verification

The clean build recompiled all nine project files in an empty temporary folder against the previously compiled Conant dependency tree. The 65 prerequisite sources are in prior, in dependency order, with hashes of the imported Conant objects in prior-objects.sha256. The project environment records mathlib b19a33db3379b26e9dd8e640ee93c4f0548fca0a in the 24-origin replay. The available staged cache has no mathlib Git checkout to independently confirm its revision. Lean 4.37.0 was verified directly.

Audit46.txt records 118 named roots, including the original entry lemmas. The export contains proof bodies for all 118. Only propext, Classical.choice and Quot.sound occur as axioms. Audit46.kernels records exit 0 from leanchecker-paranoid, lean4lean, nanoda_bin, con-leche and con-ron. These checks share one export and do not review the mathematical interpretation of the definitions.

The full archive includes Audit46.jsonl. Check its SHA-256 against export.sha256. To replay the archived proof with the five binaries from the pinned Lean installation, run the following from this directory.

```sh
shasum -a 256 -c export.sha256
python3 -I kernels.py Audit46.jsonl "$(cut -d ' ' -f1 export.sha256)" $(sed -n 's/^#print axioms //p' Audit46.lean)
```

For a source rebuild use the staged layout described in env46. Set CONANT_BASE to a directory containing Identity.olean, the prerequisite modules, .lake/build/lib/lean/Mathlib and the packages under .lake/packages. Set LEAN_HOME if the toolchain is outside the default elan directory. With that environment, run the following.

```sh
. ./env46
python3 -I clean46.py
python3 -I jumps.py
```

The optional REBUILD_PRIOR=1 sh replay46.sh rebuilds prerequisite sources as well. The --export option to replay46.sh regenerates the local export and receipts, so use a working copy. Large mathlib build artifacts are excluded. The jumps are computation with a separate truncation argument and are outside Lean. Development included a timeout in xRule. Splitting it into liftX, xOnly and xRule resolved the failure. This is a private checkpoint.
