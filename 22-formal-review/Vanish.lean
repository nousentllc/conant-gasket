import Mathlib.MeasureTheory.Measure.Continuity
import Mathlib.Tactic.Linarith
open MeasureTheory Filter
open scoped Topology
namespace Bubble
variable {Ω : Type} [MeasurableSpace Ω] (μ : Measure Ω)

-- Generic implication conditional on the stated stochastic hypotheses.
omit [MeasurableSpace Ω] in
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


namespace Bubble
open MeasureTheory Filter
variable {Ω : Type} [MeasurableSpace Ω] (μ : Measure Ω)

-- Lift a common density ceiling from disjoint prefixes to their union.
theorem prefixUnion (E : Set Ω) (hE : MeasurableSet E) (C : ℕ → Set Ω)
    (s : Finset ℕ) (hd : (s : Set ℕ).PairwiseDisjoint C)
    (hm : ∀ i ∈ s, MeasurableSet (C i)) (fin : ∀ D, μ D ≠ ⊤)
    (q : ℝ) (h : ∀ i ∈ s, (μ (E ∩ C i)).toReal ≤ q * (μ (C i)).toReal) :
    (μ (E ∩ ⋃ i ∈ s, C i)).toReal ≤ q * (μ (⋃ i ∈ s, C i)).toReal := by
  have dis : (s : Set ℕ).PairwiseDisjoint (fun i => E ∩ C i) :=
    fun i hi j hj ne => (hd hi hj ne).mono Set.inter_subset_right Set.inter_subset_right
  simp only [Set.inter_iUnion]
  rw [measure_biUnion_finset dis (fun i hi => hE.inter (hm i hi)),
      measure_biUnion_finset hd hm, ENNReal.toReal_sum (fun i _ => fin _),
      ENNReal.toReal_sum (fun i _ => fin _), Finset.mul_sum]
  exact Finset.sum_le_sum h

-- Each B n is exhausted by finite prefix observations. No martingale hypothesis.
theorem cylinderDecay (B : ℕ → Set Ω) (meas : ∀ n, MeasurableSet (B n))
    (dec : Antitone B) (fin : ∀ D, μ D ≠ ⊤)
    (A : ℕ → ℕ → Set Ω) (inc : ∀ n, Monotone (A n))
    (cover : ∀ n, (⋃ t, A n t) = B n) (q : ℝ) (hq : q < 1)
    (bound : ∀ n t, (μ ((⋂ j, B j) ∩ A n t)).toReal ≤ q * (μ (A n t)).toReal) :
    μ (⋂ j, B j) = 0 ∧ Tendsto (μ ∘ B) atTop (𝓝 0) := by
  let E := ⋂ j, B j
  have step (n : ℕ) : (μ E).toReal ≤ q * (μ (B n)).toReal := by
    have l := tendsto_measure_iUnion_atTop (μ := μ) (inc n)
    have m : Monotone (fun t => E ∩ A n t) :=
      fun _ _ h => Set.inter_subset_inter_right E (inc n h)
    have u := tendsto_measure_iUnion_atTop (μ := μ) m
    rw [cover n] at l
    rw [← Set.inter_iUnion,cover n, Set.inter_eq_self_of_subset_left
      (show E ⊆ B n from Set.iInter_subset B n)] at u
    exact le_of_tendsto_of_tendsto ((ENNReal.tendsto_toReal (fin _)).comp u)
      (tendsto_const_nhds.mul ((ENNReal.tendsto_toReal (fin _)).comp l))
      (Eventually.of_forall (bound n))
  have l := tendsto_measure_iInter_atTop (μ := μ) (fun n => (meas n).nullMeasurableSet)
    dec ⟨0,fin _⟩
  have h : (μ E).toReal ≤ q * (μ E).toReal :=
    le_of_tendsto_of_tendsto tendsto_const_nhds
      (tendsto_const_nhds.mul ((ENNReal.tendsto_toReal (fin _)).comp l))
      (Eventually.of_forall step)
  have z : (μ E).toReal = 0 := by
    by_contra ne
    exact (not_lt_of_ge h) (mul_lt_of_lt_one_left (lt_of_le_of_ne
      ENNReal.toReal_nonneg (Ne.symm ne)) hq)
  have zz := ((ENNReal.toReal_eq_zero_iff _).mp z).resolve_right (fin E)
  exact ⟨zz,zz ▸ (show Tendsto (μ ∘ B) atTop (𝓝 (μ E)) from l)⟩
end Bubble
