import CutOperators
open Six PowerSeries Formal
namespace CutOps
noncomputable section

theorem rawJ (q e a k : ℕ) (hk : k ≤ a+1) :
    coeff a (J q e (X^k)) = (AllCuts.raw q e (ht q) (et e) a k : K) := by
  cases k with
  | zero =>
    rw [jBasis0,drop,coeff_mk,AllCuts.raw]
    have h := congrArg (coeff (a+1)) (liftE e)
    rw [liftN,coeff_mk] at h
    exact h.symm
  | succ k =>
    rw [jBasis,coeff_mul_X_pow',ite_eq_left (by omega),liftN,coeff_mk,AllCuts.raw]

theorem rawSuper (q e a : ℕ) :
    AllCuts.raw q e (ht q) (et e) a (a+1) =
    AllCuts.J q e (ht q) (et e) a (a+1)*2^a := by
  rw [AllCuts.superdiag,AllCuts.raw,Nat.sub_self]
  change (4*q+1)*AllCuts.powE q e (ht q) (et e) a 0 + 0 = _
  rw [AllCuts.zeroCoeff,show AllCuts.width q = (2*q+1)*2 by unfold AllCuts.width; omega,
    mul_pow,add_zero,mul_assoc]

theorem weight (i : ℕ) : AllCuts.wt i = ReachBudget.tri i := by
  induction i with
  | zero => rfl
  | succ i ih => rw [AllCuts.wt,ReachBudget.tri,ih]

/-- The actual scaled matrix entry: apply the operator to the normalized
    monomial and multiply the output coefficient by its weight. -/
def basis (k : ℕ) : W := C ((2:K)^ReachBudget.tri k)⁻¹ * X^k
def matrix (op : W → W) (a k : ℕ) : K :=
  coeff a (op (basis k)) * 2^ReachBudget.tri a

theorem scale (q e : ℕ) (c : K) (f : W) :
    S q e (C c*f) = C c*S q e f ∧ J q e (C c*f) = C c*J q e f := by
  have h : drop (C c*f) = C c*drop f := by
    ext n
    rw [drop,coeff_mk,coeff_C_mul,coeff_C_mul,drop,coeff_mk]
  have hC : substG q (C c) = C c := subst_C _
  constructor
  · rw [S,S,map_mul,hC]; ring
  · rw [J,J,h,map_mul,constantCoeff_C,map_mul,map_mul,hC]; ring

theorem scaleLow (a k x : ℕ) (hk : k ≤ a) :
    ((2:K)^ReachBudget.tri k)⁻¹ * x * 2^ReachBudget.tri a =
    ((2^(AllCuts.wt a-AllCuts.wt k)*x : ℕ) : K) := by
  rw [← weight,← weight,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,
      show (2:K)^AllCuts.wt a = 2^(AllCuts.wt a-AllCuts.wt k)*2^AllCuts.wt k by
        rw [← pow_add,Nat.sub_add_cancel (AllCuts.monoWt hk)]]
  field_simp

theorem matrixS (q e a k : ℕ) :
    matrix (S q e) a k = (AllCuts.S q e (ht q) (et e) a k : K) := by
  rw [matrix,basis,(scale q e _ _).1,coeff_C_mul,sBasis,coeff_mul_X_pow',liftN,AllCuts.S]
  split
  · rename_i h
    rw [coeff_mk,scaleLow _ _ _ h]
  · simp

theorem matrixJ (q e a k : ℕ) :
    matrix (J q e) a k = (AllCuts.J q e (ht q) (et e) a k : K) := by
  rw [matrix,basis,(scale q e _ _).2,coeff_C_mul]
  by_cases hk : k ≤ a
  · rw [rawJ _ _ _ _ (by omega),scaleLow _ _ _ hk,AllCuts.J,ite_eq_left hk]
  by_cases hh : k = a+1
  · subst k
    rw [rawJ _ _ _ _ le_rfl,rawSuper,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,
        ReachBudget.tri,pow_add]
    field_simp
  · rw [AllCuts.band _ _ _ _ _ _ (by omega)]
    cases k with
    | zero => omega
    | succ k => rw [jBasis,coeff_mul_X_pow',ite_eq_right (by omega)]; simp
end
end CutOps
