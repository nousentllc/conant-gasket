import Permanent
open ConantLift
-- Export raw images for a separate comparison with the matrix construction.
#eval do
  for e in [false, true] do
    for i in [:150] do
      IO.println s!"{central e (1 <<< i)}"
    for i in [:64] do
      IO.println s!"{six e 1 1 i}"
