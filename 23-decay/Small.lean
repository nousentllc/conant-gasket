import Source
namespace Line
open Six Reach ReachBudget Mult
set_option maxHeartbeats 3000000
set_option linter.unusedSimpArgs false
theorem root0 : root 0 = (0/1:K) := by
  rw [rootEq]
  norm_num [rtStep, D, Finset.sum_range_succ]
theorem root1 : root 1 = (1/2:K) := by
  rw [rootEq]
  norm_num [rtStep, D, Finset.sum_range_succ, root0]
theorem root2 : root 2 = (-1/8:K) := by
  rw [rootEq]
  norm_num [rtStep, D, Finset.sum_range_succ, root0, root1]
theorem root3 : root 3 = (1/16:K) := by
  rw [rootEq]
  norm_num [rtStep, D, Finset.sum_range_succ, root0, root1, root2]
theorem root4 : root 4 = (-5/128:K) := by
  rw [rootEq]
  norm_num [rtStep, D, Finset.sum_range_succ, root0, root1, root2, root3]
theorem root5 : root 5 = (7/256:K) := by
  rw [rootEq]
  norm_num [rtStep, D, Finset.sum_range_succ, root0, root1, root2, root3, root4]
theorem root6 : root 6 = (-21/1024:K) := by
  rw [rootEq]
  norm_num [rtStep, D, Finset.sum_range_succ, root0, root1, root2, root3, root4, root5]
theorem eps0 : eps 0 = (0/1:K) := by
  rw [epsEq]
  norm_num [epsStep, D, Finset.sum_range_succ, root0, root1, root2, root3, root4, root5, root6]
theorem eps1 : eps 1 = (1/1:K) := by
  rw [epsEq]
  norm_num [epsStep, D, Finset.sum_range_succ, root0, root1, root2, root3, root4, root5, root6, eps0]
theorem eps2 : eps 2 = (-1/2:K) := by
  rw [epsEq]
  norm_num [epsStep, D, Finset.sum_range_succ, root0, root1, root2, root3, root4, root5, root6, eps0, eps1]
theorem eps3 : eps 3 = (3/8:K) := by
  rw [epsEq]
  norm_num [epsStep, D, Finset.sum_range_succ, root0, root1, root2, root3, root4, root5, root6, eps0, eps1, eps2]
theorem eps4 : eps 4 = (-5/16:K) := by
  rw [epsEq]
  norm_num [epsStep, D, Finset.sum_range_succ, root0, root1, root2, root3, root4, root5, root6, eps0, eps1, eps2, eps3]
theorem eps5 : eps 5 = (35/128:K) := by
  rw [epsEq]
  norm_num [epsStep, D, Finset.sum_range_succ, root0, root1, root2, root3, root4, root5, root6, eps0, eps1, eps2, eps3, eps4]
theorem eps6 : eps 6 = (-63/256:K) := by
  rw [epsEq]
  norm_num [epsStep, D, Finset.sum_range_succ, root0, root1, root2, root3, root4, root5, root6, eps0, eps1, eps2, eps3, eps4, eps5]
end Line
