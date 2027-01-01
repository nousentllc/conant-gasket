import Identity
import Threshold
import Endpoints
open Reach Ink Escape Page MeasureTheory Filter
open scoped Topology
namespace Formal
noncomputable section

def Decay := law (⋂ k, Ink.B k) = 0 ∧ Tendsto (law ∘ Ink.B) atTop (𝓝 0)

theorem viaExposure (h : ∃ R ≥ 22, Free.ExposureAt R) : Decay := Free.decay origin h
theorem viaSignal (h : ∃ R ≥ 22, Fast.Signals R) : Decay := Fast.fromSignals origin h
theorem viaTrees (h : Bit.NoHardTrees) : Decay := by
  have t := Bit.endpoints origin (Or.inr h)
  exact ⟨t.1,t.2.1⟩

theorem hard : ∀ᵐ w ∂law, w ∈ lost → ∀ R N : ℕ, ∃ b : ℕ, ∀ t ≥ b,
    ∀ u : Address, u.length ≤ N →
      let x := walk (orbit w t) u
      x ≠ 0 ∧ Bit.thin x ∧ ∀ a, topAt R x a → ¬light R x ‖x a‖ :=
  Bit.hardTrees origin

theorem fromHeavy {R r : ℕ} {c : ℝ} (hc : 0 < c) (h : HeavyHits R r c law) : Decay := by
  have lim := bubbleDecay origin R r c hc h
  exact ⟨le_antisymm (ge_of_tendsto lim (Eventually.of_forall
    fun k => measure_mono (Set.iInter_subset B k))) bot_le,lim⟩
end
end Formal
