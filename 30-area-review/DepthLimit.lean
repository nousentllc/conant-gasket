import JetClosure
import Nesting
open MeasureTheory Filter Set Reach Escape Page Ink
open scoped ENNReal Topology
namespace Cutoff
noncomputable section

-- The bound uses the infinite-depth event. A varying depth costs nothing.
theorem gridBound (k t : ℕ) :
    ((squares k t).card : ℝ)/4^t ≤ (law (B k)).toReal := by
  rw [← bijection,← share]
  exact ENNReal.toReal_mono (paired.fin _) (measure_mono (by
    rw [totalSet]; exact subset_iUnion _ t))

theorem realLimit : Tendsto (fun k => (law (B k)).toReal) atTop (𝓝 0) := by
  simpa only [Function.comp_def,ENNReal.toReal_zero] using
    (ENNReal.tendsto_toReal (by simp : (0:ℝ≥0∞) ≠ ⊤)).comp Jet.addressLimit.2

theorem uniformDepth (ε : ℝ) (h : 0 < ε) :
    ∃ K : ℕ, ∀ k ≥ K, ∀ t : ℕ, ((squares k t).card : ℝ)/4^t < ε := by
  obtain ⟨K,b⟩ := eventually_atTop.mp ((tendsto_order.mp realLimit).2 ε h)
  exact ⟨K,fun k hk t => (gridBound k t).trans_lt (b k hk)⟩

theorem anyDepth (t : ℕ → ℕ) :
    Tendsto (fun k => ((squares k (t k)).card : ℝ)/4^(t k)) atTop (𝓝 0) :=
  tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds realLimit
    (fun _ => by positivity) (fun k => gridBound k (t k))

theorem almostEveryAddress :
    ∀ᵐ w ∂law, ∃ K : ℕ, ∀ k ≥ K, ∀ n : ℕ, ¬white k (pre w n) := by
  have h : Antitone B := by
    intro a b ab
    rw [Formal.events,Formal.events]
    exact decreasing (Nat.succ_le_succ ab)
  filter_upwards [eventuallyOut h Jet.addressLimit.1] with w hw
  obtain ⟨K,g⟩ := hw
  exact ⟨K,fun k hk n hn => g k hk ⟨n,hn⟩⟩
end
end Cutoff
