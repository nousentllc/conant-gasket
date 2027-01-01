import Rect
open Six Reach Ink PowerSeries
open Mult (Series)
namespace Formal
noncomputable section

theorem coeffRoot (i k : ℕ) : coeff k (rt^i) = Mult.H i k := by
  induction i generalizing k with
  | zero => rw [pow_zero,coeff_one,Mult.H]
  | succ i ih =>
    rw [pow_succ',mulDD,Mult.H]
    apply Mult.dc
    intro a b _
    rw [ih,rt,coeff_mk]

theorem yRoot (s : Series) (i j : ℕ) : Ymap sr s (i,j) =
    ∑ l ∈ Finset.range (j+1), s (i,l) * Mult.H l j := by
  simp only [Ymap,sr,expand,get,coeffRoot]

def subRoot (s : Series) : Series := fun k => Mult.sub s k.1 k.2

theorem toRoot (s : Series) : subRoot s = Xmap sr (Ymap sr s) := by
  funext k
  rw [subRoot,Xmap,flip,yRoot]
  simp only [flip,yRoot,Mult.sub,Finset.sum_mul,mul_assoc]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  rw [mul_comm (Mult.H i k.1)]

theorem undoY (s : Series) : Ymap sq (Ymap sr s) = s := by
  apply rows
  intro i
  rw [runY,runY,undo]

theorem returnRoot (s : Series) : swing (subRoot s) = s := by
  rw [swing,toRoot,Xmap,Xmap,invol,undoY,invol,undoY]

theorem corrected (p s k m : ℕ) :
    Mult.corr Mult.coeff p s k m =
    (Mult.coeff-ax eps) (p,s) * subRoot Mult.coeff (k,m) := by
  cases s with
  | zero => simp [Mult.corr,ax,eps,Mult.axis]
  | succ s =>
    match p with
    | 0 => simp [Mult.corr,ax,Mult.noX]
    | 1 => simp [Mult.corr,ax,Mult.linearX]
    | p+2 => simp [Mult.corr,ax,subRoot]

def factor : Series :=
  prod (ax eps) Mult.coeff + prod (Mult.coeff - ax eps) (subRoot Mult.coeff)

theorem entry (i j : ℕ) : factor (i,j) =
    (Mult.D i fun l p => Mult.eps l * Mult.coeff (p,j)) +
    (Mult.D i fun p k => Mult.D j fun s m => Mult.corr Mult.coeff p s k m) := by
  rw [factor,Pi.add_apply,axProduct]
  simp only [eps,coeff_mk,prod,box,Finset.sum_product,Mult.D,corrected,Prod.mk_sub_mk]

theorem nextEntry (i j : ℕ) : prod (ay eps) factor (i,j+1) =
    Mult.D j (fun l z =>
      (Mult.D i fun a p => Mult.eps (l+1) * Mult.eps a * Mult.coeff (p,z)) +
      (Mult.D i fun p k => Mult.D z fun s m => Mult.eps (l+1) * Mult.corr Mult.coeff p s k m)) := by
  rw [← get (prod (ay eps) factor) i (j+1),ayProduct,mulDD,Mult.D,Finset.sum_range_succ']
  simp only [coeff_zero_eq_constantCoeff,eps0,zero_mul,add_zero]
  apply Finset.sum_congr rfl
  intro k _
  rw [get,entry]
  simp only [Nat.succ_sub_succ_eq_sub,eps,coeff_mk,Mult.D,mul_add,Finset.mul_sum,mul_assoc]

theorem fixedSeries : Mult.coeff = ax eps - prod (ay eps) factor := by
  funext k
  rcases k with ⟨i,_|j⟩
  · have h : prod (ay eps) factor (i,0) = 0 := by
      rw [← get (prod (ay eps) factor) i 0,ayProduct,coeff_zero_eq_constantCoeff,map_mul,eps0,zero_mul]
    rw [Pi.sub_apply,h,sub_zero,Mult.axis]
    simp [ax,eps]
  · rw [Pi.sub_apply,nextEntry,Mult.fixed]
    cases i
    · simp [Mult.step,ax,Mult.D,Mult.noX,Mult.corr]
    · simp [Mult.step,ax]

theorem shiftStar : embed (swing Mult.coeff) =
    embed (ax (sq eps)) - embed (ax (sq eps))*embed (ay (sq eps))*embed (swing Mult.coeff)
      - embed (ay (sq eps))*(embed (swing Mult.coeff)-embed (ax (sq eps)))*tau := by
  have h := congrArg (fun z => embed (swing z)) fixedSeries
  change embed (swing Mult.coeff) = embed (swing (ax eps - prod (ay eps) factor)) at h
  have a : swing (ax eps) = ax (sq eps) := sx _
  have b : swing (ay eps) = ay (sq eps) := sy _
  rw [factor,swingSub,swingProd,swingAdd,swingProd,swingProd,swingSub,returnRoot,a,b,
    map_sub,product,map_add,product,product,map_sub] at h
  unfold tau
  linear_combination h
end
end Formal
