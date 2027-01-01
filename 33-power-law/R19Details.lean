import R19Lock
open Six Reach Ink Formal PowerSeries
open Mult (Series)
namespace Sprint
noncomputable section
set_option maxHeartbeats 1600000

theorem uniqueHalf {x y : Series} (a : defect x = 0) (b : defect y = 0) : x = y := by
  have eq : x-y = 0 - prod (ax eps) (prod (halfMap x) (x-y)) -
      prod (ax eps) (prod y (halfMap (x-y))) := by
    apply faithful
    have h := congrArg embed a
    have g := congrArg embed b
    simp only [defect,map_add,map_sub,product,map_zero] at h g
    simp only [halfMinus,map_sub,product,map_zero]
    linear_combination h - g
  have z : ax eps (0,0) = 0 := by simp [ax,coeff_zero_eq_constantCoeff,eps0]
  have t (n : ℕ) : Below (x-y) n := by
    induction n with
    | zero => intro p hp; omega
    | succ n ih =>
      intro p hp
      rw [eq,Pi.sub_apply,Pi.sub_apply,raiseProd (lowProd ih (halfMap x)) z p hp,
        raiseProd (lowProd (lowHalf ih) y) z p hp,Pi.zero_apply,sub_zero,sub_zero]
  apply sub_eq_zero.mp
  funext p
  exact t (p.1+p.2+1) p (by omega)

open Escape Page MeasureTheory FloorBound Ladder Fast FixedTrial R18 ReachBudget Filter
open scoped Topology

theorem axis (u : Address) (j : ℕ) : ‖X u (0,j)‖ ≤ dy (tri j) := by
  have r : records (X u) (pArr (sums u)) (rArr (sums u)) := allRecords Formal.substitution u
  rw [r,Finset.sum_eq_zero,add_zero]
  · apply divScaled
    simp [wt,tri]
  intro i _
  unfold convEntry
  split
  · rw [show (0,j)-i = ((0,j-i.2) : Grid) by ext <;> simp,Mult.divX,zero_mul,zero_mul]
  · exact zero_mul _

theorem quadratic (u : Address) (i : Grid) (h : 4 ≤ rad i) (t : ℕ)
    (e : ‖X u i‖ = dy t) : 3*rad i*rad i+7 ≤ 8*t+26*rad i := by
  have b := quadRad i (by omega)
  by_contra! z
  have p := penBound u i (t+1) (by omega)
  rw [e] at p
  exact (strictDy t).not_ge p

def unitAt (i : Grid) : F :=
  ⟨⟨fun k => if k=i then 1 else 0, continuous_of_discreteTopology⟩,by
    apply Filter.EventuallyEq.tendsto
    rw [cocompact_eq_cofinite]
    filter_upwards [show ∀ᶠ k : Grid in cofinite, k ≠ i from
      eventually_cofinite.mpr (by simp)] with k hk
    simp [hk]⟩

theorem entryDrift (e f : Bool) (i k : Grid) (t : ℕ)
    (h : ‖op e f (unitAt i) k‖ = dy t) : rad k-3 ≤ (rad i-3)-1+t := by
  have a : Tail (unitAt i) 0 (rad i-3) := by
    intro j
    change ‖if j=i then (1:K) else 0‖ ≤ _
    split
    · subst j; simp [dy]
    · rw [norm_zero]; exact (dypos _).le
  have b := transfer e f a k
  rw [h] at b
  by_contra! z
  exact (strictDy t).not_ge (b.trans (down (by omega)))
#print axioms Sprint.entryDrift
#print axioms Sprint.uniqueHalf
