import Encode
open Reach ReachBudget Six Polynomial
open Conant hiding X
namespace Ink
noncomputable section

theorem quadratic : Qp 2 = (X:ℤ[X])^1 * (X+C 2) := by
  norm_num [Qp]; ring

theorem binomialKap (e i k : ℕ) : kap 2 e i k = (poly e i k : ℤ) := by
  rw [kap,quadratic,pow_one,mul_pow,mul_left_comm,coeff_X_pow_mul']
  unfold poly
  rw [Nat.cast_sum]
  split
  · rename_i hi
    rw [coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ
      (fun a b => ((1+X:ℤ[X])^e).coeff a * ((X+C 2:ℤ[X])^i).coeff b)]
    apply Finset.sum_congr_of_eq_on_inter
    · intro a _ ha
      rw [coeff_one_add_X_pow,Nat.choose_eq_zero_of_lt (by simp only [Finset.mem_range] at ha; omega)]
      simp
    · intro a _ ha
      simp only [Finset.mem_range] at ha
      simp [show ¬ i+a ≤ k by omega]
    · intro a ha _
      rw [coeff_one_add_X_pow,coeff_X_add_C_pow]
      simp only [Finset.mem_range] at ha
      rw [ite_eq_left (by omega : i+a ≤ k)]
      push_cast
      ring
  · rename_i hi
    symm
    apply Finset.sum_eq_zero
    intro a _
    simp [show ¬i+a ≤ k by omega]

theorem japSucc (e i k : ℕ) : jap 2 e (i+1) k = kap 2 (1+e) i k := by
  have H : (1+X:ℤ[X])^e * Qp 2^(i+1) =
      X * ((1+X)^(1+e) * Qp 2^i + (1+X)^e * Qp 2^i) := by
    rw [pow_succ,pow_add,quadratic]
    norm_num; ring
  simp only [jap,Nat.succ_ne_zero,↓reduceIte,Nat.add_sub_cancel,kap]
  rw [H,coeff_X_mul,coeff_add,add_sub_cancel_right]

theorem cutPoly (e i k : ℕ) (h : 2*i+e < k) : poly e i k = 0 := by
  apply Finset.sum_eq_zero
  intro a ha
  rw [Finset.mem_range] at ha
  split
  · rw [Nat.choose_eq_zero_of_lt (show i < k-i-a by omega)]
    simp
  · rfl

theorem scalePull (e : Bool) (k i : ℕ) :
    pull e k i * 2^tri i = (kap 2 e.toNat i k : K)*2^tri k := by
  rw [binomialKap,Int.cast_natCast,pull]
  by_cases hi : k < i
  · have z : poly e.toNat i k = 0 := by
      apply Finset.sum_eq_zero
      intro a _
      simp [show ¬i+a ≤ k by omega]
    simp [z]
  split
  · rename_i hk
    rw [cutPoly _ _ _ (by cases e <;> simp <;> omega)]
    simp
  · rw [mul_assoc,← pow_add,Nat.sub_add_cancel (mono i k (by omega))]

theorem scaleJ (e : Bool) (k i : ℕ) :
    j e k i * 2^tri i = (jap 2 e.toNat i k : K)*2^tri k := by
  cases i with
  | zero =>
    cases e <;> cases k <;> simp [j,jap,kap,tri,coeff_one,coeff_X]
  | succ i =>
    rw [japSucc,binomialKap,Int.cast_natCast]
    have low (h : k < i) : poly (1+e.toNat) i k = 0 := by
      · apply Finset.sum_eq_zero
        intro a _
        simp [show ¬i+a ≤ k by omega]
    by_cases shift : i = k
    · subst i
      have diag : poly (1+e.toNat) k k = 2^k := by
        cases e <;> simp [poly]
      rw [jshift,diag,tri]
      push_cast
      rw [pow_add]; ring
    rw [j]
    split
    · rename_i h
      rw [cutPoly _ _ _ (by cases e <;> simp <;> omega)]
      simp
    simp only [show i+1 ≠ k+1 by omega,Nat.succ_ne_zero,↓reduceIte,Nat.add_sub_cancel]
    by_cases li : k < i
    · rw [low li]
      simp
    rw [mul_assoc,← pow_add,Nat.sub_add_cancel (mono _ _ (by omega))]
end
end Ink
