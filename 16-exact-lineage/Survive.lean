import Sharp
open Real Filter Topology
noncomputable section
namespace Atlas
attribute [local irreducible] flow
variable {c : Sample} {s : Bool} {i : ℕ}

theorem positiveBin (p : Ready c) (hi : admissible c i) (s : Bool) :
    0 < limitLaw c s (readout c s i) := by
  let j := readout c s i
  let f := cell c s j
  have g : Good c f := cellGood c s j
  have init : box c f 0 0 1 := cellBox p s j
  have u := (originOK p.ok).1
  have r : 0 < flow c f 7 0 := by
    have h := minor p.ok g u.1 (get 21 c.fromRoot i) 7
    rw [((line p.ok hi.1).2.2 hi.2).1] at h
    have v : 0 < f i := by simp [f,cell,j,live,hi.2]
    exact v.trans_le h
  let a := flow c f 7 0 / (8589934592 * U c 7 0)
  have ap : 0 < a := div_pos r (mul_pos (by norm_num) (upos p 7 u))
  have t : box c f 7 0 1 := later p init 7
  have m : box c f (7+4) a 1 := by
    intro k hk
    refine ⟨?_,(later p t 4 k hk).2⟩
    by_cases e : k = c.sink
    · have z : U c (7+4) k = 0 := (positiveFlow p.ok (testGood p.ok) _ k hk).2 e
      rw [z,mul_zero]
      exact (positiveFlow p.ok g _ k hk).1
    have x := (pin p t g ⟨hk,e⟩).1
    simp only [zero_mul,sub_zero] at x
    exact (mul_le_mul_of_nonneg_left (common p 7 ⟨hk,e⟩) ap.le).trans (by
      rw [show a * (8589934592 * U c 7 0) = flow c f 7 0 from
        div_mul_cancel₀ _ (mul_pos (by norm_num : (0:ℝ) < 8589934592) (upos p 7 u)).ne']
      exact x)
  exact div_pos (ap.trans_le (capture p m).1) (coeffPos p)

theorem limitingMass (v : Verified c) (s : Bool) :
    ∑ j ∈ Finset.range (bins c s), limitLaw c s j = 1 := by
  have h := tendsto_finsetSum (Finset.range (bins c s))
    (f:=fun j n => law c s n j) (fun j _ => limiting v.toReady s j)
  simp only [lawSum v] at h
  exact tendsto_nhds_unique h tendsto_const_nhds

theorem limitingNonneg (v : Verified c) (s : Bool) (j : ℕ) : 0 ≤ limitLaw c s j := by
  apply ge_of_tendsto (limiting v.toReady s j)
  exact Eventually.of_forall fun n => div_nonneg
    (positiveFlow v.ok (cellGood c s j) n 0 (originOK v.ok).1.1).1 (Mpos v.toReady n).le

theorem rich (v : Verified c) (s : Bool) {i k : ℕ} (hi : admissible c i) (hk : admissible c k)
    (e : readout c s i ≠ readout c s k) : 0 < shannon c s (limitLaw c s) := by
  let x := readout c s i
  let y := readout c s k
  let l := Finset.range (bins c s)
  have a : x ∈ l := Finset.mem_range.mpr (within v s hi.1)
  have b : y ∈ l := Finset.mem_range.mpr (within v s hk.1)
  have u : 0 < limitLaw c s x := positiveBin v.toReady hi s
  have t : 0 < limitLaw c s y := positiveBin v.toReady hk s
  have hi' (j : ℕ) (hj : j ∈ l) : limitLaw c s j ≤ 1 :=
    (Finset.single_le_sum (f:=limitLaw c s) (fun k _ => limitingNonneg v s k) hj).trans_eq (limitingMass v s)
  have w : limitLaw c s x < 1 := by
    have z : y ∈ l.erase x := Finset.mem_erase.mpr ⟨Ne.symm e,b⟩
    have q := Finset.single_le_sum (f:=limitLaw c s) (fun k _ => limitingNonneg v s k) z
    have r := Finset.add_sum_erase l (limitLaw c s) a
    have m : ∑ j ∈ l, limitLaw c s j = 1 := limitingMass v s
    linarith only [q,r,m,t]
  apply div_pos _ (log_pos (by norm_num))
  apply lt_of_lt_of_le _ (Finset.single_le_sum
    (f:=fun j => negMulLog (limitLaw c s j))
    (fun j h => negMulLog_nonneg (limitingNonneg v s j) (hi' j h)) a)
  rw [negMulLog_eq_neg,neg_pos]
  exact mul_log_neg u w

theorem retained (s : Bool) : ∃ D : ℝ, 0 < D ∧ Tendsto (conditional D1.spec s) atTop (𝓝 D) := by
  refine ⟨_,?_,conditionalLimit forwardReady s⟩
  exact rich F s (i:=0) (k:=1) (by decide +kernel) (by decide +kernel)
    (by cases s <;> decide +kernel)
end Atlas
