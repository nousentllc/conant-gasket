# ConantGasket: the main theorems in Lean 4 with Mathlib

Everything starts from the pen rule in `ConantGasket/Rule.lean`: rays are drawn one level at a time and
their colour is the sum of the colours they have crossed. Nothing is taken from the paper's formulas; they are proved.

    lake exe cache get     # fetches compiled Mathlib, about 8 GB
    lake build             # about two minutes
    lake env lean Audit.lean                                  # axioms used by each main theorem
    lake env lean Eval.lean > lean.txt; python3 simulate_pen.py lean.txt   # the definition against a ray-by-ray drawing

Lean 4.37.0, Mathlib v4.37.0. No `sorry`, no `native_decide`, no added axioms: `Audit.lean` reports only
`propext`, `Classical.choice` and `Quot.sound`. `COVERAGE.md` lists what is proved and what is not.

`EightTables.lean` was written by a program; every property of the tables that is used is checked by Lean.
