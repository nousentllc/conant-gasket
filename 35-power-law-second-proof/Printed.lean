import LocalProof
open MeasureTheory FixedTrial FloorBound Ladder
/-! Theorem 8.18 as printed: `region k` belongs to `2^(k+1)` colours, so `n = k+1`. -/
namespace Printed
noncomputable section
set_option maxRecDepth 4096

theorem atMostOne (k : ℕ) : (volume (Share.region k)).toReal ≤ 1 := by
  refine (ENNReal.toReal_mono (by rw [Share.squareArea]; exact ENNReal.ofReal_ne_top)
    (measure_mono (Share.onPage k))).trans ?_
  rw [Share.squareArea]
  norm_num

theorem smallDelta : delta ≤ 1/10 := by
  have a : Real.log 2 ≤ Real.log ratio := Real.log_le_log (by norm_num) (by norm_num [ratio,A])
  have a2 := Real.log_two_gt_d9
  have b : -Real.log factor ≤ 1/100 := by
    rw [← Real.log_inv]
    refine (Real.log_le_sub_one_of_pos (inv_pos.mpr factorPos)).trans ?_
    norm_num [factor,saving]
  unfold delta
  rw [div_le_iff₀ (Real.log_pos ratioGt)]
  linarith

theorem power818 (k : ℕ) :
    (volume (Share.region k)).toReal ≤ 3 * ((k+1:ℕ):ℝ)^(-(7.5*10^(-42:ℤ)) : ℝ) := by
  have big : (1:ℝ) ≤ ((k+1:ℕ):ℝ) := by exact_mod_cast Nat.succ_le_succ (Nat.zero_le k)
  rcases Nat.eq_zero_or_pos k with h|h
  · subst h
    refine (atMostOne 0).trans ?_
    rw [Nat.zero_add,Nat.cast_one,Real.one_rpow,mul_one]
    norm_num
  have x0 : (0:ℝ) < ((k+1:ℕ):ℝ) := by linarith
  have k1 : (1:ℝ) ≤ k := by exact_mod_cast h
  refine (Local.everyColour k h).trans ?_
  have s1 : ((k:ℝ)/17)^(-delta) ≤ (((k+1:ℕ):ℝ)/34)^(-delta) :=
    Real.rpow_le_rpow_of_nonpos (by positivity) (by push_cast; linarith) (neg_nonpos.mpr deltaPos.le)
  have s2 : (((k+1:ℕ):ℝ)/34)^(-delta) = ((k+1:ℕ):ℝ)^(-delta) * (34:ℝ)^delta := by
    rw [Real.div_rpow x0.le (by norm_num),Real.rpow_neg (by norm_num : (0:ℝ) ≤ 34),div_inv_eq_mul]
  have s3 : (34:ℝ)^delta ≤ 3/2 := by
    refine (Real.rpow_le_rpow_of_exponent_le (by norm_num) smallDelta).trans ?_
    rw [show (1/10:ℝ) = ((10:ℕ):ℝ)⁻¹ by norm_num]
    exact (Real.rpow_inv_le_iff_of_pos (by norm_num) (by norm_num) (by norm_num)).mpr (by norm_num)
  have s4 : ((k+1:ℕ):ℝ)^(-delta) ≤ ((k+1:ℕ):ℝ)^(-(7.5*10^(-42:ℤ)) : ℝ) :=
    Real.rpow_le_rpow_of_exponent_le big (neg_le_neg Local.exponent)
  have p := Real.rpow_nonneg x0.le (-delta)
  calc 2 * ((k:ℝ)/17)^(-delta) ≤ 2 * (((k+1:ℕ):ℝ)^(-delta) * (34:ℝ)^delta) := by rw [← s2]; linarith
    _ ≤ 2 * (((k+1:ℕ):ℝ)^(-delta) * (3/2)) := by gcongr
    _ = 3 * ((k+1:ℕ):ℝ)^(-delta) := by ring
    _ ≤ _ := by gcongr
end
end Printed
#print axioms Printed.power818
