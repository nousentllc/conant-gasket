import Coeffs
import Mathlib.Tactic.FinCases
open Six Reach ReachBudget Mult
namespace Cal
noncomputable section
def table : ℕ → ℕ → ℤ
  | 1, 0 => 1
  | 2, 0 => -1
  | 2, 1 => -2
  | 2, 2 => 2
  | 2, 3 => -6
  | 2, 4 => 40
  | 2, 5 => -560
  | 3, 0 => 3
  | 3, 1 => 8
  | 3, 2 => 16
  | 3, 3 => -72
  | 3, 4 => 608
  | 3, 5 => -10048
  | 4, 0 => -20
  | 4, 1 => -64
  | 4, 2 => -224
  | 4, 3 => -256
  | 4, 4 => 6656
  | 4, 5 => -162048
  | 5, 0 => 280
  | 5, 1 => 1024
  | 5, 2 => 4704
  | 5, 3 => 19072
  | 5, 4 => -55296
  | 5, 5 => -1277952
  | _, _ => 0

theorem tauEntry (i j : ℕ) (hi : i < 6) (hj : j < 6) :
    tau (i,j) = (table i j : K) := by
  change coeff (i,j) * 2 ^ (tri i + tri j) = _
  have a (x : ℕ) (h : x < 6) : x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 ∨ x=5 := by omega
  rcases a i hi with rfl|rfl|rfl|rfl|rfl|rfl <;>
    rcases a j hj with rfl|rfl|rfl|rfl|rfl|rfl <;>
    norm_num [table,tri,c00, c01, c02, c03, c04, c05, c10, c11, c12, c13, c14, c15, c20, c21, c22, c23, c24, c25, c30, c31, c32, c33, c34, c35, c40, c41, c42, c43, c44, c45, c50, c51, c52, c53, c54, c55]
end
end Cal
