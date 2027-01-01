# Explicit settling words for the cyclic binary sweep

The results concern the moments of orders 0, 1 and 2 on each axis modulo two. In dimension D the input consists of D fields and has D·3^D independent binary coordinates. Field D with every order equal to two is the corner z.

| Lean theorem in CyclicFinite | Dimension | Inputs | Sweeps | Prefix giving zero | Prefix giving z |
|---|---:|---:|---:|---|---|
| settles2 | 2 | 18 | 8 | 00 | 01 |
| settles3 | 3 | 81 | 19 | 101 | 000 |
| settles4 | 4 | 324 | 22 | 0000 | 0011 |
| settles5 | 5 | 1,215 | 26 | 00110 | 00000 |
| settles6 | 6 | 4,374 | 33 | 001100 | 000000 |

The words are explicit lists of digits in chronological order. Dimension two uses the original settling address, and dimension three uses Co-Scientist’s 19-level word. The larger examples come from a search on the binary quotient followed by a check of the entire order-two system. No minimality is claimed.

## What is proved

Each named result gives a matrix action whose image on every input is supported only at z, with z itself fixed. The proofs also check separately that a one-column run on z fixes z, and that two one-sweep prefixes followed by the word send the all-ones frame to zero and z. Prefix lengths, binary digits and complete sweeps are part of the checked statements. The certificate computations use Lean kernel reduction. The generic theorem rank_from_last uses the XOR dot product of the rows with arbitrary input bits.

The coordinates are ordered first by field, then by lexicographic order of the D ternary moment indices. Each step copies the three coefficients (a,b,c) of a fibre to (a,ea,b). In the updated field it adds (eu+v,(1+e)v,ev+w) from the cyclic predecessor (u,v,w), all in the binary field. This is the ordinary reduction of the order-two prefix sums. The normalization used in the separate silent-corner argument is different. The Lean definition step uses bit masks to apply these formulas to all fibres simultaneously.

The transfer in dimensions two through five packs the identity into one natural number. In dimension six the six input fields are handled separately, in 729-column blocks, and the output is the XOR of the six dot products. This avoids the memory demand of a single 19-million-bit calculation at each digit.

This finite formalization starts at the packed binary dynamics. The derivation from the grid rule, equivalence of the bit masks to an abstract tensor action in arbitrary dimension, the general existence proof, and passage to higher moduli are outside these declarations. A separate trit-index replay checks the implementation against a direct coordinate representation. No external verification claim follows from this local script.

## Reproduction

Run `bash replay.sh` in this folder with Lean 4.37.0 and Python 3. The only Lean import outside the supplied modules is Std. The script uses an isolated build folder, prints the theorem axioms, and performs an independent comparison. Python has no third-party requirements.

For dimensions two through five, `Crosscheck.lean` emits every single-digit packed matrix and its individual scalar basis images, as well as each complete word matrix. The independent coordinate calculation in `crosscheck.py` compares them entry by entry. In dimension six, Python computes the complete product, checks support and the pivot, and compares the surviving row against Lean in six chunks. This comparison is an extra implementation test outside the Lean kernel.

To repeat the larger witness searches, run `python3 find_words.py` with Python 3.10 or later. Search works in the order-zero/one quotient. Candidates are then checked using the full trit-index coordinate model. Ties can yield another valid witness.
