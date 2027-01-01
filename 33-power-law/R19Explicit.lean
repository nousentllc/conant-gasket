import R19Stop
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six FixedTrial R18
namespace Sprint
noncomputable section
set_option maxHeartbeats 1400000
set_option maxRecDepth 4096

def rate : ℝ := 137 / 10^44

theorem lowerRate : rate ≤ FixedTrial.delta := by
  have h : Real.log FixedTrial.ratio ≤ 56 := by
    have a := Real.log_le_log (zero_lt_one.trans ratioGt) (show FixedTrial.ratio ≤ (2:ℝ)^56 by norm_num [FixedTrial.ratio,A])
    rw [Real.log_pow] at a
    push_cast at a
    linarith [Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ) < 2)]
  rw [FixedTrial.delta,le_div_iff₀ (Real.log_pos ratioGt)]
  apply (mul_le_mul_of_nonneg_left h (show 0 ≤ rate by norm_num [rate])).trans
  apply le_trans _ (neg_le_neg (Real.log_le_sub_one_of_pos factorPos))
  norm_num [rate,factor,saving]

theorem smallScale : (34:ℝ)^FixedTrial.delta ≤ factor⁻¹ := by
  have a : (34:ℝ) ≤ FixedTrial.ratio := by norm_num [FixedTrial.ratio,A]
  apply (Real.rpow_le_rpow (by norm_num) a deltaPos.le).trans
  rw [Real.rpow_def_of_pos (zero_lt_one.trans ratioGt),FixedTrial.delta,
    mul_div_cancel₀ _ (Real.log_pos ratioGt).ne',Real.exp_neg,Real.exp_log factorPos]

theorem explicit818 (K : ℕ) (h : 1 ≤ K) :
    (volume (Share.region (K-1))).toReal ≤ 2 * (K:ℝ)^(-rate) := by
  have p : 0 < (K:ℝ) := by exact_mod_cast h
  have f := factorPos
  have e : factor⁻¹ * ((34:ℝ)^FixedTrial.delta) ≤ 2 :=
    (mul_le_mul_of_nonneg_left smallScale (inv_nonneg.mpr f.le)).trans (by norm_num [factor,saving])
  apply le_trans _ (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow_of_exponent_le (by exact_mod_cast h : (1:ℝ) ≤ K) (neg_le_neg lowerRate))
      (by norm_num : (0:ℝ) ≤ 2))
  apply le_trans _ (mul_le_mul_of_nonneg_right e (by positivity : 0 ≤ (K:ℝ)^(-FixedTrial.delta)))
  rw [mul_assoc,mul_comm ((34:ℝ)^FixedTrial.delta),
    ← inv_inv ((34:ℝ)^FixedTrial.delta),← Real.rpow_neg (by norm_num : (0:ℝ) ≤ 34),
    ← div_eq_mul_inv,← Real.div_rpow p.le (by norm_num)]
  by_cases z : 17 ≤ K-1
  · apply (polynomial (K-1) z).trans
    apply mul_le_mul_of_nonneg_left _ (inv_nonneg.mpr f.le)
    apply Real.rpow_le_rpow_of_nonpos (by positivity) _ (neg_nonpos.mpr deltaPos.le)
    rw [Nat.cast_sub h,Nat.cast_one]
    linarith [show (18:ℝ) ≤ K by exact_mod_cast (by omega : 18 ≤ K)]
  rw [Share.areaLaw]
  have b : prob (B (K-1)) ≤ 1 := (mono (Set.subset_univ _)).trans (by simp [prob,paired.one])
  apply b.trans
  apply one_le_mul_of_one_le_of_one_le ((one_le_inv₀ f).mpr rangeFactor.2.le)
  rw [Real.rpow_neg (by positivity)]
  exact (one_le_inv₀ (by positivity)).mpr
    (Real.rpow_le_one (by positivity) (by rw [div_le_one (by norm_num)]; exact_mod_cast (by omega : K ≤ 34)) deltaPos.le)
#print axioms Sprint.explicit818
