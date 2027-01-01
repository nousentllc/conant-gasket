import Cells
import Calibrated
open Conant Reach Escape Six Page MeasureTheory Filter
open scoped Topology
namespace Ink
noncomputable section

-- This asks only for equality at (0,0), for every finite address.
def Origin := ∀ u, walk Page.blank u (0,0) = (countP u : K)

theorem nonzero (h : Origin) (u : Address) : walk Page.blank u ≠ 0 := by
  intro z
  have eq := h u
  rw [z] at eq
  have p := positive u
  have f : countP u = 0 := Int.cast_eq_zero.mp eq.symm
  omega

-- Observation at all descendant origins is an isometric norm test.
theorem subtree (x : F) (b : ℝ) (hb : 0 ≤ b) :
    ‖x‖ ≤ b ↔ ∀ v : Address, ‖walk x v (0,0)‖ ≤ b := by
  constructor
  · intro h v
    exact (coord _ _).trans ((walkNorm v x).trans h)
  · intro h
    apply (bound _ _ hb).mpr
    rintro ⟨i,j⟩
    exact detect x (max i j) b hb (fun v _ => h v) i j (le_max_left _ _) (le_max_right _ _)

theorem whiteNorm (h : Origin) {k : ℕ} {u : Address} (hu : white k u) :
    ‖walk Page.blank u‖ ≤ dy (k+1) := by
  apply (subtree _ _ (dypos _).le).mpr
  intro v
  rw [← Escape.join, h]
  simpa using divScaled (k+1) 0 (countP (u++v)) (divisible k u v hu)

theorem everyPoint (h : Origin) (k : ℕ) : B k ⊆ ever (k+1) := by
  rintro w ⟨n,hn⟩
  apply Set.mem_iUnion.mpr
  refine ⟨n,?_⟩
  change ‖orbit w n‖ ≤ _
  rw [wordState]
  exact whiteNorm h hn

theorem bubbleDecay (h : Origin) (R r : ℕ) (ρ : ℝ) (hp : 0 < ρ)
    (fast : HeavyHits R r ρ law) :
    Tendsto (law ∘ B) atTop (𝓝 0) := by
  apply reducedDecay Cal.good paired R r ρ hp (nonzero h) fast B
  intro k
  exact Filter.Eventually.of_forall fun _ hw =>
    decreasing (Nat.le_succ k) (everyPoint h k hw)
end
end Ink
