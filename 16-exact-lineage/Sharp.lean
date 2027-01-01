import Distribution
open Real Filter Topology
noncomputable section
namespace Atlas
variable {c : Sample}

theorem balance (p : Ready c) :
    Tendsto (fun n : ℕ => -log (fraction c n) / n) atTop (𝓝 (log (8 / rate c))) := by
  obtain ⟨C,h,t⟩ := growth p
  have z := (t.log h.ne').div_atTop (tendsto_natCast_atTop_atTop (R:=ℝ))
  have u := (tendsto_const_nhds (x:=log (8 / rate c))).sub z
  rw [sub_zero] at u
  apply u.congr'
  filter_upwards [eventually_gt_atTop 0] with n hn
  have nz : (n : ℝ) ≠ 0 := (Nat.cast_pos.mpr hn).ne'
  simp only [fraction,log_div (Mpos p n).ne' (pow_pos (ratePos p) n).ne',
    log_div (Mpos p n).ne' (pow_pos (by norm_num : (0:ℝ)<8) n).ne',
    log_div (by norm_num : (8:ℝ) ≠ 0) (ratePos p).ne',log_pow]
  field_simp
  ring

theorem loss (p : Ready c) :
    Tendsto (fun n : ℕ => (negMulLog (1-fraction c n) / fraction c n) / n) atTop (𝓝 0) := by
  have t := (tendsto_const_nhds (x:=(1:ℝ))).div_atTop
    (tendsto_natCast_atTop_atTop (R:=ℝ))
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds t ?_ ?_
  · intro n
    obtain ⟨a,b⟩ := fracRange p n
    exact div_nonneg (div_nonneg (negMulLog_nonneg (sub_nonneg.mpr b)
      (sub_le_self _ a.le)) a.le) (Nat.cast_nonneg _)
  · intro n
    obtain ⟨a,b⟩ := fracRange p n
    exact div_le_div_of_nonneg_right ((div_le_one a).mpr (by
      simpa using negMulLog_le_one_sub_self (sub_nonneg.mpr b))) (Nat.cast_nonneg _)

theorem sharp (v : Verified c) (s : Bool) :
    Tendsto (fun n : ℕ => entropy c s n / (fraction c n * n)) atTop
      (𝓝 (log (8 / rate c) / log 2)) := by
  have h := (conditionalLimit v.toReady s).div_atTop
    (tendsto_natCast_atTop_atTop (R:=ℝ))
  have t := (((loss v.toReady).add (balance v.toReady)).div_const (log 2)).add h
  rw [zero_add,add_zero] at t
  apply t.congr'
  filter_upwards [eventually_gt_atTop 0] with n hn
  have nz : (n : ℝ) ≠ 0 := (Nat.cast_pos.mpr hn).ne'
  have u := (fracRange v.toReady n).1.ne'
  have l := (log_pos (by norm_num : (1:ℝ)<2)).ne'
  rw [chain v s n,negMulLog_def]
  field_simp

theorem speed : (788607386207:ℝ)/100000000000 ≤ rate D1.spec ∧
    rate D1.spec ≤ (788607386208:ℝ)/100000000000 := by
  have h := bounds forwardReady
  change (↑(788607386207:ℕ):ℝ)/100000000000 ≤ rate D1.spec ∧
    rate D1.spec ≤ (↑(788607386208:ℕ):ℝ)/100000000000 at h
  norm_num at h ⊢
  exact h

theorem collapse (s : Bool) :
    Tendsto (entropy D1.spec s) atTop (𝓝 0) ∧
    Tendsto (fun n : ℕ => entropy D1.spec s n / (fraction D1.spec n * n)) atTop
      (𝓝 (log (8 / rate D1.spec) / log 2)) ∧
    0 < log (8 / rate D1.spec) / log 2 := by
  have t : R D1.spec < 8 := by
    change (↑(788607386208:ℕ) : ℝ)/100000000000 < 8
    norm_num
  exact ⟨entropyZero F t s,sharp F s,div_pos (log_pos
    ((one_lt_div (ratePos forwardReady)).mpr ((bounds forwardReady).2.trans_lt t))) (log_pos (by norm_num))⟩
end Atlas
