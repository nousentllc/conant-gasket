import Bands
open Six Reach ReachBudget Ink Polynomial
open Conant hiding X
namespace Fast
noncomputable section

abbrev Line := ℕ → K
def one (i : ℕ) : K := if i=0 then 1 else 0
def inv (i : ℕ) : K := (-1:K)^i * 2^tri i
def eta (u : Line) (k : ℕ) := one k * (u 0 + u 1) - inv k * u 1

theorem deltaJ (e : Bool) (k : ℕ) : action e one k = if e then one k else 0 := by
  rw [action,Finset.sum_eq_single 0]
  · cases k <;> cases e <;> simp [j,one]
  · intro i _ hi
    simp [one,hi]
  · simp

theorem jOne (i k : ℕ) :
    jap 2 1 (i+1) k = kap 2 0 (i+1) k + kap 2 0 i k := by
  rw [japSucc,kap,kap,kap]
  have f : (1+X:ℤ[X])^(1+1)*Qp 2^i =
      (1+X)^0*Qp 2^(i+1)+(1+X)^0*Qp 2^i := by rw [pow_succ (Qp 2)]; unfold Qp; ring
  rw [f,coeff_add]

theorem telescope (k n : ℕ) :
    ∑ i ∈ Finset.range (n+1), jap 2 1 i k * (-1:ℤ)^i =
    kap 2 0 n k * (-1:ℤ)^n := by
  induction n with
  | zero => cases k <;> simp [jap,kap,coeff_one,coeff_X]
  | succ n ih =>
    rw [Finset.sum_range_succ,ih,jOne,pow_succ]
    ring

theorem jSum (i k : ℕ) : jap 2 0 i (k+1) + jap 2 0 i k = jap 2 1 i (k+1) := by
  cases i with
  | zero => simp [jap,kap,coeff_one,coeff_X]
  | succ i =>
    rw [japSucc,japSucc,japSucc,kap,kap,kap]
    have f : (1+X:ℤ[X])^(1+1)*Qp 2^i =
      (1+X)^(1+0)*Qp 2^i + X*((1+X)^(1+0)*Qp 2^i) := by ring
    rw [f,coeff_add,coeff_X_mul]

theorem jZeroInv (k : ℕ) :
    ∑ i ∈ Finset.range (k+2), jap 2 0 i k * (-1:ℤ)^i = -(-1:ℤ)^k := by
  induction k with
  | zero =>
    have z : jap 2 0 0 0 = 0 := by simp [jap,kap,coeff_one]
    have o : jap 2 0 1 0 = 1 := by rw [japSucc,binomialKap]; norm_num [poly]
    norm_num [Finset.sum_range_succ,z,o]
  | succ k ih =>
    have t := telescope (k+1) (k+2)
    rw [kap_eq_zero _ _ (by omega),zero_mul] at t
    simp_rw [← jSum,add_mul,Finset.sum_add_distrib] at t
    have drop : jap 2 0 (k+2) k = 0 := by
      rw [japSucc,kap_eq_zero _ _ (by omega)]
    have h2 : ∑ i ∈ Finset.range (k+2+1), jap 2 0 i k * (-1:ℤ)^i = -(-1:ℤ)^k := by
      rw [Finset.sum_range_succ,drop,zero_mul,add_zero,ih]
    rw [h2] at t
    rw [pow_succ (-1:ℤ) k]
    linarith

theorem invJ (e : Bool) (k : ℕ) :
    action e inv k = if e then 0 else -inv k := by
  have H : action e inv k =
      ((∑ i ∈ Finset.range (k+2), jap 2 e.toNat i k * (-1:ℤ)^i : ℤ) : K)*2^tri k := by
    rw [action,Int.cast_sum,Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i _
    rw [inv,mul_comm ((-1:K)^i),← mul_assoc,scaleJ]
    push_cast
    ring
  rw [H]
  cases e
  · simp [jZeroInv,inv]
  · simp only [Bool.toNat_true,telescope k (k+1),kap_eq_zero 2 0 (Nat.lt_succ_self k)]
    simp
end
end Fast
