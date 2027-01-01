# Binary mixed recurrence verification

Run bash verify.sh here for Lean alone or bash run.sh from the parent for the full campaign. Keep the project pin. The tools must be available under the pinned Lean bin directory. Each build starts with no project oleans. The script checks each module and prints the types and axiom dependencies of the named roots, then checks proof coverage and replays one immutable export through the hardened checker and four independent checkers. See check.log for the local receipt. Rebuild after changes and review statements before expanding coverage claims.

For future work add each new proof module to the copy, hash and build lists in verify.sh and add the qualified declarations to roots. Record the domain, hypotheses, outstanding bridges and the fresh replay receipt. Report any skipped or failed check explicitly.

## Contract with Mixed.md

Work over the two-element field with XOR as addition and AND as multiplication. In step, c is C, the parity of binom(b,2). The multiplier g is the digit parity on the base or the parity of binom(d,2) on a positive-order diagonal. Digits are represented by their parity and the parity of their second binomial coefficient. The proof permits all bit pairs, including pairs absent for small cuts.

* three, positiveOrder and five prove the indicated word kills every input triple on its diagonal block.
* entry proves both witness words from the blank six-bit seed for the three obstruction parameter pairs. Here the condition g implies c excludes just the full-area pair c=0,g=1.
* tailStep proves reduction to the tail recurrence at zero base. conserved gives preservation of U,V when g=0.
* recover gives an explicit left inverse for c=g=1. persistent proves that any finite digit list preserves nonzero tails there. visible excludes simultaneous darkness of U,V now and after any next step.

These are theorems about the displayed binary recurrence. The derivation from grid prefixes, triangular assembly, prime-power lifting, probability claims, odd primes, arithmetic certificates and decay analysis remain outside these roots. The checker script comes from the prior observation verification round.
