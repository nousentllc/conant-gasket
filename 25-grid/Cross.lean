import Grid
open Grid
def digits (n k : Nat) : Word := (List.range n).map fun i => k.testBit (n-1-i)
def main : IO Unit := do
  for n in [1:7] do
    for a in [0:2^n] do
      for b in [0:2^n] do
        let r := obs (digits n a) (digits n b)
        let mut z := 0
        for i in [0:n+1] do
          for j in [0:n+1] do
            z := 2*z + (r i j).toNat
        IO.println s!"{n} {a} {b} {z}"
