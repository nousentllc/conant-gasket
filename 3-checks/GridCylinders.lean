/- Claude's addition to 12-grid-threshold: both cylinders stated on the grid itself.
`Gasket.Grid.coexistence` counts cells that are bubbles and cells that are not. This adds that the
second kind can be chosen so that no descendant is ever a bubble.
Build: copy 11-cyclic-lean/*.lean and 12-grid-threshold/*.lean into one empty folder with this file,
then compile the modules in the order given in 12-grid-threshold/compare.sh, and this file last,
with LEAN_PATH=. (Lean 4.37.0). -/
import Grid
open Gasket Gasket.Grid Gasket.Machine Gasket.Settlement

theorem cylinders_on_grid {n : Nat} (hn : 2 ≤ n) :
    ∃ a b : Word n, a.length = b.length ∧
      (∀ u, silentCell (n+1) (runGrid (a ++ u) (blank n))) ∧
      (∀ u, ¬ silentCell (n+1) (runGrid (b ++ u) (blank n))) := by
  obtain ⟨_, a, b, e, ha, hb⟩ := threshold hn
  exact ⟨a, b, e, fun u => by rw [silence_iff, exact_grid, framed]; exact ha u,
    fun u => by rw [silence_iff, exact_grid, framed]; exact hb u⟩

#print axioms cylinders_on_grid
