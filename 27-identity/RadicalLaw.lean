import Realize
import Mathlib.RingTheory.PowerSeries.Substitution
open Six PowerSeries
namespace Formal
noncomputable section

def q : W := (1+X)^2-1
def rt : W := mk Mult.root
def eps : W := mk Mult.eps

theorem q0 : constantCoeff q = 0 := by simp [q]
theorem rt0 : constantCoeff rt = 0 := by
  rw [← coeff_zero_eq_constantCoeff,rt,coeff_mk,Mult.rootEq]; rfl
theorem eps0 : constantCoeff eps = 0 := by
  rw [← coeff_zero_eq_constantCoeff,eps,coeff_mk,Mult.epsEq]; rfl

def hom (a : W) (h : constantCoeff a = 0) : W →+* W where
  toFun f := subst a f
  map_zero' := by rw [← map_zero C,subst_C,map_zero,map_zero]
  map_one' := by rw [← map_one C,subst_C,map_one,map_one]
  map_add' f g := subst_add (HasSubst.of_constantCoeff_zero (a:=a) h) f g
  map_mul' f g := subst_mul (HasSubst.of_constantCoeff_zero (a:=a) h) f g
def sq := hom q q0
def sr := hom rt rt0

theorem expand (a : W) (h : constantCoeff a = 0) (f : W) (n : ℕ) :
    coeff n (hom a h f) =
      ∑ i ∈ Finset.range (n+1), coeff i f * coeff n (a^i) := by
  change coeff n (subst a f) = _
  rw [coeff_subst' (HasSubst.of_constantCoeff_zero (a:=a) h)]
  simp only [smul_eq_mul]
  apply finsum_eq_sum_of_support_subset
  intro i hi
  apply Finset.mem_range.mpr
  by_contra! g
  have z := X_pow_dvd_iff.mp (pow_dvd_pow_of_dvd (X_dvd_iff.mpr h) i) n g
  exact hi (by simp [z])

theorem constHom (a : W) (h : constantCoeff a = 0) (f : W) :
    constantCoeff (hom a h f) = constantCoeff f := by
  rw [← coeff_zero_eq_constantCoeff,expand]
  simp

theorem mulDD (u v : W) (k : ℕ) :
    coeff k (u*v) = Mult.D k (fun i j => coeff i u * coeff j v) := by
  rw [coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ
    (fun i j => coeff i u * coeff j v)]
  rfl

theorem posProd (u v : W) (hu : constantCoeff u=0) (hv : constantCoeff v=0) (n : ℕ) :
    coeff (n+2) (u*v) = Mult.D n (fun i j => coeff (i+1) u * coeff (j+1) v) := by
  rw [mulDD,Mult.D,Finset.sum_range_succ,Finset.sum_range_succ']
  simp only [Nat.sub_self,coeff_zero_eq_constantCoeff,hu,hv,mul_zero,zero_mul,add_zero]
  apply Finset.sum_congr rfl
  intro i hi
  have := Finset.mem_range.mp hi
  rw [show n+2-(i+1)=n-i+1 by omega]

theorem sqrtLaw : (1+rt)^2 = 1+X := by
  rw [show (1+rt)^2 = 1+(rt+rt+rt*rt) by ring]
  congr 1
  apply PowerSeries.ext
  intro n
  match n with
  | 0 => simp [rt0]
  | 1 =>
    have eq : coeff 1 rt = 1/2 := by rw [rt,coeff_mk,Mult.rootEq]; rfl
    rw [map_add,map_add,mulDD]
    norm_num [Mult.D,Finset.sum_range_succ,coeff_X,rt0,eq]
  | n+2 =>
    rw [map_add,map_add,posProd rt rt rt0 rt0,coeff_X]
    simp only [rt,coeff_mk,show n+2 ≠ 1 by omega,↓reduceIte]
    rw [Mult.rootEq (n+2),Mult.rtStep]
    ring

theorem epsilonLaw : (1+rt)*eps = X := by
  rw [add_mul,one_mul,mul_comm rt]
  apply PowerSeries.ext
  intro n
  match n with
  | 0 => simp [eps0]
  | 1 =>
    have eq : coeff 1 eps = 1 := by rw [eps,coeff_mk,Mult.epsEq]; rfl
    rw [map_add,mulDD]
    norm_num [Mult.D,Finset.sum_range_succ,coeff_X,rt0,eps0,eq]
  | n+2 =>
    rw [map_add,posProd eps rt eps0 rt0,coeff_X]
    simp only [eps,rt,coeff_mk,show n+2 ≠ 1 by omega,↓reduceIte]
    rw [Mult.epsEq (n+2),Mult.epsStep,neg_add_cancel]

theorem sqX : sq X = q := subst_X (HasSubst.of_constantCoeff_zero (a:=q) q0)

theorem sqRoot : sq rt = X := by
  have e := congrArg sq sqrtLaw
  rw [map_pow,map_add,map_one,map_add,map_one,sqX,q,add_sub_cancel] at e
  have d : (1+sq rt-(1+X))*(1+sq rt+(1+X)) = 0 := by
    linear_combination e
  rcases mul_eq_zero.mp d with h|h
  · exact add_left_cancel (sub_eq_zero.mp h)
  · have c := congrArg constantCoeff h
    rw [map_add,map_add,map_add,map_zero,map_one,constantCoeff_X,sq,constHom,rt0] at c
    norm_num at c

theorem sqEps : (1+X) * sq eps = q := by
  have h := congrArg sq epsilonLaw
  rwa [map_mul,map_add,map_one,sqRoot,sqX] at h

theorem undo (f : W) : sq (sr f) = f := by
  change subst q (subst rt f) = f
  rw [subst_comp_subst_apply (HasSubst.of_constantCoeff_zero (a:=rt) rt0)
    (HasSubst.of_constantCoeff_zero (a:=q) q0),show subst q rt = X from sqRoot]
  change MvPowerSeries.subst (fun _ : Unit => (X:W)) f = f
  have eq : (fun _ : Unit => (X:W)) = MvPowerSeries.X := by funext i; cases i; rfl
  rw [eq,MvPowerSeries.subst_self]; rfl
end
end Formal
