import Multiplier
open Six Reach ReachBudget Mult
namespace Cal
noncomputable section
set_option maxHeartbeats 1500000
set_option linter.unusedSimpArgs false

theorem r0 : root 0 = 0 := by
  rw [rootEq]
  norm_num [D,Finset.sum_range_succ,rtStep]

theorem r1 : root 1 = 1/2 := by
  rw [rootEq]
  norm_num [D,Finset.sum_range_succ,rtStep, r0]

theorem r2 : root 2 = (-1/8) := by
  rw [rootEq]
  norm_num [D,Finset.sum_range_succ,rtStep, r0, r1]

theorem r3 : root 3 = 1/16 := by
  rw [rootEq]
  norm_num [D,Finset.sum_range_succ,rtStep, r0, r1, r2]

theorem r4 : root 4 = (-5/128) := by
  rw [rootEq]
  norm_num [D,Finset.sum_range_succ,rtStep, r0, r1, r2, r3]

theorem r5 : root 5 = 7/256 := by
  rw [rootEq]
  norm_num [D,Finset.sum_range_succ,rtStep, r0, r1, r2, r3, r4]

theorem e0 : eps 0 = 0 := by
  rw [epsEq]
  norm_num [D,Finset.sum_range_succ,epsStep]

theorem e1 : eps 1 = 1 := by
  rw [epsEq]
  norm_num [D,Finset.sum_range_succ,epsStep, r0, e0]

theorem e2 : eps 2 = (-1/2) := by
  rw [epsEq]
  norm_num [D,Finset.sum_range_succ,epsStep, r0, r1, e0, e1]

theorem e3 : eps 3 = 3/8 := by
  rw [epsEq]
  norm_num [D,Finset.sum_range_succ,epsStep, r0, r1, r2, e0, e1, e2]

theorem e4 : eps 4 = (-5/16) := by
  rw [epsEq]
  norm_num [D,Finset.sum_range_succ,epsStep, r0, r1, r2, r3, e0, e1, e2, e3]

theorem e5 : eps 5 = 35/128 := by
  rw [epsEq]
  norm_num [D,Finset.sum_range_succ,epsStep, r0, r1, r2, r3, r4, e0, e1, e2, e3, e4]

theorem h00 : H 0 0 = 1 := by
  rw [H]
  norm_num [D,Finset.sum_range_succ,r0]

theorem h01 : H 0 1 = 0 := by
  rw [H]
  norm_num [D,Finset.sum_range_succ,r0, r1]

theorem h02 : H 0 2 = 0 := by
  rw [H]
  norm_num [D,Finset.sum_range_succ,r0, r1, r2]

theorem h03 : H 0 3 = 0 := by
  rw [H]
  norm_num [D,Finset.sum_range_succ,r0, r1, r2, r3]

theorem h04 : H 0 4 = 0 := by
  rw [H]
  norm_num [D,Finset.sum_range_succ,r0, r1, r2, r3, r4]

theorem h10 : H 1 0 = 0 := by
  exact hzero _ _ (by decide)

theorem h11 : H 1 1 = 1/2 := by
  rw [H]
  norm_num [D,Finset.sum_range_succ,r0, r1, h00, h01]

theorem h12 : H 1 2 = (-1/8) := by
  rw [H]
  norm_num [D,Finset.sum_range_succ,r0, r1, r2, h00, h01, h02]

theorem h13 : H 1 3 = 1/16 := by
  rw [H]
  norm_num [D,Finset.sum_range_succ,r0, r1, r2, r3, h00, h01, h02, h03]

theorem h14 : H 1 4 = (-5/128) := by
  rw [H]
  norm_num [D,Finset.sum_range_succ,r0, r1, r2, r3, r4, h00, h01, h02, h03, h04]

theorem h20 : H 2 0 = 0 := by
  exact hzero _ _ (by decide)

theorem h21 : H 2 1 = 0 := by
  exact hzero _ _ (by decide)

theorem h22 : H 2 2 = 1/4 := by
  rw [H]
  norm_num [D,Finset.sum_range_succ,r0, r1, r2, h10, h11, h12]

theorem h23 : H 2 3 = (-1/8) := by
  rw [H]
  norm_num [D,Finset.sum_range_succ,r0, r1, r2, r3, h10, h11, h12, h13]

theorem h24 : H 2 4 = 5/64 := by
  rw [H]
  norm_num [D,Finset.sum_range_succ,r0, r1, r2, r3, r4, h10, h11, h12, h13, h14]

theorem h30 : H 3 0 = 0 := by
  exact hzero _ _ (by decide)

theorem h31 : H 3 1 = 0 := by
  exact hzero _ _ (by decide)

theorem h32 : H 3 2 = 0 := by
  exact hzero _ _ (by decide)

theorem h33 : H 3 3 = 1/8 := by
  rw [H]
  norm_num [D,Finset.sum_range_succ,r0, r1, r2, r3, h20, h21, h22, h23]

theorem h34 : H 3 4 = (-3/32) := by
  rw [H]
  norm_num [D,Finset.sum_range_succ,r0, r1, r2, r3, r4, h20, h21, h22, h23, h24]

theorem h40 : H 4 0 = 0 := by
  exact hzero _ _ (by decide)

theorem h41 : H 4 1 = 0 := by
  exact hzero _ _ (by decide)

theorem h42 : H 4 2 = 0 := by
  exact hzero _ _ (by decide)

theorem h43 : H 4 3 = 0 := by
  exact hzero _ _ (by decide)

theorem h44 : H 4 4 = 1/16 := by
  rw [H]
  norm_num [D,Finset.sum_range_succ,r0, r1, r2, r3, r4, h30, h31, h32, h33, h34]

end
end Cal
