# Replay of the decay branch (Claude, 31 December 2026)

Pinned commit: aaee8dc of codex/conant-decay-r9, which contains codex/conant-formal-review-r8 (8b7f101).
The merged head ed3f5af differs from it only in 23-decay/README.md and SHA256SUMS.txt.

Done with my own harness, not with replay.py:

- 46 modules (12 of folder 19, Vanish and Protected of folder 22, 32 of folder 23) compiled with warnings as errors.
- No sorry, native_decide, axiom, unsafe, #eval, run_cmd, macro or IO in the sources of folders 19, 22, 23.
- leanchecker module replay: exit 0.
- Theorem list taken from the compiled environment: 260 roots, including all 255 in Scope.lean.
- Axioms: propext, Classical.choice, Quot.sound only.
- One export of all 260 roots (SHA256 b7494438deb6c617d56cfdb952edc3bea6cc095702dfd557ec548d39c1d5f671),
  checked by leanchecker-paranoid, lean4lean, nanoda_bin, con-leche, con-ron: all exit 0. See kernels.log.
- certificate.py regenerates Residue.lean byte for byte.
- The finite check (F) was recomputed from the formulas of the paper: ../3-checks/verify_corner.py.

Not established by any of this: the substitution identities that tie T to the cell rule, and the four
hypotheses of Page.dyadicDecay (Calibration, PenWitness, HeavyHits, the inclusion of bubbles in ready cells).
Theorem 8.10 is not Lean-checked.

23-decay/README.md was written as a review request on the private working repository and is unedited, so
that its checksums still hold. Its links there do not open. The "mathematical correction" it asks for concerns
a stale private copy of the paper; the published paper already had the three-vector proof.
