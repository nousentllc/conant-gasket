import CutSeries
import Entries
open Six PowerSeries Formal
namespace CutOps
noncomputable section

def E (e : ℕ) : W := (1+X)^e
def G (q : ℕ) : W := E (Cut.b q) - 1
def drop (f : W) : W := mk fun n => coeff (n+1) f
def H (q : ℕ) := drop (E (Cut.b q))
theorem expandDrop (f : W) : drop f * X = f - C (constantCoeff f) := by
  ext n
  rw [← pow_one (X : W),coeff_mul_X_pow',map_sub,coeff_C]
  cases n <;> simp [drop]
theorem E0 (e : ℕ) : constantCoeff (E e) = 1 := by simp [E]
theorem shift (q : ℕ) : H q * X = G q := by rw [H,expandDrop,E0,map_one]; rfl
theorem g0 (q : ℕ) : constantCoeff (G q) = 0 := by simp [G,E0]
def substG (q : ℕ) := hom (G q) (g0 q)
theorem subX (q : ℕ) : substG q X = G q := subst_X (HasSubst.of_constantCoeff_zero (g0 q))
def S (q e : ℕ) (f : W) := E e * substG q f
def J (q e : ℕ) (f : W) :=
  C (constantCoeff f) * drop (E e) + (H q - 1)*E e*substG q (drop f)

/-- Paper's rational expression cleared of its two denominators. -/
theorem jLaw (q e : ℕ) (f : W) :
    X * G q * J q e f = E e * (G q-X) * substG q f -
      C (constantCoeff f) * (G q - X*E e) := by
  have h := congrArg (substG q) (expandDrop f)
  rw [map_mul,subX,map_sub,show substG q (C (constantCoeff f)) = C (constantCoeff f)
      from subst_C _] at h
  have k := expandDrop (E e)
  rw [E0,map_one] at k
  unfold J
  rw [← shift q] at h ⊢
  linear_combination C (constantCoeff f)*H q*X*k + (H q-1)*X*E e*h

theorem sDiff (q : ℕ) (f : W) : S q 1 f - S q 0 f = X*S q 0 f := by
  simp only [S,E,pow_one,pow_zero]; ring
theorem jDiff (q : ℕ) (f : W) :
    J q 1 f - J q 0 f = X*J q 0 f + C (constantCoeff f) := by
  have u : drop (E 1) = 1 := by
    apply X_mul_cancel
    rw [mul_comm X,expandDrop,E0,map_one,E,pow_one]; ring
  have v : drop (E 0) = 0 := by
    apply X_mul_cancel
    rw [mul_comm X,expandDrop,E0,map_one,E,pow_zero]; ring
  simp only [J,u,v]; simp only [E,pow_one,pow_zero]; ring

theorem binom (e n : ℕ) : coeff n (E e) = (e.choose n : K) := by
  induction e generalizing n with
  | zero =>
    cases n <;> simp [E,coeff_one]
  | succ e ih =>
    rw [show E (e+1) = E e + E e*X by unfold E; rw [pow_succ,mul_add,mul_one],
        map_add,← pow_one (X : W),coeff_mul_X_pow',ih]
    cases n with
    | zero => simp
    | succ n =>
      rw [Nat.choose_succ_succ,Nat.cast_add]
      simp [ih,add_comm]

def liftN (f : AllCuts.Series) : W := mk fun i => (f i : K)
theorem liftProd (f g : AllCuts.Series) :
    liftN (AllCuts.prod f g) = liftN f * liftN g := by
  ext n
  rw [mulDD,Mult.D,← List.toFinset_range,List.sum_toFinset _ List.nodup_range]
  simp only [liftN,coeff_mk,AllCuts.prod,Nat.cast_list_sum,List.map_map,Function.comp_def,Nat.cast_mul]
def ht (q n : ℕ) := (Cut.b q).choose (n+3)
def et (e n : ℕ) := e.choose (n+2)
theorem liftE (e : ℕ) : liftN (AllCuts.E e (et e)) = E e := by
  ext n
  rw [liftN,coeff_mk,binom]
  match n with
  | 0 => simp [AllCuts.E]
  | 1 => simp [AllCuts.E]
  | n+2 => rfl

theorem liftH (q : ℕ) : liftN (AllCuts.H q (ht q)) = H q := by
  ext n
  rw [liftN,coeff_mk,H,drop,coeff_mk,binom]
  match n with
  | 0 => simp [AllCuts.H,AllCuts.width,Cut.b]
  | 1 =>
    rw [AllCuts.H,Nat.choose_two_right,show Cut.b q - 1 = 4*q+1 by unfold Cut.b; omega,
      show Cut.b q = 2*(2*q+1) by unfold Cut.b; omega,mul_assoc,Nat.mul_div_cancel_left _ (by decide)]
  | n+2 => rfl

theorem liftBeta (q : ℕ) : liftN (AllCuts.betaH q (ht q)) = H q - 1 := by
  rw [← liftH]
  ext n
  rw [map_sub,coeff_one,liftN,liftN,coeff_mk,coeff_mk]
  cases n with
  | zero => simp [AllCuts.betaH,AllCuts.H,AllCuts.width]; ring
  | succ n => simp [AllCuts.betaH]

theorem liftPow (q e k : ℕ) :
    liftN (AllCuts.powE q e (ht q) (et e) k) = H q ^ k * E e := by
  induction k with
  | zero => rw [AllCuts.powE,liftE,pow_zero,one_mul]
  | succ k ih => rw [AllCuts.powE,liftProd,liftH,ih,pow_succ',mul_assoc]

theorem sBasis (q e k : ℕ) :
    S q e (X^k) = liftN (AllCuts.powE q e (ht q) (et e) k) * X^k := by
  rw [S,map_pow,subX,← shift,mul_pow,liftPow]; ring
theorem jBasis0 (q e : ℕ) : J q e (X^0) = drop (E e) := by
  have h : drop 1 = 0 := by
    apply X_mul_cancel
    rw [mul_comm X,expandDrop,map_one,map_one]; ring
  simp [J,h]
theorem jBasis (q e k : ℕ) :
    J q e (X^(k+1)) = liftN (AllCuts.prod (AllCuts.betaH q (ht q))
      (AllCuts.powE q e (ht q) (et e) k)) * X^k := by
  have h : drop (X^(k+1)) = X^k := by
    apply X_mul_cancel
    rw [mul_comm X,expandDrop,map_pow,constantCoeff_X,zero_pow (by omega : k+1 ≠ 0),
        map_zero,sub_zero,pow_succ']
  rw [J,h,map_pow,constantCoeff_X,zero_pow (by omega : k+1 ≠ 0),map_zero,zero_mul,
      zero_add,map_pow,subX,← shift,mul_pow,liftProd,liftBeta,liftPow]
  ring
end
end CutOps
