# Blank-page valuation search

These are computations. No result here is an assumption of R18.polynomial.

Each digit is 2e+f. Start from Page.init plus the multiplier. jumps.py builds the exact integer transfer matrices modulo 2^B from Mult.step, using rational arithmetic for the raw series and the scaled J and P bands. Choose the first N ≥ 6 with 3N²−26N+7 ≥ 8B. By R18.quadRad and R18.penBound every reachable coordinate of radius at least N vanishes at this precision. All transfer entries are integral. The matrix reduction propagates guaranteed divisibilities until stable and removes entries whose contribution always vanishes. The C++ programs use the minimum coordinate valuation, truncated at B.

## Exhaustive finite quotients

The breadth-first search uses exact state bytes for equality. At precision B it explores all states with valuation at most B−2, since a jump by two can always be detected there. Once the valuation exceeds B−2, monotonicity prevents a return. Thus exhausted queues cover all lengths for the tested starting valuations.

- Modulo 4 the queue closed at 3,264 states and 13,056 outgoing transitions.
- Modulo 8 the queue closed at 737,930 states and 2,951,720 outgoing transitions. Of these states 672,800 have valuation zero and 65,130 have valuation one. No jump greater than one was detected.
- At precisions 4, 5 and 6 bits the 700,000-state processing cap was reached. These are partial searches. The first 3-bit run also reached the cap before the second run exhausted it.

## Targeted search

At 22 bits the campaign recorded 20,000 rises at each starting valuation from 0 through 20. The 13,145,170 transitions tested include 420,000 rises. None skipped a level. Paths are sampled with replacement from the previous cohort of rises. They use a pseudorandom prefix and the eight-digit word, stopping at a rise. They are neither distinct nor representatives of the uniform area law. The search stops at valuation 21 because a double rise from there could be invisible at this precision. The 12-bit pilot is kept separately. Counts are not added across runs.

drawing.py separately draws the lines from ConantGasket.Rule and compares the origin observable P at every address through depth 9, including the empty address. All 349,525 addresses agreed at each of 2, 3 and 22 bits. This checks the observable and digit order. It does not independently certify every internal coordinate or the exhaustive search.

## Reproduce

Use Python 3 with NumPy and a C++17 compiler in this directory. The final search logs contain an example address per valuation. The seed is 18017.

```sh
for b in 2 3 4 5 6 12 22; do python3 jumps.py "$b"; done
clang++ -O3 -std=c++17 census.cpp -o census
clang++ -O3 -std=c++17 probe.cpp -o probe
for b in 2 3 4 5 6; do ./census 700000 < "operator$b.txt"; done
./census 3000000 < operator3.txt
./probe 10000 < operator12.txt
./probe 20000 < operator22.txt
for b in 2 3 22; do python3 drawing.py "$b"; done
```
