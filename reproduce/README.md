# Reproduce everything

Two commands, from the top folder:

| Command | What it does | Time here (2 cores) |
|---|---|---|
| `python3 reproduce/build_lean.py` | compiles the Lean files behind the paper in order and prints 89 headline theorems with their axioms | about 25 minutes, after Mathlib is there |
| `python3 reproduce/run_checks.py` | runs the programs in `3-checks` and compares their output | about 40 minutes |

**Once, before the first:** install [elan](https://github.com/leanprover/elan), then `cd 2-lean/ConantGasket && lake exe cache get && lake build`. This fetches Mathlib (about 8 GB).
Lean is 4.37.0 throughout, apart from the two old files `2-lean/Conant.lean` and `ConantExtensions.lean` (4.15.0).

**For the second:** Python 3.10 or later with `numpy`, `scipy`, `sympy`, and about 6 GB of memory for `verify_m16`.

`expected.txt` is the output of a clean build: the exact Lean statement of each headline theorem. This is the file to read if you want to know what was proved.
It covers the theorems named in the paper, not every Lean file here. Folders 15 to 18 and 20 have their own scripts.
The checks by five independent Lean checkers are not repeated by these commands. Their logs are in the folder of each proof, with the scripts that made them.
