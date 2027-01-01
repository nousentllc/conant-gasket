import SeriesBands
open Six Reach Ink PowerSeries
open Mult (Series)
namespace Formal
noncomputable section

theorem uX : U = embed (ax q) := by
  rw [embedX,q,map_sub,map_pow,map_add,map_one,map_X]; rfl

theorem xA : x = embed (ax (1+X)) := by rw [embedX,map_add,map_one,map_X]; rfl

theorem vY : V = embed (ay q) := by rw [embedY,q,map_sub,map_pow,map_one]; rfl

theorem yA : y = embed (ay (1+X)) := by rw [embedY]; rfl

theorem clearX (r : Series) (h : ∀ k, r (0,k) = 0) (e : Bool) :
    prod (ax q) (Xmap (lin (JJ e)) r) =
      prod (ax (1+X)) (Xmap (lin (PP e)) r) := by
  have hh : prod (ay q) (Ymap (lin (JJ e)) (flip r)) =
      prod (ay (1+X)) (Ymap (lin (PP e)) (flip r)) := by
    apply rows
    intro i
    rw [ayProduct,ayProduct,runY,runY]
    apply clearJ
    rw [← coeff_zero_eq_constantCoeff,get]
    exact h i
  have eq := congrArg flip hh
  rw [transposeProd,transposeProd] at eq
  exact eq

theorem mulLeft (r : Series) : mulTau r = prod Mult.coeff r :=
  faithful ((multiply r).trans (product _ _).symm)

theorem xLaw (e f : Bool) (r : Series) :
    U * embed (two (JJ e) (PP f) (mulTau r)) =
      x * embed (two (PP e) (PP f) (mulTau r)) := by
  rw [uX,xA,revRect,revRect,← product,← product]
  apply congrArg embed
  apply clearX
  intro k
  have h : row (mulTau r) 0 = 0 := by
    rw [mulLeft,rowProduct]
    have z : row Mult.coeff 0 = 0 := by
      apply PowerSeries.ext
      intro i
      rw [get,Mult.noX,map_zero]
    simp [z]
  rw [← get (Ymap (lin (PP f)) (mulTau r)) 0 k,runY,h,linPull,map_zero,mul_zero,map_zero]

theorem boundaryY (e : Bool) (r : Series) (i : ℕ) :
    Xmap (lin (JJ e)) (mulTau r) (i,0) = Xmap (lin (PP e)) r (i,0) := by
  have h : row (flip (mulTau r)) 0 = eps * row (flip r) 0 := by
    rw [mulLeft,transposeProd,rowProduct]
    have eq : row (flip Mult.coeff) 0 = eps := by
      apply PowerSeries.ext
      intro n
      rw [get]; exact (Mult.axis n).trans (coeff_mk n _).symm
    simp [eq]
  change coeff i (lin (JJ e) (row (flip (mulTau r)) 0)) =
    coeff i (lin (PP e) (row (flip r) 0))
  rw [h,onAxis]

theorem yLaw (e f : Bool) (r : Series) :
    V * (embed (two (JJ e) (JJ f) (mulTau r)) - embed (two (PP e) (JJ f) r)) =
      y * (embed (two (JJ e) (PP f) (mulTau r)) - embed (two (PP e) (PP f) r)) := by
  rw [vY,yA,← map_sub,← map_sub,← product,← product,rect,rect,rect,rect]
  apply congrArg embed
  apply rows
  intro i
  have eq (a b : Series) : row (a-b) i = row a i - row b i := by
    apply PowerSeries.ext
    intro n
    rw [map_sub,get,get,get]; rfl
  rw [ayProduct,ayProduct,eq,eq,runY,runY,runY,runY,← linSub,← linSub]
  apply clearJ
  rw [← coeff_zero_eq_constantCoeff,map_sub,get,get,boundaryY,sub_self]
end
end Formal
