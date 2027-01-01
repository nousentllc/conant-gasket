import Lean
import Bernoulli
import Blocks
import Core
import Corner
import Cylinders
import Difference
import Envelope
import Fair
import FilterD
import FullLine
import Growth
import Invariant
import Low
import Multiplier
import Observe
import Pairing
import Parity
import Pens
import Persistence
import Prepend
import Radicals
import Reduction
import Residue
import Restart
import Signal
import Small
import Soft
import Source
import Tau
import Trajectory
import Truncate
import Uniform
open Lean Elab Command
#eval show CommandElabM Unit from do
  let env ← getEnv
  let mods : List Name := [`Bernoulli, `Blocks, `Core, `Corner, `Cylinders, `Difference, `Envelope, `Fair, `FilterD, `FullLine, `Growth, `Invariant, `Low, `Multiplier, `Observe, `Pairing, `Parity, `Pens, `Persistence, `Prepend, `Radicals, `Reduction, `Residue, `Restart, `Signal, `Small, `Soft, `Source, `Tau, `Trajectory, `Truncate, `Uniform]
  let mut out : Array Name := #[]
  let mut auto : Array Name := #[]
  for (n, c) in env.constants.toList do
    if let some i := env.getModuleIdxFor? n then
      let m := env.header.moduleNames[i.toNat]!
      if mods.contains m then
        if let .thmInfo _ := c then
          if !n.isInternalDetail then
            if (← findDeclarationRanges? n).isSome then out := out.push n else auto := auto.push n
  IO.FS.writeFile "decay.roots" (String.intercalate "\n" ((out.map toString).qsort (· < ·)).toList ++ "\n")
  IO.FS.writeFile "decay.auto" (String.intercalate "\n" ((auto.map toString).qsort (· < ·)).toList ++ "\n")
  IO.println s!"{out.size} theorems with source ranges, {auto.size} generated"
