import LightWord
open Reach Escape Six Page Fast MeasureTheory
open scoped ENNReal
namespace Rescue
noncomputable section

def price : ℝ := 1/4^66
theorem pricePos : 0 < price := by unfold price; positivity
theorem priceLe : price ≤ 1/512 := by norm_num [price]

theorem cylinderLower {w : Address} (h : w.length ≤ 66) :
    price ≤ (law (cyl w)).toReal := by
  rw [price,div_le_iff₀ (by positivity),mul_comm]
  exact (paired.mass w).symm.le.trans (mul_le_mul_of_nonneg_right
    (pow_le_pow_right₀ (by norm_num) h) ENNReal.toReal_nonneg)

theorem heavyHits {x : F} {a : Grid} (t : topAt 26 x a)
    (bad : ¬light 26 x ‖x a‖) : Hits 26 6 (1/512) law x := by
  obtain ⟨w,len,p⟩ := signalPeak (by decide) t bad (Jet.heavy le_rfl t bad)
  exact Free.hit (by decide) _ len p

theorem relax {x : F} (h : qualifies 26 6 x) : qualifies 26 70 x := by
  obtain ⟨i,j,hi,hj,a,b⟩ := h
  refine ⟨i,j,hi,hj,?_,b⟩
  exact (mul_le_mul_of_nonneg_left
    (pow_le_pow_of_le_one (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num) (by decide : 6 ≤ 70))
    (norm_nonneg x)).trans a

theorem allHits (x : F) (ne : x ≠ 0) : Hits 26 70 price law x := by
  obtain ⟨a,t⟩ := chooseTop 26 x
  by_cases l : light 26 x ‖x a‖
  · obtain ⟨w,len,q⟩ := lightQualifies t l ne
    refine ⟨{w},?_,by simpa,by simpa using cylinderLower len⟩
    simp
  · obtain ⟨s,d,q,h⟩ := heavyHits t l
    exact ⟨s,d,fun w hw => relax (q w hw),priceLe.trans h⟩

def reaches (x : F) := {w : Addr | ∃ t, qualifies 26 70 (walk x (pre w t))}

theorem eventMeas (x : F) : MeasurableSet (reaches x) := by
  have e : reaches x = ⋃ u : Address, ⋃ (_ : qualifies 26 70 (walk x u)), cyl u := by
    ext w
    simp only [reaches,Set.mem_ofPred_eq,Set.mem_iUnion,cellEq]
    constructor
    · rintro ⟨t,h⟩
      exact ⟨pre w t,h,by rw [show (pre w t).length = t by simp [pre]]⟩
    · rintro ⟨u,h,e⟩
      exact ⟨u.length,by rwa [e]⟩
  rw [e]
  exact MeasurableSet.iUnion fun u => MeasurableSet.iUnion fun _ => cylM u

theorem lemma817 (x : F) (ne : x ≠ 0) :
    (1:ℝ)/4^66 ≤ (law {w : Addr | ∃ t : ℕ,
      let y := walk x (pre w t)
      y ≠ 0 ∧ ∃ i j : ℕ, i ≤ 26 ∧ j ≤ 26 ∧ ‖y‖ * dy 70 ≤ ‖y (i,j)‖}).toReal := by
  obtain ⟨s,d,q,m⟩ := allHits x ne
  have a := measure_biUnion_finset (μ:=law) d (fun u _ => cylM u)
  have z := congrArg ENNReal.toReal a
  rw [ENNReal.toReal_sum (fun u _ => paired.fin _)] at z
  refine m.trans (z.ge.trans (ENNReal.toReal_mono (paired.fin _) (measure_mono ?_)))
  intro w hw
  obtain ⟨u,hu,h⟩ := Set.mem_iUnion₂.mp hw
  refine ⟨u.length,?_⟩
  rw [(cellEq u w).mp h]
  obtain ⟨i,j,hi,hj,b,p⟩ := q _ hu
  exact ⟨norm_pos_iff.mp (p.trans_le (coord _ _)),i,j,hi,hj,b⟩

theorem persistent (x : F) (ne : x ≠ 0) :
    price * (1/budget 26 70) ≤ (law (stays x)).toReal :=
  restart Cal.good paired _ _ _ _ (allHits x ne)
end
end Rescue
