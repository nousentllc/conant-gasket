import Conjugacy
open Conant Reach Six Mult Escape Page
namespace Ink
noncomputable section

theorem twoAdd (a b : Mat) (x y : Series) : two a b (x+y) = two a b x + two a b y := by
  funext k
  simp only [two,Pi.add_apply,mul_add,Finset.sum_add_distrib]

theorem tauAdd (x y : Series) : mulTau (x+y) = mulTau x + mulTau y := by
  funext k
  simp only [mulTau,Pi.add_apply,mul_add,Finset.sum_add_distrib]

theorem advanceAdd (e f : Bool) (x y : Series) :
    advance e f (x+y) = advance e f x + advance e f y := by
  simp only [advance,twoAdd,tauAdd]; abel

theorem childR (s : St ℤ) (e f : Bool) :
    liftPen (rArr (s.child 2 e.toNat f.toNat)) =
      two (PP e) (PP f) (liftPen (rArr s)) + two (JJ e) (PP f) (liftPen (pArr s)) := by
  funext k
  simp only [liftPen,rArr,pArr,St.child,St.t,two,Finset.sum_product_right,Pi.add_apply,
    PP,JJ, Int.cast_sum,Int.cast_mul,Int.cast_add,Finset.mul_sum,mul_add,Finset.sum_add_distrib,
    mul_assoc,mul_left_comm,Int.cast_id]

theorem childP (s : St ℤ) (e f : Bool) :
    liftPen (pArr (s.child 2 e.toNat f.toNat)) =
      two (PP e) (PP f) (liftPen (pArr s)) + two (PP e) (JJ f) (liftPen (rArr s)) +
        two (JJ e) (JJ f) (liftPen (pArr s)) := by
  funext k
  simp only [liftPen,rArr,pArr,St.child,St.t,two,Finset.sum_product_right,Pi.add_apply,
    PP,JJ, Int.cast_sum,Int.cast_mul,Int.cast_add,Finset.mul_sum,mul_add,Finset.sum_add_distrib,
    mul_assoc,mul_left_comm,Int.cast_id,add_assoc]

-- Single remaining intertwining identity. Only the R-array enters.
def Residual (e f : Bool) (r : Series) :=
  advance e f (mulTau r) =
    two (PP e) (JJ f) r + mulTau (two (PP e) (PP f) r)

theorem childIff (s : St ℤ) (e f : Bool) (x : F) (h : Encodes x s) :
    Encodes (op e f x) (s.child 2 e.toNat f.toNat) ↔ Residual e f (liftPen (rArr s)) := by
  rw [penRaw,transferRaw,(penRaw x s).mp h,advanceAdd,childP,childR,tauAdd]
  unfold Residual
  have rearr (a b c d v : Series) :
      b+c+a+(d+v) = (a+b+v)+(c+d) := by abel
  rw [rearr]
  exact add_right_inj _

theorem stepOfResidual (h : ∀ e f r, Residual e f (liftPen r)) : Substitution :=
  fun s x e f hx => (childIff s e f x hx).mpr (h _ _ _)

-- It suffices even to check the second array at actual addresses.
def Trajectory := ∀ u e f, Residual e f (liftPen (rArr (sums u)))

theorem originOfTrajectory (h : Trajectory) : Origin := by
  have enc (u : Address) : Encodes (walk Page.blank u) (sums u) := by
    induction u using List.reverseRecOn with
    | nil => exact beginPage
    | append_singleton u d ih =>
      rw [Escape.join,stepSums]
      exact (childIff _ _ _ _ ih).mpr (h u d.1 d.2)
  exact fun u => atOrigin (enc u)
end
end Ink
