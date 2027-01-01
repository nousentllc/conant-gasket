import R17Bridge
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six
namespace FixedTrial
noncomputable section
set_option maxHeartbeats 1500000
set_option maxRecDepth 4096

def ratio : ℝ := (A:ℝ)^2
theorem ratioGt : 1 < ratio := by norm_num [ratio,A]
theorem factorPos : 0 < factor := by norm_num [factor,saving]
def delta := -Real.log factor / Real.log ratio
theorem deltaPos : 0 < delta :=
  div_pos (neg_pos.mpr (Real.log_neg factorPos rangeFactor.2)) (Real.log_pos ratioGt)

theorem power {v s : Address → ℕ} (H : LocalData v s) (k : ℕ) (hk : 17 ≤ k) :
    (volume (Share.region k)).toReal ≤ factor⁻¹ * ((k:ℝ)/17)^(-delta) := by
  have hx : 1 ≤ (k:ℝ)/17 := by
    rw [le_div_iff₀ (by norm_num : (0:ℝ)<17),one_mul]
    exact_mod_cast hk
  obtain ⟨j,hj,up⟩ := exists_nat_pow_near hx ratioGt
  have h : 17*(A^j)^2 ≤ k := by
    rw [le_div_iff₀ (by norm_num : (0:ℝ)<17),mul_comm] at hj
    unfold ratio at hj
    rw [← pow_mul,mul_comm 2 j,pow_mul] at hj
    exact_mod_cast hj
  apply (blankArea H k j h).trans
  have p := lt_trans zero_lt_one ratioGt
  have l : Real.log ratio ≠ 0 := (Real.log_pos ratioGt).ne'
  have eq : (ratio^(j+1))^(-delta) = factor^(j+1) := by
    rw [Real.rpow_def_of_pos (pow_pos p _),Real.log_pow]
    unfold delta
    rw [show (↑(j+1:ℕ):ℝ) * Real.log ratio * -(-Real.log factor / Real.log ratio) =
        (↑(j+1:ℕ):ℝ) * Real.log factor by field_simp]
    rw [← Real.log_pow,Real.exp_log (pow_pos factorPos _)]
  have b := Real.rpow_le_rpow_of_nonpos (lt_of_lt_of_le zero_lt_one hx) up.le
    (neg_nonpos.mpr deltaPos.le)
  rw [eq] at b
  apply le_trans _ (mul_le_mul_of_nonneg_left b (inv_nonneg.mpr factorPos.le))
  rw [pow_succ',inv_mul_cancel_left₀ factorPos.ne']
#print axioms FixedTrial.power
