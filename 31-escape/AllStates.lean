import Closed
open Reach Escape Page MeasureTheory Filter
open scoped Topology
namespace States
noncomputable section

-- The heavy case holds for every state, not only for those of the blank page.
theorem heavyHits {x : F} {a : Grid} (top : topAt 26 x a)
    (bad : ¬light 26 x ‖x a‖) : Hits 26 6 (1/512) law x := by
  have p := (norm_nonneg _).trans_lt (Fast.sharp bad)
  obtain ⟨w,hw,h⟩ := Fast.signalPeak (by decide) top bad
    (Fast.fromJets le_rfl top bad (Jet.matchAt le_rfl p))
  exact Free.hit (by decide) w hw h

-- Any bounds for the two cases give one bound for all nonzero states.
theorem bothCases (R r : ℕ) (ρ : ℝ) (hp : 0 < ρ)
    (fast : ∀ (x : F) (a : Grid), topAt R x a → ¬light R x ‖x a‖ → Hits R r ρ law x) :
    ∃ c : ℝ, 0 < c ∧ ∀ x : F, x ≠ 0 → c ≤ (law (stays x)).toReal :=
  ⟨min (1/budget (R+1) (R+2)) (ρ*(1/budget R r)),
    lt_min (one_div_pos.mpr (budgetPos _ _))
      (mul_pos hp (one_div_pos.mpr (budgetPos _ _))),
    fun x ne => twoCases (calibrated Cal.calibration) paired R r ρ x ne (fast x)⟩

-- The proposition behind Theorem 8.10, for every nonzero state. `stays x` is
-- the event that the sizes along the random address keep away from 0.
theorem uniform : ∃ c : ℝ, 0 < c ∧ ∀ x : F, x ≠ 0 → c ≤ (law (stays x)).toReal :=
  bothCases 26 6 (1/512) (by norm_num) (fun _ _ t b => heavyHits t b)

-- The sizes never increase, so they have a limit. It is positive exactly on `stays x`.
theorem limitForm (x : F) (w : Addr) : w ∈ stays x ↔
    ∃ l : ℝ, 0 < l ∧ Tendsto (fun t => ‖walk x (pre w t)‖) atTop (𝓝 l) := by
  have anti : Antitone (fun t => ‖walk x (pre w t)‖) := fun _ _ h => less w x h
  constructor
  · rintro ⟨d,hd,h⟩
    exact ⟨_,hd.trans_le (le_ciInf h),tendsto_atTop_ciInf anti ⟨d,by rintro _ ⟨t,rfl⟩; exact h t⟩⟩
  · rintro ⟨l,hl,h⟩
    exact ⟨l,hl,fun t => anti.le_of_tendsto h t⟩

-- Proposition 8.13 of the paper as printed.
theorem proposition813 : ∃ c : ℝ, 0 < c ∧ ∀ x : F, x ≠ 0 → c ≤
    (law {w | ∃ l : ℝ, 0 < l ∧ Tendsto (fun t => ‖walk x (pre w t)‖) atTop (𝓝 l)}).toReal := by
  obtain ⟨c,hc,h⟩ := uniform
  refine ⟨c,hc,fun x ne => ?_⟩
  rw [show {w | ∃ l : ℝ, 0 < l ∧ Tendsto (fun t => ‖walk x (pre w t)‖) atTop (𝓝 l)} = stays x
    from Set.ext fun w => (limitForm x w).symm]
  exact h x ne

-- Lemma 8.16 of the paper: only the zero state dies almost surely.
theorem lemma816 (x : F)
    (h : ∀ᵐ w ∂law, Tendsto (fun t => ‖walk x (pre w t)‖) atTop (𝓝 0)) : x = 0 := by
  by_contra ne
  obtain ⟨c,hc,g⟩ := uniform
  have z : law (stays x) = 0 := by
    apply measure_eq_zero_iff_ae_notMem.mpr
    filter_upwards [h] with w hw mem
    obtain ⟨l,hl,t⟩ := (limitForm x w).mp mem
    exact hl.ne (tendsto_nhds_unique hw t)
  have b := g x ne
  rw [z,ENNReal.toReal_zero] at b
  exact absurd hc (not_lt.mpr b)
end
end States
