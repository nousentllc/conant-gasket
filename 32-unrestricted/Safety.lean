import Shelter
open Reach Escape Six Page Fast MeasureTheory Filter
open scoped ENNReal
namespace FloorBound
noncomputable section

def saving : ℝ := 1/(5*4^64)

theorem savingPos : 0 < saving := by unfold saving; positivity

theorem savingLe : saving ≤ 1 := by norm_num [saving]

theorem weakSave (x : F) (n : ℕ) (a : Grid) (t : topAt 26 x a)
    (l : light 26 x ‖x a‖) (h : 64 * dy n ≤ ‖x a‖) :
    saving ≤ (law (safe n x)).toReal := by
  have p := dypos n
  have q : 0 < ‖x a‖ := by linarith
  have e := coreEnvelope _ _ _ t l
  apply poolSafety (m:=64)
  intro v
  obtain ⟨w,hw,hit⟩ := weakWord Cal.good x 26 a.1 a.2 0 ((le_max_left _ _).trans t.1)
    ((le_max_right _ _).trans t.1) (by simpa using e) q v
  refine ⟨w,hw,?_⟩
  exact le_trans (by linarith : dy n ≤ ‖x a‖/16) hit.le

theorem strongSave (x : F) (n : ℕ) (B : ℝ) (h : 16 * dy n ≤ B)
    (t : large x B) : 1/(5*4^37) ≤ (law (safe n x)).toReal := by
  obtain ⟨i,j,hi,hj,H,p,b⟩ := t
  apply poolSafety (m:=37)
  intro v
  obtain ⟨w,hw,hit⟩ := corner Cal.good x 22 i j 6 hi hj H p v
  exact ⟨w,hw,
    le_trans (by linarith : dy n ≤ ‖x (i,j)‖/16) hit.le⟩

theorem manySave (x : F) (n : ℕ) (B : ℝ) (h : 16 * dy n ≤ B)
    (t : targets x B) : (1/512)*(1/(5*4^37)) ≤ (law (safe n x)).toReal := by
  obtain ⟨S,hd,hq,mass⟩ := t
  have ds : (↑S : Set Address).PairwiseDisjoint (fun u => safe n x ∩ cyl u) :=
    fun i hi j hj ne => (hd hi hj ne).mono Set.inter_subset_right Set.inter_subset_right
  have sub : (⋃ u ∈ S, safe n x ∩ cyl u) ⊆ safe n x := by
    rw [← Set.inter_iUnion₂]
    exact Set.inter_subset_left
  have H := ENNReal.toReal_mono (paired.fin _) (measure_mono (μ:=law) sub)
  rw [measure_biUnion_finset ds (fun u _ => (measurable x n).inter (cylM u)),
    ENNReal.toReal_sum (fun _ _ => paired.fin _)] at H
  apply le_trans _ H
  refine (mul_le_mul_of_nonneg_right mass (by positivity : (0:ℝ) ≤ 1/(5*4^37))).trans ?_
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro u hu
  rw [restartFloor]
  exact mul_le_mul_of_nonneg_left (strongSave _ _ _ h (hq u hu)) ENNReal.toReal_nonneg

theorem save (x : F) (n : ℕ) (h : 64 * dy n ≤ ‖x (0,0)‖) :
    saving ≤ (law (safe n x)).toReal := by
  obtain ⟨a,t⟩ := chooseTop 26 x
  have b := h.trans (t.2 _ (by simp [rad]))
  by_cases l : light 26 x ‖x a‖
  · exact weakSave x n a t l b
  · exact (show saving ≤ (1/512)*(1/(5*4^37)) by norm_num [saving]).trans (manySave x n _ (by linarith : 16*dy n ≤ ‖x a‖/4)
      (heavyTarget t l))

end
end FloorBound
