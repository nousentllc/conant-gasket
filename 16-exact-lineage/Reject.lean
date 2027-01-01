import Early

/- Executable negative controls for the certificate predicates. -/
open Atlas
private def reject (name : String) (accepted : Bool) : IO Unit := do
  if accepted then throw (IO.userError s!"Unexpected acceptance of {name}")
  IO.println s!"Rejected {name}"

def main : IO Unit := do
  let g := D1.g
  let q := D1.ordered
  let s := D1.spec
  reject "one altered bit of the frame" (valid 1 { g with bits := g.bits ^^^ 1 })
  reject "wrong routing direction" (valid 2 g)
  reject "missing final row" (valid 1 { g with n := g.n - 1 })
  reject "bad predecessor" (valid 1 { g with prev := g.prev ||| (4095 <<< 12) })
  reject "changed quotient label" (good g false { q with names := q.names ^^^ 1 })
  reject "one switched output" (good g false { q with colors := q.colors ^^^ 1 })
  reject "silent class assigned to the frame" (witness { s with sink := 0 })
  reject "a growth lower bound of eight" (witness { s with low := 800000000000 })
  reject "one missing descendant at sweep 17" (transfer v16 == v17 - 1)
