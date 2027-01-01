import Cancellation
import Mathlib.RingTheory.PowerSeries.NoZeroDivisors
open Six Reach Mult Ink PowerSeries
namespace Formal
noncomputable section
abbrev W := PowerSeries K
abbrev A := PowerSeries W
def embed : Series →+ A where
  toFun r := mk fun i => mk fun j => r (i,j)
  map_zero' := by
    apply PowerSeries.ext
    intro n
    apply PowerSeries.ext
    intro m
    simp
  map_add' := by
    intro a b
    apply PowerSeries.ext
    intro n
    apply PowerSeries.ext
    intro m
    simp

theorem read (r : Series) (i j : ℕ) :
    PowerSeries.coeff j (PowerSeries.coeff i (embed r)) = r (i,j) := by
  change PowerSeries.coeff j (PowerSeries.coeff i (mk (fun a => mk fun b => r (a,b)))) = _
  rw [coeff_mk,coeff_mk]

theorem faithful : Function.Injective embed := by
  intro a b h
  funext p
  rw [← read a p.1 p.2,← read b p.1 p.2,h]

def prod (a b : Series) : Series :=
  fun k => ∑ i ∈ box k, a i * b (k-i)

theorem product (a b : Series) : embed (prod a b) = embed a * embed b := by
  apply PowerSeries.ext
  intro i
  apply PowerSeries.ext
  intro j
  rw [read,coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ
    (fun p q => PowerSeries.coeff p (embed a) * PowerSeries.coeff q (embed b)),map_sum]
  unfold prod box
  rw [Finset.sum_product]
  apply Finset.sum_congr rfl
  intro k _
  rw [coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ
    (fun p q => PowerSeries.coeff p (PowerSeries.coeff k (embed a)) *
      PowerSeries.coeff q (PowerSeries.coeff (i-k) (embed b)))]
  simp only [read,Prod.mk_sub_mk]

def tau : A := embed Mult.coeff
def T : A := embed (two (PP false) (PP false) Mult.coeff)
def x : A := 1+X
def y : A := C (1+X)
def U : A := x^2-1
def V : A := y^2-1

theorem multiply (s : Series) : embed (mulTau s) = tau * embed s := by
  rw [tau,mul_comm,← product]
  apply congrArg embed
  funext k
  exact Finset.sum_congr rfl (fun i _ => mul_comm _ _)

theorem axisNZ {R : Type} [CommRing R] (nz : (1:R)+1 ≠ 0) :
    (1+X : PowerSeries R)^2-1 ≠ 0 := by
  intro h
  have v := congrArg (PowerSeries.coeff 1) h
  rw [show (1+X : PowerSeries R)^2-1 = X+X+X^2 by ring] at v
  simp only [map_add,coeff_X,coeff_X_pow,map_zero] at v
  exact nz (by simpa using v)

theorem regular : Function.Injective (fun a : A => U*V*a) := by
  have u : U ≠ 0 := axisNZ (by
    intro h
    have g := congrArg (PowerSeries.coeff 0) h
    simp only [map_add,coeff_one,↓reduceIte,map_zero] at g; norm_num at g)
  have v : V ≠ 0 := by
    have z : V = C ((1+X : W)^2-1) := by rw [V,y,map_sub,map_pow,map_one]
    rw [z]
    exact fun h => axisNZ (by norm_num : (1:K)+1 ≠ 0) (C_injective (h.trans (map_zero C).symm))
  exact fun _ _ h => mul_left_cancel₀ (mul_ne_zero u v) h

end
end Formal
