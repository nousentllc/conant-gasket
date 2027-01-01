import Digits
open Six Reach ReachBudget Mult
namespace Cal
noncomputable section
set_option maxHeartbeats 3000000
set_option maxRecDepth 2500
set_option linter.unusedSimpArgs false
theorem c00 : coeff (0,0) = 0 := by
  exact noX _

theorem c10 : coeff (1,0) = 1 := by
  rw [axis,e1]

theorem c20 : coeff (2,0) = (-1/2) := by
  rw [axis,e2]

theorem c30 : coeff (3,0) = 3/8 := by
  rw [axis,e3]

theorem c40 : coeff (4,0) = (-5/16) := by
  rw [axis,e4]

theorem c50 : coeff (5,0) = 35/128 := by
  rw [axis,e5]

theorem b00 : Mult.sub coeff 0 0 = 0 := by
  norm_num [D,Finset.sum_range_succ,Mult.sub, c00, h00]

theorem b10 : Mult.sub coeff 1 0 = 1/2 := by
  norm_num [D,Finset.sum_range_succ,Mult.sub, c00, c10, h00, h01, h11]

theorem b20 : Mult.sub coeff 2 0 = (-1/4) := by
  norm_num [D,Finset.sum_range_succ,Mult.sub, c00, c10, c20, h00, h02, h12, h22]

theorem b30 : Mult.sub coeff 3 0 = 11/64 := by
  norm_num [D,Finset.sum_range_succ,Mult.sub, c00, c10, c20, c30, h00, h03, h13, h23, h33]

theorem c01 : coeff (0,1) = 0 := by
  exact noX _

theorem c11 : coeff (1,1) = 0 := by
  exact linearX 0

theorem c21 : coeff (2,1) = (-1) := by
  rw [fixed]
  norm_num [D,Finset.sum_range_succ,step, corr, e0, e1, e2, e3, e4, e5, c00, c10, c20]

theorem c31 : coeff (3,1) = 1 := by
  rw [fixed]
  norm_num [D,Finset.sum_range_succ,step, corr, e0, e1, e2, e3, e4, e5, c00, c10, c20, c30]

theorem c41 : coeff (4,1) = (-1) := by
  rw [fixed]
  norm_num [D,Finset.sum_range_succ,step, corr, e0, e1, e2, e3, e4, e5, c00, c10, c20, c30, c40]

theorem c51 : coeff (5,1) = 1 := by
  rw [fixed]
  norm_num [D,Finset.sum_range_succ,step, corr, e0, e1, e2, e3, e4, e5, c00, c10, c20, c30, c40, c50]

theorem b01 : Mult.sub coeff 0 1 = 0 := by
  norm_num [D,Finset.sum_range_succ,Mult.sub, c00, c01, h00, h01, h11]

theorem b11 : Mult.sub coeff 1 1 = 0 := by
  norm_num [D,Finset.sum_range_succ,Mult.sub, c00, c01, c10, c11, h01, h11]

theorem b21 : Mult.sub coeff 2 1 = (-1/8) := by
  norm_num [D,Finset.sum_range_succ,Mult.sub, c00, c01, c10, c11, c20, c21, h01, h02, h11, h12, h22]

theorem b31 : Mult.sub coeff 3 1 = 1/8 := by
  norm_num [D,Finset.sum_range_succ,Mult.sub, c00, c01, c10, c11, c20, c21, c30, c31, h01, h03, h11, h13, h23, h33]

theorem c02 : coeff (0,2) = 0 := by
  exact noX _

theorem c12 : coeff (1,2) = 0 := by
  exact linearX 1

theorem c22 : coeff (2,2) = 1/2 := by
  rw [fixed]
  norm_num [D,Finset.sum_range_succ,step, corr, e0, e1, e2, e3, e4, e5, c00, c01, c10, c11, c20, c21, b00]

