import Difference
open Six Reach Mult
namespace Escape
noncomputable section
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 2000000

theorem entry (x : F) (i j : ℕ) : mix x (i,j) =
    (tensor (delta J) (delta J)).run x (i,j) + (tensor (delta P) (delta P)).run x (i,j) +
    (convolution tau unit).run ((tensor (delta J) (delta P)).op x) (i,j) := by
  rw [formula]; rfl

theorem oneX : tau (1,0) = 1 := by
  change coeff (1,0)*2^wt (1,0) = (1:K)
  rw [axis,epsEq]
  norm_num [wt, ReachBudget.tri, epsStep]
theorem oneXY : tau (1,1) = 0 := by
  change coeff (1,1)*2^wt (1,1) = (0:K)
  rw [linearX 0,zero_mul]

theorem runOp (A : Kernel Grid) (x : F) (k : Grid) : A.op x k = A.run x k := rfl
theorem low00 (x : F) : mix x (0,0) = x (0,0) := by
  rw [entry]
  norm_num [Kernel.run,tensor,delta,J,P,convolution,convEntry,cross,Finset.sum_product,
    Finset.sum_range_succ,runOp,oneX,divX,oneXY, j,pull,poly,ReachBudget.tri,Nat.choose,
    Prod.mk_le_mk, Prod.mk_sub_mk]
theorem low01 (x : F) : mix x (0,1) = x (0,1) := by
  rw [entry]
  norm_num [Kernel.run,tensor,delta,J,P,convolution,convEntry,cross,Finset.sum_product,
    Finset.sum_range_succ,runOp,oneX,divX,oneXY, j,pull,poly,ReachBudget.tri,Nat.choose,
    Prod.mk_le_mk, Prod.mk_sub_mk]
theorem low10 (x : F) : mix x (1,0) = x (1,0) := by
  rw [entry]
  norm_num [Kernel.run,tensor,delta,J,P,convolution,convEntry,cross,Finset.sum_product,
    Finset.sum_range_succ,runOp,oneX,divX,oneXY, j,pull,poly,ReachBudget.tri,Nat.choose,
    Prod.mk_le_mk, Prod.mk_sub_mk]
theorem low11 (x : F) : mix x (1,1) = x (1,1) + 2*x (0,0) := by
  rw [entry]
  norm_num [Kernel.run,tensor,delta,J,P,convolution,convEntry,cross,Finset.sum_product,
    Finset.sum_range_succ,runOp,oneX,divX,oneXY, j,pull,poly,ReachBudget.tri,Nat.choose,
    Prod.mk_le_mk, Prod.mk_sub_mk]
  ring
end
end Escape
