import CutRoot
open Six PowerSeries Formal
namespace Cut
noncomputable section
def Z (q : ℕ) : W := mk (root q)
def A (q : ℕ) : W := mk (eps q)
theorem z0 (q : ℕ) : constantCoeff (Z q) = 0 := by
  rw [← coeff_zero_eq_constantCoeff,Z,coeff_mk,rootEq]; rfl
theorem a0 (q : ℕ) : constantCoeff (A q) = 0 := by
  rw [← coeff_zero_eq_constantCoeff,A,coeff_mk,epsEq]; rfl

theorem powerCoeff (q i k : ℕ) : coeff k (Z q ^ i) = powers (root q) i k := by
  induction i generalizing k with
  | zero => rw [pow_zero,coeff_one,powers]
  | succ i ih =>
    cases k with
    | zero => rw [pow_succ',coeff_zero_eq_constantCoeff,map_mul,z0,zero_mul,powers]
    | succ k =>
      rw [pow_succ',mulDD,powers,Mult.D,Finset.sum_range_succ']
      simp only [coeff_zero_eq_constantCoeff,z0,zero_mul,add_zero,Nat.succ_sub_succ_eq_sub]
      apply Finset.sum_congr rfl
      intro j _
      rw [ih,Z,coeff_mk]

def L (q : ℕ) (w : W) : W :=
  ∑ i ∈ Finset.range (4*q+1), C ((b q).choose (i+2) : K)*w^(i+1)
theorem l0 (q : ℕ) : constantCoeff (L q (Z q)) = 0 := by
  simp [L,z0]
theorem lCoeff (q n : ℕ) : coeff (n+1) (L q (Z q)) = tail q (root q) n := by
  simp only [L,map_sum,coeff_C_mul,powerCoeff,tail]

theorem polynomial (q : ℕ) (w : W) :
    (1+w)^b q = 1 + (C (b q : K) + L q w)*w := by
  rw [add_comm (1:W),add_pow]
  simp only [one_pow,mul_one]
  rw [show b q + 1 = (4*q+1)+1+1 by unfold b; omega,Finset.sum_range_succ',Finset.sum_range_succ']
  simp only [Nat.choose_zero_right,Nat.cast_one,pow_zero,mul_one,L,add_mul,Finset.sum_mul,
    map_natCast,show 0+1=1 by rfl,Nat.choose_one_right,pow_one]
  rw [add_comm _ (1:W),add_comm ((∑ i ∈ Finset.range (4*q+1), w^(i+1+1)*↑((b q).choose (i+1+1))) : W) _]
  congr 1
  congr 1
  · ring
  · apply Finset.sum_congr rfl
    intro i _
    ring

theorem solve (q d : ℕ) (hd : 0 < d) (t : ℕ → K)
    (h0 : t 0 = 0) (h1 : t 1 = 1/(d:K))
    (hn : ∀ n, t (n+2) = -(Mult.D n fun i j => t (i+1)*tail q (root q) j)/(d:K)) :
    (C (d:K) + L q (Z q))*mk t = X := by
  have nz : (d:K) ≠ 0 := by exact_mod_cast hd.ne'
  have ht : constantCoeff (mk t) = 0 := by rw [← coeff_zero_eq_constantCoeff,coeff_mk,h0]
  rw [add_mul,mul_comm (L _ _)]
  ext n
  rw [map_add,coeff_C_mul,coeff_mk]
  match n with
  | 0 => simp [h0,ht]
  | 1 =>
    rw [h1,mulDD,Mult.D]
    simp [Finset.sum_range_succ,h0,l0,nz,div_eq_mul_inv]
  | n+2 =>
    rw [posProd _ _ ht (l0 q),hn]
    simp only [coeff_mk,lCoeff,coeff_X,show n+2 ≠ 1 by omega,↓reduceIte]
    field_simp
    ring

theorem zSolve (q : ℕ) : (C (b q : K) + L q (Z q))*Z q = X := by
  apply solve q (b q) (by unfold b; omega)
  · rw [rootEq]; rfl
  · rw [rootEq]; rfl
  · intro n; rw [rootEq]; rfl
theorem aSolve (q : ℕ) : (C (beta q : K) + L q (Z q))*A q = X := by
  apply solve q (beta q) (by unfold beta; omega)
  · rw [epsEq]; rfl
  · rw [epsEq]; rfl
  · intro n; rw [epsEq]; rfl

theorem rootLaw (q : ℕ) : (1+Z q)^b q = 1+X := by rw [polynomial,zSolve]
theorem epsilonLaw (q : ℕ) : (X-Z q)*A q = X*Z q := by
  have h : X-Z q = (C (beta q : K) + L q (Z q))*Z q := by
    have hb : b q = beta q + 1 := rfl
    calc
      _ = (C (b q : K) + L q (Z q))*Z q - Z q := by rw [zSolve]
      _ = _ := by rw [hb,Nat.cast_add,Nat.cast_one,map_add,map_one]; ring
  rw [h,mul_right_comm,aSolve]
end
end Cut
