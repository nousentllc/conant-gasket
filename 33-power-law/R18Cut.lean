import R18Tau
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six ReachBudget Mult
namespace R18
noncomputable section
set_option maxHeartbeats 1800000
theorem triEq (n : ℕ) : 2*tri n + n = n*n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [tri]; nlinarith

theorem quad (a b : ℕ) (ha : 1 ≤ a) :
    3*a*a + 7 + 8*price a b ≤ 8*(tri a+tri b) + 26*a := by
  have e : 2*(a*b/2) ≤ a*b := by omega
  have s : (2*(b:ℤ) - a - 3)^2 ≥ 0 := sq_nonneg _
  unfold price
  have t : 2*a+b-2+2 = 2*a+b := by omega
  zify at e t ⊢
  have f := triEq a
  have g := triEq b
  zify at f g
  nlinarith

theorem quadRad (k : Grid) (h : 1 ≤ rad k) :
    3*rad k*rad k + 7 + 8*price k.1 k.2 ≤ 8*wt k + 26*rad k := by
  rcases k with ⟨a,b⟩
  simp only [rad,wt] at *
  rcases le_total b a with l|l
  · rw [max_eq_left l] at *
    exact quad a b h
  · rw [max_eq_right l] at *
    have m := quad b a h
    unfold price at *
    rw [Nat.mul_comm b a] at m
    omega

theorem cutoff (k : Grid) (n v : ℕ) (hn : 1 ≤ n) (hv : v ≤ n*n+n)
    (hk : 6*n+3 ≤ rad k) :
    price k.1 k.2 + (v + (rad k-3-6*n)) ≤ wt k := by
  have j := quadRad k (by omega)
  have a := Nat.mul_le_mul (show 6*n+3 ≤ rad k by omega) (show 6*n+3 ≤ rad k by omega)
  have b := Nat.mul_le_mul (show 18*n+9 ≤ 3*rad k by omega) (show 6*n+3 ≤ rad k by omega)
  have c : 34*rad k + 8*(n*n+n) ≤ 3*rad k*rad k + 7 + 8*(3+6*n) := by
    have y : (0:ℤ) ≤ ((rad k:ℤ)-(6*n+3))*(3*(rad k:ℤ)+18*n-25) :=
      mul_nonneg (by omega) (by omega)
    have z : (0:ℤ) ≤ ((n:ℤ)-1)^2 := sq_nonneg _
    zify
    nlinarith
  omega

theorem priceMono (a b c d : ℕ) (h : a ≤ c) (g : b ≤ d) :
    price a b ≤ price c d := by
  have e := Nat.mul_le_mul h g
  unfold price
  omega