theorem c32 : coeff (3,2) = 1 := by
  rw [fixed]
  norm_num [D,Finset.sum_range_succ,step, corr, e0, e1, e2, e3, e4, e5, c00, c01, c10, c11, c20, c21, c30, c31, b00, b10]

theorem c42 : coeff (4,2) = (-7/4) := by
  rw [fixed]
  norm_num [D,Finset.sum_range_succ,step, corr, e0, e1, e2, e3, e4, e5, c00, c01, c10, c11, c20, c21, c30, c31, c40, c41, b00, b10, b20]

theorem c52 : coeff (5,2) = 147/64 := by
  rw [fixed]
  norm_num [D,Finset.sum_range_succ,step, corr, e0, e1, e2, e3, e4, e5, c00, c01, c10, c11, c20, c21, c30, c31, c40, c41, c50, c51, b00, b10, b20, b30]

theorem b02 : Mult.sub coeff 0 2 = 0 := by
  norm_num [D,Finset.sum_range_succ,Mult.sub, c00, c01, c02, h00, h02, h12, h22]

theorem b12 : Mult.sub coeff 1 2 = 0 := by
  norm_num [D,Finset.sum_range_succ,Mult.sub, c00, c01, c02, c10, c11, c12, h01, h02, h11, h12, h22]

theorem b22 : Mult.sub coeff 2 2 = 1/16 := by
  norm_num [D,Finset.sum_range_succ,Mult.sub, c00, c01, c02, c10, c11, c12, c20, c21, c22, h02, h12, h22]

theorem b32 : Mult.sub coeff 3 2 = (-1/64) := by
  norm_num [D,Finset.sum_range_succ,Mult.sub, c00, c01, c02, c10, c11, c12, c20, c21, c22, c30, c31, c32, h02, h03, h12, h13, h22, h23, h33]

theorem c03 : coeff (0,3) = 0 := by
  exact noX _

theorem c13 : coeff (1,3) = 0 := by
  exact linearX 2

theorem c23 : coeff (2,3) = (-3/8) := by
  rw [fixed]
  norm_num [D,Finset.sum_range_succ,step, corr, e0, e1, e2, e3, e4, e5, c00, c01, c02, c10, c11, c12, c20, c21, c22, b00, b01]

theorem c33 : coeff (3,3) = (-9/8) := by
  rw [fixed]
  norm_num [D,Finset.sum_range_succ,step, corr, e0, e1, e2, e3, e4, e5, c00, c01, c02, c10, c11, c12, c20, c21, c22, c30, c31, c32, b00, b01, b10, b11]

theorem c43 : coeff (4,3) = (-1/2) := by
  rw [fixed]
  norm_num [D,Finset.sum_range_succ,step, corr, e0, e1, e2, e3, e4, e5, c00, c01, c02, c10, c11, c12, c20, c21, c22, c30, c31, c32, c40, c41, c42, b00, b01, b10, b11, b20, b21]

theorem c53 : coeff (5,3) = 149/64 := by
  rw [fixed]
  norm_num [D,Finset.sum_range_succ,step, corr, e0, e1, e2, e3, e4, e5, c00, c01, c02, c10, c11, c12, c20, c21, c22, c30, c31, c32, c40, c41, c42, c50, c51, c52, b00, b01, b10, b11, b20, b21, b30, b31]

theorem b03 : Mult.sub coeff 0 3 = 0 := by
  norm_num [D,Finset.sum_range_succ,Mult.sub, c00, c01, c02, c03, h00, h03, h13, h23, h33]

theorem b13 : Mult.sub coeff 1 3 = 0 := by
  norm_num [D,Finset.sum_range_succ,Mult.sub, c00, c01, c02, c03, c10, c11, c12, c13, h01, h03, h11, h13, h23, h33]

theorem b23 : Mult.sub coeff 2 3 = (-11/256) := by
  norm_num [D,Finset.sum_range_succ,Mult.sub, c00, c01, c02, c03, c10, c11, c12, c13, c20, c21, c22, c23, h02, h03, h12, h13, h22, h23, h33]

