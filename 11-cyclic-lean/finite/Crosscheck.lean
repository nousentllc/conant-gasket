import CyclicSix
open CyclicFinite

def printRows (n : Nat) (packed : Nat) : IO Unit := do
  let mut M := packed
  for _ in [:n] do
    IO.println (M &&& low n)
    M := M >>> n
  if M != 0 then throw (IO.userError "Unexpected rows in the packed matrix")

def report (d : Nat) (w : List Nat) : IO Unit := do
  let n := count d
  IO.println w
  for j in [:d] do
    for e in [:2] do
      printRows n (step d n j e (ident n))
      for i in [:n] do
        IO.println (step d 1 j e (1 <<< i))
  printRows n (transfer d w)

#eval report 2 word2
#eval report 3 word3
#eval report 4 word4
#eval report 5 word5


def reportSix : IO Unit := do
  IO.println word6
  for i in [:6] do
    IO.println (blockTop i)
#eval reportSix
