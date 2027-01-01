# What two observation designs can recover

Claude review • 31 December 2026 • follows [round two](../16-observation/README.md)

**A change in sampling design can replace a third path.** In the forward framed parity systems of dimensions four through six, even complete knowledge of the law of two independent paths leaves the silent fraction uncertain by as much as 3/16. This is the sharp diameter. Combine that law with the separately labeled law from deliberately opposite first daughters and all mixture weights become identifiable. The two designs must use the same population. This is a statement about exact laws, with no claim of good numerical conditioning or finite-sample efficiency.

| Dimension | Reachable | Ordered | Unordered | Single | Independent pair | Opposite pair | Combined | Independent triple | First full depth for combined and triple |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 4 | 10,913 | 3,243 | 196 | 180 | 195 | 192 | 196 | 196 | 9 cuts |
| 5 | 116,689 | 30,043 | 913 | 865 | 910 | 905 | 913 | 913 | 11 cuts |
| 6 | 1,115,553 | 250,923 | 3,841 | 3,713 | 3,834 | 3,825 | 3,841 | 13 cuts |

Ranks after the unordered column are limiting ranks. The new five-dimensional results were independently matched in Workbench. D6 was checked locally by two linear-algebra methods on the same machine. D2 and D3 are regression controls.

## Five investigations

1. **Dimension law.** The single-path deficit is 48 in D5 and 128 in D6. The old 4^(D−2) prediction gives 64 and 256. [Geometry](Geometry.md) derives a within-machine recursion and records a falsifiable cross-dimensional replacement with a prospective D7 test. The universal law is open.
2. **Higher orders.** The independent path threshold is three in D4–6, and two in D2–3. Opposite daughters alone determine the silent fraction in all five dimensions. Combined pairs achieve full recovery at the earliest possible depth in D4–6. No general ceiling follows.
3. **Geometry.** A common six-type relation gives the exact worst-case two-path ambiguity. The three-path event 0001 on each path separates it by 3/128. There are 1, 20 and 515 minimal relations in D4, D5 and D6. The larger relations matter for full recovery. See [the exhaustive classification and two certificates](Geometry.md).
4. **Arithmetic.** [The two-axis interpolation argument](Arithmetic.md) now has a constructive Lean coordinate proof. The real rank interpretation uses the written reduction. A different observation of the archived prime-power model gives an unbounded family of thresholds even though every individual interval is affine before normalization.
5. **Published observations.** [Seven datasets from one study](Observations.md) give 1,820 eligible target cells in 118 replicate-specific families. Sisters improved held-out log-duration prediction in all seven. The aunt effect was negligible. Neither group's incremental cousin gain excluded zero under refitting. There is no biological validation of the synthetic law here.

The common question is which changes in the starting population a particular observation cannot see. A product test preserves dependence on a shared hidden type. A paired intervention changes which daughter combinations enter. In the arithmetic experiments the geometry of the dictionary controls the answer. The observational analysis measures predictive value under real dependencies, a different estimand. The results do not establish a general law relating growth, entropy, symmetry breaking and developmental commitment.

## Workbench comparison

* [BIO-R2](https://labs.google.com/science/workbench/projects/c75209b3-3f91-4192-8048-c9c1cb63832a/threads/325d0962-2d76-437d-818e-2478cb71941b) corroborated the prior D4 obstruction.
* [BIO-R3-D5](https://labs.google.com/science/workbench/projects/c75209b3-3f91-4192-8048-c9c1cb63832a/threads/acf13184-a58a-4dd5-8bbd-6d3a8ecff880) received the model and original conjecture, without the new local ranks. Its interim report agrees on 116,689 / 30,043 / 913, pure separation at 11, deficit 48, pair rank 910, triple rank 913, opposite rank 905 and the silent-indicator comparison. It shares prior project context. An all-D reachability search was ongoing. Do not infer reachability from a formal motif alone.
* [BIO-U35](https://labs.google.com/science/workbench/projects/c75209b3-3f91-4192-8048-c9c1cb63832a/threads/bcd8e2f8-e92c-4d6b-beee-d377874c90e4) provisionally agreed on the absence of off-fair interior pure collisions in the small systems. One script failure appeared during this review. Its additional bias and mixture claims are outside this round's verification.
* [BIO-R3-LIT](https://labs.google.com/science/workbench/projects/c75209b3-3f91-4192-8048-c9c1cb63832a/threads/8d15f69a-d3d0-4089-9e89-d4a5c650e255) was still checking the literature. The data retrieval, regressions and refits here are local. No priority claim or external replication of those estimates is assumed.

## Reproduction and trust boundary

Use Python 3.13.2 with requirements.txt, a C++17 compiler, curl and a POSIX environment. Run commands in this directory. The six comparison logs use the listed package versions. Numerical last digits can vary across platforms.

    shasum -a 256 -c SHA256SUMS
    bash replay.sh
    bash verify.sh

replay.sh builds in a temporary directory, downloads only the two public source workbooks and compares all six logs. exact.log contains both rational rank iterations, circuits and the bounded dual checks. gramcheck.log supplies modular lower bounds via independent dense Gram recursions. During development a sparse cancellation left explicit zeros and violated monotone pure-type separation in D6. The corrected routine removes zeros before selecting pivots, checks pivot isolation and tests monotonicity. Only recomputed results are included. Early expensive pair eliminations at shorter D6 horizons were superseded by matching modular and unordered-truncation bounds.

verify.sh uses the pinned Lean 4.37.0 installation with leanchecker, leanexport and the five binaries named in kernels.py on the Lean binary path. See verification.log for hashes, statements, axiom dependencies, root coverage and exits. This export has 24 named proofs, including four inherited Gram roots and 20 new roots. The allowlist contains propext, Classical.choice and Quot.sound. A single shared export was accepted by leanchecker-paranoid, lean4lean, nanoda_bin, con-leche and con-ron. They do not represent five independently authored statements.

* Pooled.lean proves linear Newton coordinates, their exact truncation and the threshold arithmetic.
* Motif.lean proves the algebraic obstruction for all columns satisfying the local identities, the unique null direction on six types, the cubic difference in count units and recovery on that support.
* Designs.lean proves the joint-test identity and a sharp upper-bound implication conditional on a bounded certificate.
* Actual transition tables, rank counts, dual membership, the link to spatial semantics, circuit enumeration and the biological estimates are outside Lean. The project does not claim a kernel-checked full D5 or D6 enumeration.

Review priorities are an all-dimensional proof or disproof of the rank-loss sequence, a constructive reachability proof for the motif, and conditioning of the two labeled designs under sampling noise. The existing [prior-art boundaries](../16-observation/Literature.md) remain applicable.
