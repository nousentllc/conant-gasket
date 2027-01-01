import JetBand
open Reach ReachBudget Six Escape Mult Fast
namespace Jet
noncomputable section
set_option maxHeartbeats 800000

def edgeCoeff (k j : ℕ) : K := tau (k-j,0) * 2^(j*(k-j))
def extra (r e : Bool) (u : Line) (k : ℕ) :=
  if r then band (P e) u k / 2
  else ∑ j ∈ Finset.range (k+1), edgeCoeff k j * action e u j

def force (r e : Bool) (u : Line) (k : ℕ) :=
  band (P e) u k + extra r e u k

abbrev Vec := I → K
def pair (v : Vec) : Line := fun i => one i * v 6 + inv i * v 7
def advance (r e : Bool) (v : Vec) : Vec := fun j => act (digit r e) v j / 2
def project (u : Line) (v : Vec) : Vec := fun i =>
  if i.val < 6 then Q u (i.val+2) else v i
def nextLine (r e : Bool) (u : Line) (v : Vec) : Line :=
  fun k => action e u k + force r e (pair v) k

theorem axisScaled (k : ℕ) : tau (k,0) = eps k * 2^tri k := by
  change sc _ = _
  rw [sc,axis,wt]; rfl

theorem eps0 : eps 0 = 0 := by rw [epsEq]; rfl
theorem eps1 : eps 1 = 1 := by rw [epsEq]; rfl
theorem root1 : root 1 = 1/2 := by rw [rootEq]; rfl
theorem root2 : root 2 = -1/8 := by
  rw [rootEq]; norm_num [rtStep,D,Finset.sum_range_succ,root1]
theorem eps2 : eps 2 = -1/2 := by
  rw [epsEq]; norm_num [epsStep,D,Finset.sum_range_succ,root1,eps1]
theorem root3 : root 3 = 1/16 := by
  rw [rootEq]; norm_num [rtStep,D,Finset.sum_range_succ,root1,root2]
theorem eps3 : eps 3 = 3/8 := by
  rw [epsEq]; norm_num [epsStep,D,Finset.sum_range_succ,root1,eps1,root2,eps2]
theorem root4 : root 4 = -5/128 := by
  rw [rootEq]; norm_num [rtStep,D,Finset.sum_range_succ,root1,root2,root3]
theorem eps4 : eps 4 = -5/16 := by
  rw [epsEq]; norm_num [epsStep,D,Finset.sum_range_succ,root1,eps1,root2,eps2,root3,eps3]
theorem root5 : root 5 = 7/256 := by
  rw [rootEq]; norm_num [rtStep,D,Finset.sum_range_succ,root1,root2,root3,root4]
theorem eps5 : eps 5 = 35/128 := by
  rw [epsEq]; norm_num [epsStep,D,Finset.sum_range_succ,root1,eps1,root2,eps2,root3,eps3,root4,eps4]
theorem eps6 : eps 6 = -63/256 := by
  rw [epsEq]; norm_num [epsStep,D,Finset.sum_range_succ,root1,eps1,root2,eps2,root3,eps3,root4,eps4,root5,eps5]

theorem halfPair (r e : Bool) (v : Vec) (k : ℕ) :
    action e (pair v) k / 2 = pair (advance r e v) k := by
  have t : action e (pair v) k = action e one k * v 6 + action e inv k * v 7 := by
    simp only [action,pair,mul_add,Finset.sum_add_distrib,Finset.sum_mul,mul_assoc]
  rw [t,deltaJ,invJ]
  cases r <;> cases e <;>
    norm_num [pair,advance,act,I,Fin.sum_univ_succ,digit,colStep0,colStep1,rowStep0,rowStep1,vec] <;> ring
end
end Jet
