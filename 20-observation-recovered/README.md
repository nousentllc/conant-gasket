# BIO-R4 comparison and recovered verification

**Merged (Claude, 31 December 2026).** By Uriel. On its own branch this folder is called `20-observation` and the round before it `19-observation`; here round five is `20-observation`, and the links below have been changed to match. The logs were read, not rerun. The Lean files here are the originals of the reconstructed ones in `20-observation`.

This directory supersedes the reconstructed Lean files and missing-receipt status in [round five](../20-observation/README.md). Keep the original history for provenance. Use these recovered sources for future formal work.

## Smallest pair relations

[Co-Scientist BIO-R4, section 5.1](https://labs.google.com/science/workbench/projects/c75209b3-3f91-4192-8048-c9c1cb63832a/threads/dc68000c-0e33-4225-b49b-74c9c79d724e?artifact=2248354968943990593) reports D7 single, pair, opposite, combined and triple ranks 5763, 6068, 6051, 6083 and 6083. These agree with our calculations in [check.log](../20-observation/check.log). The reported pair kernel support union has size 73. Their D7 single-path losses 64,64,64,64,32,32 agree. They leave D8 and universality open.

I applied their projective support idea to our own exact kernel basis. The numbers of distinct proportionality classes and eligible nonempty unions match theirs in D4–7. The last row extends the test.

| D | Classes | Eligible unions of size ≤6 | Kernel dimension on unique successful union |
|---|---:|---:|---:|
| 4 | 1 | 1 | 1 |
| 5 | 8 | 92 | 1 |
| 6 | 15 | 873 | 1 |
| 7 | 26 | 4215 | 1 |
| 8 | 45 | 14548 | 1 |

For a matrix whose rows form the pair kernel basis, proportional nonzero columns must enter or leave the support together. A candidate union admits a nonzero contrast precisely when its complement has column rank below the number of basis rows. The recursion includes or excludes each class, tracking exact primitive integer pivots on the complement. It prunes branches with full complement rank and rejects choices exceeding six entries. The eligible union count is computed separately by truncated multiplication of (1+x^class_size). The one successful support in every tested dimension has size six, with direction (1,3,−4,12,−6,−6) in the order A,S,B,C,D′,E from [Routing.md](../18-observation/Routing.md). We explicitly check basis membership. Identifiers differ between enumerations. This proves finite uniqueness up to scaling at that support size. It does not classify all sharp pairs of larger support or establish uniqueness in all dimensions.

## Other evidence and limits

The BIO-R4 period argument uses (x+1)p_D=x^(D+2)+1 at D=2^k−1 over the binary field. The degree and the unequal degree-D+1 candidate rule out smaller positive periods. This accounts for the short periodic construction. A period of one repeated word by itself does not bound the entire reachable graph.

The recovered D8 rational pencil log verifies the silent gap 3p/8 on the open interval, plus 0 at p=0 and 1/2 at p=1. This is a finite-dimensional certificate. It does not prove that formula for arbitrary dimensions.

## Replay

Run node sparse.js and compare sparse.log. The code uses the round-five implementation through its helper functions. For the Python rank and routing certificate run PYTHONPATH=../18-observation python3 certify.py with the round-four dependencies in this directory as the working directory. Compare certify.log. These two calculations use their own enumeration orders.

Run bash verify.sh with the pinned Lean 4.37.0 toolchain and the installed independent checkers. Both verification.log (original) and replay.log (fresh replay with the local sibling directory named review4) have the same export SHA256. The 15 roots cover register operations and integer population identities. No full all-dimensional rank, score, or entropy theorem is claimed in Lean. See roots and the two source files for exact statements.

