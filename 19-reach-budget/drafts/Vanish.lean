import Mathlib.MeasureTheory.Measure.Continuity
import Mathlib.Tactic.Linarith
open MeasureTheory Filter
open scoped Topology
namespace Bubble
variable {Ω : Type} [MeasurableSpace Ω] (μ : Measure Ω)

-- Draft only. Supply the stochastic hypotheses from the actual process.
theorem uniform {ρ d : ℝ} (hr : 0 < ρ) (hd : 0 < d)
    (hit escape : Ω → ℕ → ℝ) (reach : ∀ x n, ρ ≤ hit x n)
    (restart : ∀ x n, hit x n * d ≤ escape x n) :
    ∃ c : ℝ, 0 < c ∧ ∀ x n, c ≤ escape x n :=
  ⟨ρ*d, mul_pos hr hd, fun x n =>
    (mul_le_mul_of_nonneg_right (reach x n) hd.le).trans (restart x n)⟩

theorem vanish (B : ℕ → Set Ω) (meas : ∀ n, NullMeasurableSet (B n) μ)
    (dec : Antitone B) (fin : μ (B 0) ≠ ⊤)
    (E : Set Ω) (includeB : ∀ᵐ x ∂μ, x ∈ ⋂ n, B n → x ∈ E)
    (q hit escape : Ω → ℕ → ℝ)
    (levy : ∀ᵐ x ∂μ, x ∈ E → Tendsto (q x) atTop (𝓝 1))
    (splitBound : ∀ᵐ x ∂μ, ∀ n, q x n + escape x n ≤ 1)
    (ρ d : ℝ) (hr : 0 < ρ) (hd : 0 < d)
    (reach : ∀ x n, ρ ≤ hit x n)
    (restart : ∀ x n, hit x n * d ≤ escape x n) :
    μ (⋂ n, B n) = 0 ∧ Tendsto (μ ∘ B) atTop (𝓝 0) := by
  obtain ⟨c,hc,H⟩ := uniform hr hd hit escape reach restart
  have zero : μ (⋂ n, B n) = 0 := by
    apply measure_eq_zero_iff_ae_notMem.mpr
    filter_upwards [includeB, levy, splitBound] with x hx hl hs
    intro h
    have U : (1:ℝ) ≤ 1-c := le_of_tendsto (hl (hx h))
      (Eventually.of_forall fun n => by linarith [hs n, H x n])
    linarith
  have lim := tendsto_measure_iInter_atTop meas dec ⟨0,fin⟩
  rw [zero] at lim
  exact ⟨zero, lim⟩
end Bubble
