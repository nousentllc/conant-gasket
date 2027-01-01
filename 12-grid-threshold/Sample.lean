import Grid
open Gasket Gasket.Grid
def sample (n depth : Nat) : IO Unit := do
  for a in List.range depth do
    for w in Cylinders.words n a do
      let s := runGrid w (blank n)
      for d in bitTable n do
        for j in List.finRange n do
          let t := prefixAt d s j.val
          IO.println ([n,a,j.val] ++ List.ofFn t.2 ++ [color t j] ++ List.ofFn (fun l => t.1 l t.2))
def main : IO Unit := do
  sample 2 4
  sample 3 3
  sample 4 2
  sample 5 2
  sample 6 2
