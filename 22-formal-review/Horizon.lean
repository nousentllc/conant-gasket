import Mass
import Mathlib.Analysis.SpecificLimits.Basic
namespace Nine
open Filter
open scoped Topology

theorem cap (w : ℕ → ℝ) (hw : ∑ i ∈ Finset.range 81, w i = 1)
    (pos : ∀ i < 81, 0 ≤ w i) : 0 ≤ mean w liftP ∧ mean w liftP ≤ 27610188 := by
  constructor
  · exact Finset.sum_nonneg fun i hi =>
      mul_nonneg (pos i (Finset.mem_range.mp hi)) (Nat.cast_nonneg _)
  · calc
      _ ≤ ∑ i ∈ Finset.range 81, w i * 27610188 := by
        apply Finset.sum_le_sum
        intro i hi
        have hi' := Finset.mem_range.mp hi
        apply mul_le_mul_of_nonneg_left _ (pos i hi')
        unfold liftP
        exact_mod_cast (rows i hi').2.2.2
      _ = _ := by rw [← Finset.sum_mul,hw,one_mul]

theorem telescope {d : ℕ} {r : ℕ → List ℕ} (h : validRows d r) (hd : 0 < d)
    (w : ℕ → ℕ → ℝ) (hw : ∀ n, ∑ i ∈ Finset.range 81, w n i = 1)
    (update : ∀ n, mean (w n) (pulled r) = d * mean (w (n+1)) liftP)
    (n : ℕ) :
    7571880 * (∑ j ∈ Finset.range n, mean (w j) signal) - n * 1280555 =
      mean (w 0) liftP - mean (w n) liftP := by
  induction n with
  | zero => simp
  | succ n ih =>
    have E := weighted h (w n) (hw n)
    rw [update] at E
    have A : mean (w n) liftP + 5*256111 =
        mean (w (n+1)) liftP + 7571880 * mean (w n) signal := by
      apply mul_left_cancel₀ (show (d:ℝ) ≠ 0 by positivity)
      linarith
    rw [Finset.sum_range_succ,Nat.cast_succ]
    linarith

theorem timeAverage {d : ℕ} {r : ℕ → List ℕ} (h : validRows d r) (hd : 0 < d)
    (w : ℕ → ℕ → ℝ) (hw : ∀ n, ∑ i ∈ Finset.range 81, w n i = 1)
    (pos : ∀ n i, i < 81 → 0 ≤ w n i)
    (update : ∀ n, mean (w n) (pulled r) = d * mean (w (n+1)) liftP) :
    Tendsto (fun n : ℕ => (∑ j ∈ Finset.range n, mean (w j) signal) / n)
      atTop (𝓝 (256111 / 1514376)) := by
  have K := tendsto_const_div_atTop_nhds_zero_nat (27610188 : ℝ)
  have L := tendsto_const_div_atTop_nhds_zero_nat (-27610188 : ℝ)
  have limit : Tendsto (fun n : ℕ => (mean (w 0) liftP - mean (w n) liftP) / n)
      atTop (𝓝 0) := by
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le L K
    · intro n
      exact div_le_div_of_nonneg_right (by linarith [(cap _ (hw 0) (pos 0)).1,
        (cap _ (hw n) (pos n)).2]) (Nat.cast_nonneg _)
    · intro n
      exact div_le_div_of_nonneg_right (by linarith [(cap _ (hw 0) (pos 0)).2,
        (cap _ (hw n) (pos n)).1]) (Nat.cast_nonneg _)
  have T := (limit.add_const 1280555).div_const 7571880
  rw [show ((0:ℝ)+1280555)/7571880 = 256111/1514376 by norm_num] at T
  apply T.congr'
  filter_upwards [eventually_gt_atTop (0:ℕ)] with n hn
  rw [← telescope h hd w hw update n,sub_div,mul_div_cancel_left₀ _ (show (n:ℝ) ≠ 0 by positivity)]
  ring
end Nine
