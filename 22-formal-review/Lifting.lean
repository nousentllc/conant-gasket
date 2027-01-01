import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Module.Pi
namespace Lifting

-- Triple and first vertical tail for C=g=0, with all binomial data explicit.
structure State (R : Type) where
  p : R
  h : R
  l : R
  u : R
  v : R
  w : R

variable {R : Type} [CommRing R]
def level (e a f b : R) (x : State R) : State R :=
  let t := x.h + e*x.p
  let z := e*x.h + a*x.p
  ⟨x.p + f*t,x.h - f*z,e*x.p + f*z,x.u + f*x.p + b*t,
   x.v + f*x.h - b*z,e*x.u + f*e*x.p + b*z⟩

def kill (x : State R) := level 0 0 0 0 (level 1 0 (-1) 1 (level 1 0 1 0 x))

theorem oddBlock (x : State R) :
    kill x = ⟨0,0,0,x.u+x.p,x.v+x.h,0⟩ := by
  cases x
  simp [kill,level]
  constructor <;> ring

theorem inherited (x : State R) (h : x.p = 0) (j : x.h = 0)
    (w : List (R × R × R × R)) :
    let y := w.foldl (fun y d => level d.1 d.2.1 d.2.2.1 d.2.2.2 y) x
    y.p = 0 ∧ y.h = 0 ∧ y.u = x.u ∧ y.v = x.v := by
  induction w generalizing x with
  | nil => exact ⟨h,j,rfl,rfl⟩
  | cons d w ih =>
    simp only [List.foldl_cons]
    have H := ih (level d.1 d.2.1 d.2.2.1 d.2.2.2 x)
      (by simp [level,h,j]) (by simp [level,h,j])
    exact ⟨H.1,H.2.1,H.2.2.1.trans (by simp [level,h,j]),H.2.2.2.trans (by simp [level,h,j])⟩

theorem oddWitness (p : ℕ) [Fact p.Prime] (w : List (ZMod p × ZMod p × ZMod p × ZMod p)) :
    let seed : State (ZMod p) := ⟨1,1,0,0,0,0⟩
    let y := w.foldl (fun y d => level d.1 d.2.1 d.2.2.1 d.2.2.2 y) (kill seed)
    y.u ≠ 0 ∧ y.v ≠ 0 := by
  dsimp only
  rw [oddBlock]
  have H := inherited (R:=ZMod p) ⟨0,0,0,0+1,0+1,0⟩ rfl rfl w
  exact ⟨by rw [H.2.2.1]; simp,by rw [H.2.2.2]; simp⟩

-- Strict block triangularity modulo p raises the divisibility of all coordinates
-- after D applications. Coordinates are integers before projection.
variable {ι : Type}
def initial (p : ℤ) (grade : ι → ℕ) (n : ℕ) (x : ι → ℤ) :=
  ∀ i, grade i < n → p ∣ x i

theorem filtration (T : (ι → ℤ) → (ι → ℤ)) (p : ℤ) (grade : ι → ℕ)
    (lower : ∀ x i, initial p grade (grade i) x → p ∣ T x i)
    (n : ℕ) (x : ι → ℤ) : initial p grade n (T^[n] x) := by
  induction n with
  | zero => intro i h; omega
  | succ n ih =>
    intro i hi
    rw [Function.iterate_succ_apply']
    exact lower _ i (fun j hj => ih j (by omega))

theorem liftPower (T : (ι → ℤ) → (ι → ℤ)) (p : ℤ) (grade : ι → ℕ) (D : ℕ)
    (lower : ∀ x i, initial p grade (grade i) x → p ∣ T x i)
    (height : ∀ i, grade i < D)
    (linear : ∀ (a : ℤ) (x : ι → ℤ), T (a • x) = a • T x)
    (k : ℕ) (x : ι → ℤ) : ∀ i, p^k ∣ (T^[D*k] x) i := by
  induction k generalizing x with
  | zero => simp
  | succ k ih =>
    have h := filtration T p grade lower D x
    choose y hy using fun i => h i (height i)
    have hx : T^[D] x = p • y := funext hy
    have comm (n : ℕ) : T^[n] (p • y) = p • T^[n] y := by
      induction n with
      | zero => rfl
      | succ n hn => rw [Function.iterate_succ_apply',hn,linear,Function.iterate_succ_apply']
    intro i
    rw [Nat.mul_succ,Function.iterate_add_apply,hx,comm,pow_succ',Pi.smul_apply,smul_eq_mul]
    exact mul_dvd_mul_left _ (ih y i)

theorem firstObstruction (p r : ℕ) (hp : 0 < p) (a z t : ℤ)
    (ha : ¬ (p:ℤ) ∣ a) (hz : ¬ (p:ℤ) ∣ z) (prime : Prime (p:ℤ)) :
    ¬ (p:ℤ)^(r+1) ∣ (p:ℤ)^r * a * z + (p:ℤ)^(r+1)*t := by
  intro h
  have H := (dvd_add_left (dvd_mul_right ((p:ℤ)^(r+1)) t)).mp h
  rw [pow_succ,mul_assoc] at H
  have h0 : (p:ℤ)^r ≠ 0 := by positivity
  exact (prime.dvd_or_dvd ((mul_dvd_mul_iff_left h0).mp H)).elim ha hz
end Lifting
