import Safety
open Reach Escape Six Page Fast MeasureTheory Filter
open scoped Topology
namespace FloorBound
noncomputable section

theorem capTarget {x : F} {a : Grid} (t : topAt 26 x a)
    (bad : ¬light 26 x ‖x a‖) : targets x (cap 26 x/4) := by
  obtain ⟨w,hw,len,r,l,k,hl,hk,h⟩ := Jet.heavy le_rfl t bad
  have strong := sharp bad
  have p := (norm_nonneg _).trans_lt strong
  have upper := shortBound (by decide) p.le (least 26 x).2
    (fun i hi => (t.2 i hi).trans strong.le) w hw len
  have q : ‖Q (slice r (walk x w) l) k‖ ≤ ‖walk x w‖ :=
    qBound _ _ (fun _ => coord _ _) k
  apply largeHits
  refine ⟨r,w,l-22,len,scaled ⟨22,k,by decide,le_rfl,by omega,by linarith,?_⟩⟩
  rw [Nat.add_sub_of_le hl]
  constructor <;> linarith

theorem floorAt {x : F} {a : Grid} (t : topAt 26 x a) (n : ℕ)
    (h : 64 * dy n ≤ max ‖x a‖ (cap 26 x)) :
    saving ≤ (law (safe n x)).toReal := by
  by_cases l : light 26 x ‖x a‖
  · have b : cap 26 x ≤ ‖x a‖ := csInf_le (show BddBelow (budgets 26 x) from
      ⟨0,fun _ hb => hb.1⟩) ⟨norm_nonneg _,l⟩
    rw [max_eq_left b] at h
    exact weakSave _ _ _ t l h
  · rw [max_eq_right (sharp l).le] at h
    exact (show saving ≤ (1/512)*(1/(5*4^37)) by norm_num [saving]).trans
      (manySave x n _ (by linarith : 16*dy n ≤ cap 26 x / 4) (capTarget t l))

theorem uniformFloor (x : F) (ne : x ≠ 0) :
    ∃ n : ℕ, saving ≤ (law (safe n x)).toReal := by
  obtain ⟨a,t⟩ := chooseTop 26 x
  have p : 0 < max ‖x a‖ (cap 26 x) := by
    by_cases l : light 26 x ‖x a‖
    · exact (Rescue.live t l ne).trans_le (le_max_left _ _)
    · exact ((norm_nonneg _).trans_lt (sharp l)).trans_le (le_max_right _ _)
  obtain ⟨n,hn⟩ := ((tendsto_pow_atTop_nhds_zero_of_lt_one
    (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num)).eventually
    (gt_mem_nhds (div_pos p (by norm_num : (0:ℝ)<64)))).exists
  refine ⟨n,floorAt t _ ?_⟩
  rw [mul_comm]
  exact ((lt_div_iff₀ (by norm_num : (0:ℝ)<64)).mp hn).le

theorem quantitative813 (x : F) (ne : x ≠ 0) :
    (1:ℝ)/(5*4^64) ≤ (law {w : Addr | ∃ l : ℝ, 0 < l ∧
      Tendsto (fun t => ‖walk x (pre w t)‖) atTop (𝓝 l)}).toReal := by
  obtain ⟨n,h⟩ := uniformFloor x ne
  refine h.trans (ENNReal.toReal_mono (paired.fin _) (measure_mono ?_))
  intro w hw
  have anti : Antitone (fun t => ‖walk x (pre w t)‖) := fun _ _ a => less w x a
  exact ⟨_,(dypos n).trans_le (le_ciInf hw),
    tendsto_atTop_ciInf anti ⟨dy n,by rintro _ ⟨t,rfl⟩; exact hw t⟩⟩
end
end FloorBound