theorem b33 : Mult.sub coeff 3 3 = (-1/256) := by
  norm_num [D,Finset.sum_range_succ,Mult.sub, c00, c01, c02, c03, c10, c11, c12, c13, c20, c21, c22, c23, c30, c31, c32, c33, h03, h13, h23, h33]

theorem c04 : coeff (0,4) = 0 := by
  exact noX _

theorem c14 : coeff (1,4) = 0 := by
  exact linearX 3

theorem c24 : coeff (2,4) = 5/16 := by
  rw [fixed]
  norm_num [D,Finset.sum_range_succ,step, corr, e0, e1, e2, e3, e4, e5, c00, c01, c02, c03, c10, c11, c12, c13, c20, c21, c22, c23, b00, b01, b02]

theorem c34 : coeff (3,4) = 19/16 := by
  rw [fixed]
  norm_num [D,Finset.sum_range_succ,step, corr, e0, e1, e2, e3, e4, e5, c00, c01, c02, c03, c10, c11, c12, c13, c20, c21, c22, c23, c30, c31, c32, c33, b00, b01, b02, b10, b11, b12]

theorem c44 : coeff (4,4) = 13/8 := by
  rw [fixed]
  norm_num [D,Finset.sum_range_succ,step, corr, e0, e1, e2, e3, e4, e5, c00, c01, c02, c03, c10, c11, c12, c13, c20, c21, c22, c23, c30, c31, c32, c33, c40, c41, c42, c43, b00, b01, b02, b10, b11, b12, b20, b21, b22]

theorem c54 : coeff (5,4) = (-27/32) := by
  rw [fixed]
  norm_num [D,Finset.sum_range_succ,step, corr, e0, e1, e2, e3, e4, e5, c00, c01, c02, c03, c10, c11, c12, c13, c20, c21, c22, c23, c30, c31, c32, c33, c40, c41, c42, c43, c50, c51, c52, c53, b00, b01, b02, b10, b11, b12, b20, b21, b22, b30, b31, b32]

theorem c05 : coeff (0,5) = 0 := by
  exact noX _

theorem c15 : coeff (1,5) = 0 := by
  exact linearX 4

theorem c25 : coeff (2,5) = (-35/128) := by
  rw [fixed]
  norm_num [D,Finset.sum_range_succ,step, corr, e0, e1, e2, e3, e4, e5, c00, c01, c02, c03, c04, c10, c11, c12, c13, c14, c20, c21, c22, c23, c24, b00, b01, b02, b03]

theorem c35 : coeff (3,5) = (-157/128) := by
  rw [fixed]
  norm_num [D,Finset.sum_range_succ,step, corr, e0, e1, e2, e3, e4, e5, c00, c01, c02, c03, c04, c10, c11, c12, c13, c14, c20, c21, c22, c23, c24, c30, c31, c32, c33, c34, b00, b01, b02, b03, b10, b11, b12, b13]

theorem c45 : coeff (4,5) = (-633/256) := by
  rw [fixed]
  norm_num [D,Finset.sum_range_succ,step, corr, e0, e1, e2, e3, e4, e5, c00, c01, c02, c03, c04, c10, c11, c12, c13, c14, c20, c21, c22, c23, c24, c30, c31, c32, c33, c34, c40, c41, c42, c43, c44, b00, b01, b02, b03, b10, b11, b12, b13, b20, b21, b22, b23]

theorem c55 : coeff (5,5) = (-39/32) := by
  rw [fixed]
  norm_num [D,Finset.sum_range_succ,step, corr, e0, e1, e2, e3, e4, e5, c00, c01, c02, c03, c04, c10, c11, c12, c13, c14, c20, c21, c22, c23, c24, c30, c31, c32, c33, c34, c40, c41, c42, c43, c44, c50, c51, c52, c53, c54, b00, b01, b02, b03, b10, b11, b12, b13, b20, b21, b22, b23, b30, b31, b32, b33]

end
end Cal
