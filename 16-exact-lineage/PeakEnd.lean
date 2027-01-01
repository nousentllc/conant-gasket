import Tail
open Real
noncomputable section
namespace Atlas
theorem tangent {x y : ℝ} (hx : 0 < x) (hy : 0 ≤ y) (e : y ≠ x) :
    negMulLog y < negMulLog x + (x-y)*(log x + 1) := by
  by_cases t : y = 0
  · rw [t,negMulLog_zero]
    unfold negMulLog
    linarith
  have h := self_sub_one_lt_mul_log (div_nonneg hy hx.le)
    (fun u => e ((div_eq_one_iff_eq hx.ne').mp u))
  rw [log_div t hx.ne'] at h
  have q := mul_lt_mul_of_pos_left h hx
  rw [mul_sub,mul_div_cancel₀ _ hx.ne',← mul_assoc,mul_div_cancel₀ _ hx.ne'] at q
  unfold negMulLog
  linarith

theorem binTangent {x y t : ℝ} (h : 0 ≤ y) (e : y ≤ x) (u : x ≤ t) :
    negMulLog y ≤ negMulLog x + (x-y)*(log t + 1) := by
  rcases e.eq_or_lt with v|v
  · simp [v]
  have pos := h.trans_lt v
  exact (tangent pos h v.ne).le.trans (add_le_add_right
    (mul_le_mul_of_nonneg_left (add_le_add_left (log_le_log pos u) _) (sub_nonneg.mpr e)) _)

theorem freqSum (s : Bool) (n : ℕ) :
    ∑ j ∈ Finset.range (bins D1.spec s), freq s n j = fraction D1.spec n := by
  simp only [fraction,freq,div_eq_mul_inv,← Finset.sum_mul,massSum F]

theorem tailStrict (s : Bool) (n : ℕ) (h : 17 ≤ n) :
    entropy D1.spec s (n+1) < entropy D1.spec s n := by
  have a : silentMass n < silentMass (n+1) := sub_lt_sub_left (liveFall n h) 1
  have b : 0 < silentMass n := by
    clear a
    induction n, h using Nat.le_induction with
    | base =>
      rw [initialMass false]
      exact div_pos (Nat.cast_pos.mpr seed17.2.2) (by positivity)
    | succ n h ih => exact ih.trans (sub_lt_sub_left (liveFall n h) 1)
  have t := tangent b (b.trans a).le a.ne'
  let l := log (silentMass n) + 1
  let J := Finset.range (bins D1.spec s)
  have y : (∑ j ∈ J, negMulLog (freq s (n+1) j)) ≤
      ∑ j ∈ J, (negMulLog (freq s n j) + (freq s n j - freq s (n+1) j)*l) := by
    apply Finset.sum_le_sum
    intro j hj
    have u : 0 ≤ qty D1.spec s (n+1) j := (positiveFlow D1.fit (cellGood _ s j) (n+1) 0
      (originOK D1.fit).1.1).1
    exact binTangent (div_nonneg u (by positivity)) (binFall s n j h)
      (dominated s n j h (Finset.mem_range.mp hj))
  unfold J l at y
  rw [Finset.sum_add_distrib,← Finset.sum_mul,Finset.sum_sub_distrib,freqSum,freqSum] at y
  unfold silentMass at y t
  unfold freq at y
  apply div_lt_div_of_pos_right _ (log_pos (by norm_num))
  linarith only [t,y]

set_option maxRecDepth 8192
attribute [local irreducible] entropy
def peak (s : Bool) : ℕ := if s then 3 else 6
theorem unimodal (s : Bool) (n : ℕ) :
    (n < peak s → entropy D1.spec s n < entropy D1.spec s (n+1)) ∧
    (peak s ≤ n → entropy D1.spec s (n+1) < entropy D1.spec s n) := by
  constructor
  · cases s
    · exact orderedRise n
    · exact freeRise n
  · intro h
    by_cases t : n < 17
    · cases s
      · exact orderedFall n h t
      · exact freeFall n h t
    · exact tailStrict s n (by omega)

theorem globalPeak (s : Bool) (n : ℕ) (h : n ≠ peak s) :
    entropy D1.spec s n < entropy D1.spec s (peak s) := by
  have l (j : ℕ) (u : j ≤ peak s) : entropy D1.spec s j ≤ entropy D1.spec s (peak s) := by
    induction u using Nat.decreasingInduction with
    | self => exact le_rfl
    | of_succ j t ih => exact ((unimodal s j).1 t).le.trans ih
  have r (j : ℕ) (u : peak s ≤ j) : entropy D1.spec s j ≤ entropy D1.spec s (peak s) := by
    induction j, u using Nat.le_induction with
    | base => exact le_rfl
    | succ j t ih => exact ((unimodal s j).2 t).le.trans ih
  by_cases u : n < peak s
  · exact ((unimodal s n).1 u).trans_le (l _ u)
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show n ≠ 0 by omega)
  exact ((unimodal s k).2 (by omega)).trans_le (r _ (by omega))
end Atlas
