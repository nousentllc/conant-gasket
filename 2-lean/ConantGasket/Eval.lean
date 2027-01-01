import ConantGasket.Rule

/-! Prints the colours computed by the Lean definition, for comparison with `simulate_pen.py`, which
draws rays one after the other on a grid and knows nothing about the formulas. -/

open Conant

def dump (b m n : ℕ) [NeZero m] : IO Unit := do
  let s := levels b (blank (ZMod m)) n
  let N := b ^ n
  for q in [0:N] do
    let row := (List.range N).map fun p => s!"{(s.v p q).val},{(s.h p q).val}"
    IO.println s!"{b} {m} {n} {q} {String.intercalate " " row}"

#eval dump 2 2 4
#eval dump 2 8 4
#eval dump 3 2 2
#eval dump 3 3 2
#eval dump 4 3 2
#eval dump 5 4 1
#eval dump 6 8 1
