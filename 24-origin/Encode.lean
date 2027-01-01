import Criterion
import ConantGasket.Transfer
open Conant Reach Escape Six Page Mult MeasureTheory Filter
open scoped Topology
namespace Ink
noncomputable section

-- Concrete Conant running sums, on the actual cell of an address.
def sums (u : Address) : St ℤ := st (sheet ℤ u) (loc u).1 (loc u).2
def pArr (s : St ℤ) : Pens := fun i => s.p i.1 i.2
def rArr (s : St ℤ) : Pens := fun i => s.r i.1 i.2
def Encodes (x : F) (s : St ℤ) := records x (pArr s) (rArr s)
def Substitution := ∀ (s : St ℤ) (x : F) (e f : Bool), Encodes x s →
  Encodes (op e f x) (s.child 2 e.toNat f.toNat)

theorem zeroth (u : Address) : pArr (sums u) (0,0) = countP u := rfl

theorem stepSums (u : Address) (d : Digit) :
    sums (u++[d]) = (sums u).child 2 d.1.toNat d.2.toNat := by
  have h (c : Bool) : c.toNat < 2 := by cases c <;> decide
  unfold sums
  rw [snoc,sheetAppend,List.length_singleton,levels_succ,levels_zero]
  exact st_step (h d.1) (h d.2) _ _ _

def seed : Pens := fun k => if k=(0,0) then 1 else 0
theorem startSums : pArr (sums []) = seed ∧ rArr (sums []) = seed := by
  have base : sums [] = st (Conant.blank ℤ) 0 0 := rfl
  rw [base]
  constructor <;> funext i <;> rcases i with ⟨a,b⟩ <;> cases a <;> cases b <;>
    simp [pArr,rArr,st,seed,S_iter_succ,S,Pic.P,Pic.R,Conant.blank]

theorem seedScale (i : Grid) : scaled seed i = Page.init i := by
  by_cases hi : i=(0,0)
  · subst i
    simp [scaled,seed,Page.init,wt,ReachBudget.tri]
  · simp [scaled,seed,Page.init,hi]

theorem beginPage : Encodes Page.blank (sums []) := by
  rw [Encodes,startSums.1,startSums.2]
  intro k
  change Page.init k + tau k = _
  rw [seedScale,Finset.sum_eq_single (0,0)]
  · have z : (0,0) ≤ k := ⟨Nat.zero_le _,Nat.zero_le _⟩
    have e : k - (0,0) = k := Prod.ext (Nat.sub_zero _) (Nat.sub_zero _)
    simp [seedScale,Page.init,convEntry,z,e,cross]
  · intro i _ ne
    rw [seedScale,Page.init,ite_eq_right ne,mul_zero]
  · simp

theorem allRecords (step : Substitution) (u : Address) :
    Encodes (walk Page.blank u) (sums u) := by
  induction u using List.reverseRecOn with
  | nil => exact beginPage
  | append_singleton u d ih =>
    rw [Escape.join,stepSums]
    exact step _ _ _ _ ih

theorem penWitness (step : Substitution) : PenWitness := by
  intro u
  refine ⟨pArr (sums u),rArr (sums u),allRecords step u,?_⟩
  rw [zeroth]
  have := positive u
  omega

theorem originOfStep (step : Substitution) : Origin :=
  fun u => atOrigin (allRecords step u)

theorem decayOfStep (step : Substitution) (R r : ℕ) (ρ : ℝ) (hp : 0 < ρ)
    (fast : HeavyHits R r ρ law) : Tendsto (law ∘ B) atTop (𝓝 0) :=
  bubbleDecay (originOfStep step) R r ρ hp fast
end
end Ink
