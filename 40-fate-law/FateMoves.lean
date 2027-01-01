import FateRules
import FateTables
/-! # How the vectors of sums move

Written by `tables.py`.  Each function is the exact rule modulo `2` or `4`; the proofs compare it with the rule for all sums. -/
set_option linter.all false
set_option linter.deprecated false
namespace Fate
open Conant
variable {R : Type} [CommSemiring R]

/-- Twelve combinations of the sums modulo `4` that determine themselves at the four parts. -/
def g4 (v : St (ZMod 4)) : List (ZMod 4) := [v.p 0 0, v.p 0 1, v.p 1 0, v.p 1 1, v.r 0 0, v.r 0 1, v.r 0 2, v.r 1 1 + v.r 1 2, 2 * v.p 0 2, 2 * v.p 1 2, 2 * v.p 2 0 + 2 * v.r 1 0, 2 * v.p 2 1 + 2 * v.r 1 1]
def s4 : ℕ → ℕ → List R → List R
  | 0, 0, [a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11] => [a0 + a3 + a5, 2 * a1 + a3 + a5 + 2 * a6 + a9, 2 * a2 + a3 + a11, a3 + a9 + a11, a2 + a4, 2 * a3 + 2 * a5, a3 + a5, 3 * a3 + a11, 2 * a1 + 2 * a6 + a9, a9, a11, a11]
  | 0, 1, [a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11] => [a0 + a2 + a3 + a4 + a5, a0 + 2 * a1 + 2 * a3 + 2 * a5 + 2 * a6 + a9, 3 * a2 + a3 + a10 + a11, 2 * a2 + 2 * a3 + a9, a2 + a4, a2 + 2 * a3 + a4 + 2 * a5, 3 * a3 + 3 * a5, a2 + a3 + a10 + a11, 2 * a1 + 2 * a3 + 2 * a5 + 2 * a6 + a9, 2 * a3 + a9, a10 + a11, 0]
  | 1, 0, [a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11] => [a0 + a1 + a3 + a5, 3 * a1 + a3 + a5 + 2 * a6 + a8 + a9, a0 + 2 * a2 + 2 * a3 + a5 + a11, 2 * a1 + 2 * a3 + a5 + 2 * a6 + a11, a0 + a2 + a4, 2 * a1 + 2 * a3 + 2 * a5, a1 + a3 + a5, 2 * a3 + 3 * a5 + a11, 2 * a1 + 2 * a6 + a8 + a9, 2 * a1 + 2 * a6, 2 * a2 + 2 * a3 + 2 * a4 + a11, 2 * a3 + a11]
  | 1, 1, [a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11] => [2 * a0 + a1 + a2 + a3 + a4 + a5, a0 + 2 * a3 + 2 * a5 + 2 * a6 + a8 + a9, a0 + 2 * a3 + a4 + a5 + a10 + a11, a0 + 2 * a1 + 2 * a2 + 2 * a5 + 2 * a6, a0 + a2 + a4, a0 + 2 * a1 + a2 + 2 * a3 + a4 + 2 * a5, 3 * a1 + 3 * a3 + 3 * a5, 2 * a2 + 2 * a3 + a4 + a5 + a10 + a11, 2 * a3 + 2 * a5 + 2 * a6 + a8 + a9, 2 * a1 + 2 * a5 + 2 * a6, 2 * a3 + 2 * a4 + a10 + a11, 2 * a2 + 2 * a4]
  | _, _, _ => []
theorem g4_child (v : St (ZMod 4)) : ∀ e < 2, ∀ f < 2, g4 (v.child 2 e f) = s4 e f (g4 v) := by
  have h : (4 : ZMod 4) = 0 := by decide
  intro e he f hf
  interval_cases e <;> interval_cases f
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl))))))))))))
    · rw [k00p00]; try linear_combination (0) * h
    · rw [k00p01]; try linear_combination (0) * h
    · rw [k00p10]; try linear_combination (0) * h
    · rw [k00p11]; try linear_combination ((1) * v.p 1 1 + (1) * v.r 1 2 + (1) * v.p 2 2) * h
    · rw [k00r00]; try linear_combination (0) * h
    · rw [k00r01]; try linear_combination (0) * h
    · rw [k00r02]; try linear_combination ((1) * v.r 0 2 + (1) * v.p 1 2) * h
    · rw [k00r11, k00r12]; try linear_combination ((1) * v.r 1 1 + (1) * v.p 2 1 + (2) * v.r 1 2 + (2) * v.p 2 2 + (1) * v.p 1 2) * h
    · rw [k00p02]; try linear_combination ((2) * v.p 0 2 + (1) * v.r 0 2 + (2) * v.r 0 3 + (1) * v.p 1 2 + (2) * v.p 1 3) * h
    · rw [k00p12]; try linear_combination ((1) * v.p 1 1 + (5) * v.p 1 2 + (3) * v.r 1 2 + (4) * v.r 1 3 + (3) * v.p 2 2 + (4) * v.p 2 3 + (2) * v.p 1 3) * h
    · rw [k00p20, k00r10]; try linear_combination ((1) * v.r 1 0 + (3) * v.p 2 0 + (1) * v.p 1 0 + (2) * v.r 2 1 + (1) * v.p 2 1 + (2) * v.p 3 1) * h
    · rw [k00p21, k00r11]; try linear_combination ((2) * v.r 1 1 + (7) * v.p 2 1 + (2) * v.p 1 1 + (1) * v.r 1 2 + (4) * v.r 2 2 + (2) * v.r 2 1 + (3) * v.p 2 2 + (4) * v.p 3 2 + (2) * v.p 3 1) * h
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl))))))))))))
    · rw [k01p00]; try linear_combination (0) * h
    · rw [k01p01]; try linear_combination (0) * h
    · rw [k01p10]; try linear_combination (0) * h
    · rw [k01p11]; try linear_combination ((1) * v.p 1 1 + (1) * v.r 1 1 + (1) * v.r 1 2 + (1) * v.p 2 1 + (1) * v.p 2 2) * h
    · rw [k01r00]; try linear_combination (0) * h
    · rw [k01r01]; try linear_combination (0) * h
    · rw [k01r02]; try linear_combination ((1) * v.r 0 2 + (1) * v.p 1 2) * h
    · rw [k01r11, k01r12]; try linear_combination ((2) * v.r 1 1 + (2) * v.p 2 1 + (1) * v.p 1 1 + (2) * v.r 1 2 + (2) * v.p 2 2 + (1) * v.p 1 2) * h
    · rw [k01p02]; try linear_combination ((1) * v.p 0 1 + (2) * v.p 0 2 + (2) * v.r 0 2 + (2) * v.r 0 3 + (2) * v.p 1 2 + (2) * v.p 1 3) * h
    · rw [k01p12]; try linear_combination ((3) * v.p 1 1 + (6) * v.p 1 2 + (5) * v.r 1 2 + (4) * v.r 1 3 + (1) * v.r 1 1 + (5) * v.p 2 2 + (4) * v.p 2 3 + (1) * v.p 2 1 + (2) * v.p 1 3) * h
    · rw [k01p20, k01r10]; try linear_combination ((1) * v.r 1 0 + (4) * v.p 2 0 + (1) * v.p 1 0 + (2) * v.r 2 1 + (2) * v.r 2 0 + (1) * v.p 2 1 + (2) * v.p 3 1 + (2) * v.p 3 0) * h
    · rw [k01p21, k01r11]; try linear_combination ((1) * v.r 1 0 + (3) * v.r 1 1 + (3) * v.p 2 0 + (9) * v.p 2 1 + (1) * v.p 1 0 + (2) * v.p 1 1 + (1) * v.r 1 2 + (4) * v.r 2 1 + (4) * v.r 2 2 + (3) * v.p 2 2 + (4) * v.p 3 1 + (4) * v.p 3 2) * h
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl))))))))))))
    · rw [k10p00]; try linear_combination (0) * h
    · rw [k10p01]; try linear_combination (0) * h
    · rw [k10p10]; try linear_combination (0) * h
    · rw [k10p11]; try linear_combination ((1) * v.p 1 1 + (1) * v.r 1 2 + (1) * v.p 1 2 + (1) * v.p 2 2) * h
    · rw [k10r00]; try linear_combination (0) * h
    · rw [k10r01]; try linear_combination (0) * h
    · rw [k10r02]; try linear_combination ((1) * v.r 0 2 + (1) * v.p 1 2 + (1) * v.p 0 2) * h
    · rw [k10r11, k10r12]; try linear_combination ((1) * v.r 1 1 + (1) * v.p 1 1 + (1) * v.p 2 1 + (1) * v.r 0 2 + (2) * v.r 1 2 + (2) * v.p 1 2 + (2) * v.p 2 2) * h
    · rw [k10p02]; try linear_combination ((3) * v.p 0 2 + (1) * v.r 0 2 + (2) * v.r 0 3 + (1) * v.p 1 2 + (2) * v.p 1 3 + (2) * v.p 0 3) * h
    · rw [k10p12]; try linear_combination ((2) * v.p 0 2 + (1) * v.p 1 1 + (7) * v.p 1 2 + (1) * v.r 0 2 + (2) * v.r 0 3 + (3) * v.r 1 2 + (4) * v.r 1 3 + (4) * v.p 1 3 + (3) * v.p 2 2 + (4) * v.p 2 3) * h
    · rw [k10p20, k10r10]; try linear_combination ((1) * v.r 1 0 + (2) * v.p 1 0 + (3) * v.p 2 0 + (1) * v.r 1 1 + (2) * v.r 2 1 + (2) * v.p 2 1 + (2) * v.p 3 1) * h
    · rw [k10p21, k10r11]; try linear_combination ((1) * v.r 0 1 + (3) * v.r 1 1 + (5) * v.p 1 1 + (8) * v.p 2 1 + (3) * v.r 1 2 + (4) * v.r 2 2 + (2) * v.r 2 1 + (5) * v.p 2 2 + (4) * v.p 3 2 + (2) * v.p 3 1 + (1) * v.p 1 2) * h
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl))))))))))))
    · rw [k11p00]; try linear_combination (0) * h
    · rw [k11p01]; try linear_combination ((1) * v.p 0 1) * h
    · rw [k11p10]; try linear_combination ((1) * v.p 1 0) * h
    · rw [k11p11]; try linear_combination ((2) * v.p 1 1 + (1) * v.r 1 1 + (1) * v.r 1 2 + (1) * v.p 1 2 + (1) * v.p 2 1 + (1) * v.p 2 2) * h
    · rw [k11r00]; try linear_combination (0) * h
    · rw [k11r01]; try linear_combination (0) * h
    · rw [k11r02]; try linear_combination ((1) * v.r 0 2 + (1) * v.p 1 2 + (1) * v.p 0 2) * h
    · rw [k11r11, k11r12]; try linear_combination ((1) * v.r 0 1 + (2) * v.r 1 1 + (2) * v.p 1 1 + (2) * v.p 2 1 + (1) * v.r 0 2 + (2) * v.r 1 2 + (2) * v.p 1 2 + (2) * v.p 2 2) * h
    · rw [k11p02]; try linear_combination ((2) * v.p 0 1 + (4) * v.p 0 2 + (2) * v.r 0 2 + (2) * v.r 0 3 + (2) * v.p 1 2 + (2) * v.p 1 3 + (2) * v.p 0 3) * h
    · rw [k11p12]; try linear_combination ((1) * v.p 0 1 + (2) * v.p 0 2 + (4) * v.p 1 1 + (9) * v.p 1 2 + (2) * v.r 0 2 + (2) * v.r 0 3 + (5) * v.r 1 2 + (4) * v.r 1 3 + (1) * v.r 1 1 + (4) * v.p 1 3 + (5) * v.p 2 2 + (4) * v.p 2 3 + (1) * v.p 2 1) * h
    · rw [k11p20, k11r10]; try linear_combination ((2) * v.r 1 0 + (3) * v.p 1 0 + (5) * v.p 2 0 + (1) * v.r 1 1 + (2) * v.r 2 1 + (2) * v.r 2 0 + (2) * v.p 2 1 + (2) * v.p 3 1 + (2) * v.p 3 0) * h
    · rw [k11p21, k11r11]; try linear_combination ((1) * v.r 0 1 + (1) * v.r 1 0 + (5) * v.r 1 1 + (2) * v.p 1 0 + (6) * v.p 1 1 + (3) * v.p 2 0 + (11) * v.p 2 1 + (3) * v.r 1 2 + (4) * v.r 2 1 + (4) * v.r 2 2 + (5) * v.p 2 2 + (4) * v.p 3 1 + (4) * v.p 3 2 + (1) * v.p 1 2) * h
theorem s4_cast (n : ℕ) : ∀ e < 2, ∀ f < 2, s4 e f ((dec 4 12 n).map (Nat.cast : ℕ → ZMod 4)) = (s4 e f (dec 4 12 n)).map Nat.cast := by
  intro e he f hf
  interval_cases e <;> interval_cases f <;> simp [dec, s4]
/-- Eight combinations modulo `2`. -/
def g2 (v : St (ZMod 2)) : List (ZMod 2) := [v.p 0 0, v.p 0 1, v.p 1 0, v.p 1 1, v.r 0 0, v.r 0 1, v.r 0 2, v.r 1 1 + v.r 1 2]
def s2 : ℕ → ℕ → List R → List R
  | 0, 0, [a0, a1, a2, a3, a4, a5, a6, a7] => [a0 + a3 + a5, a3 + a5, a3, a3, a2 + a4, 0, a3 + a5, a3]
  | 0, 1, [a0, a1, a2, a3, a4, a5, a6, a7] => [a0 + a2 + a3 + a4 + a5, a0, a2 + a3, 0, a2 + a4, a2 + a4, a3 + a5, a2 + a3]
  | 1, 0, [a0, a1, a2, a3, a4, a5, a6, a7] => [a0 + a1 + a3 + a5, a1 + a3 + a5, a0 + a5, a5, a0 + a2 + a4, 0, a1 + a3 + a5, a5]
  | 1, 1, [a0, a1, a2, a3, a4, a5, a6, a7] => [a1 + a2 + a3 + a4 + a5, a0, a0 + a4 + a5, a0, a0 + a2 + a4, a0 + a2 + a4, a1 + a3 + a5, a4 + a5]
  | _, _, _ => []
theorem g2_child (v : St (ZMod 2)) : ∀ e < 2, ∀ f < 2, g2 (v.child 2 e f) = s2 e f (g2 v) := by
  have h : (2 : ZMod 2) = 0 := by decide
  intro e he f hf
  interval_cases e <;> interval_cases f
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl))))))))
    · rw [k00p00]; try linear_combination (0) * h
    · rw [k00p01]; try linear_combination ((1) * v.p 0 1 + (1) * v.r 0 2 + (1) * v.p 1 2) * h
    · rw [k00p10]; try linear_combination ((1) * v.p 1 0 + (1) * v.r 1 1 + (1) * v.p 2 1) * h
    · rw [k00p11]; try linear_combination ((2) * v.p 1 1 + (2) * v.r 1 2 + (1) * v.r 1 1 + (2) * v.p 2 2 + (1) * v.p 2 1 + (1) * v.p 1 2) * h
    · rw [k00r00]; try linear_combination (0) * h
    · rw [k00r01]; try linear_combination ((1) * v.r 0 1 + (1) * v.p 1 1) * h
    · rw [k00r02]; try linear_combination ((2) * v.r 0 2 + (2) * v.p 1 2) * h
    · rw [k00r11, k00r12]; try linear_combination ((3) * v.r 1 1 + (3) * v.p 2 1 + (1) * v.p 1 1 + (4) * v.r 1 2 + (4) * v.p 2 2 + (2) * v.p 1 2) * h
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl))))))))
    · rw [k01p00]; try linear_combination (0) * h
    · rw [k01p01]; try linear_combination ((1) * v.p 0 1 + (1) * v.r 0 1 + (1) * v.r 0 2 + (1) * v.p 1 1 + (1) * v.p 1 2) * h
    · rw [k01p10]; try linear_combination ((1) * v.p 1 0 + (1) * v.r 1 1 + (1) * v.r 1 0 + (1) * v.p 2 1 + (1) * v.p 2 0) * h
    · rw [k01p11]; try linear_combination ((1) * v.p 1 0 + (3) * v.p 1 1 + (2) * v.r 1 1 + (2) * v.r 1 2 + (2) * v.p 2 1 + (2) * v.p 2 2 + (1) * v.p 1 2) * h
    · rw [k01r00]; try linear_combination (0) * h
    · rw [k01r01]; try linear_combination ((1) * v.r 0 1 + (1) * v.p 1 1) * h
    · rw [k01r02]; try linear_combination ((1) * v.r 0 1 + (2) * v.r 0 2 + (1) * v.p 1 1 + (2) * v.p 1 2) * h
    · rw [k01r11, k01r12]; try linear_combination ((1) * v.r 1 0 + (5) * v.r 1 1 + (1) * v.p 2 0 + (5) * v.p 2 1 + (2) * v.p 1 1 + (4) * v.r 1 2 + (4) * v.p 2 2 + (2) * v.p 1 2) * h
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl))))))))
    · rw [k10p00]; try linear_combination (0) * h
    · rw [k10p01]; try linear_combination ((1) * v.p 0 1 + (1) * v.r 0 2 + (1) * v.p 1 2 + (1) * v.p 0 2) * h
    · rw [k10p10]; try linear_combination ((1) * v.p 1 0 + (1) * v.r 1 1 + (1) * v.p 1 1 + (1) * v.p 2 1) * h
    · rw [k10p11]; try linear_combination ((1) * v.p 0 1 + (3) * v.p 1 1 + (1) * v.r 0 2 + (2) * v.r 1 2 + (1) * v.r 1 1 + (2) * v.p 1 2 + (2) * v.p 2 2 + (1) * v.p 2 1) * h
    · rw [k10r00]; try linear_combination (0) * h
    · rw [k10r01]; try linear_combination ((1) * v.r 0 1 + (1) * v.p 1 1 + (1) * v.p 0 1) * h
    · rw [k10r02]; try linear_combination ((2) * v.r 0 2 + (2) * v.p 1 2 + (2) * v.p 0 2) * h
    · rw [k10r11, k10r12]; try linear_combination ((1) * v.r 0 1 + (3) * v.r 1 1 + (3) * v.p 1 1 + (3) * v.p 2 1 + (2) * v.r 0 2 + (4) * v.r 1 2 + (4) * v.p 1 2 + (4) * v.p 2 2) * h
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl))))))))
    · rw [k11p00]; try linear_combination ((1) * v.p 0 0) * h
    · rw [k11p01]; try linear_combination ((2) * v.p 0 1 + (1) * v.r 0 1 + (1) * v.r 0 2 + (1) * v.p 1 1 + (1) * v.p 1 2 + (1) * v.p 0 2) * h
    · rw [k11p10]; try linear_combination ((2) * v.p 1 0 + (1) * v.r 1 1 + (1) * v.r 1 0 + (1) * v.p 1 1 + (1) * v.p 2 1 + (1) * v.p 2 0) * h
    · rw [k11p11]; try linear_combination ((1) * v.p 0 1 + (1) * v.p 1 0 + (4) * v.p 1 1 + (1) * v.r 0 1 + (1) * v.r 0 2 + (2) * v.r 1 1 + (2) * v.r 1 2 + (2) * v.p 1 2 + (2) * v.p 2 1 + (2) * v.p 2 2) * h
    · rw [k11r00]; try linear_combination (0) * h
    · rw [k11r01]; try linear_combination ((1) * v.r 0 1 + (1) * v.p 1 1 + (1) * v.p 0 1) * h
    · rw [k11r02]; try linear_combination ((1) * v.r 0 1 + (2) * v.r 0 2 + (1) * v.p 1 1 + (2) * v.p 1 2 + (1) * v.p 0 1 + (2) * v.p 0 2) * h
    · rw [k11r11, k11r12]; try linear_combination ((2) * v.r 0 1 + (1) * v.r 1 0 + (5) * v.r 1 1 + (1) * v.p 1 0 + (5) * v.p 1 1 + (1) * v.p 2 0 + (5) * v.p 2 1 + (2) * v.r 0 2 + (4) * v.r 1 2 + (4) * v.p 1 2 + (4) * v.p 2 2) * h
theorem s2_cast (n : ℕ) : ∀ e < 2, ∀ f < 2, s2 e f ((dec 2 8 n).map (Nat.cast : ℕ → ZMod 2)) = (s2 e f (dec 2 8 n)).map Nat.cast := by
  intro e he f hf
  interval_cases e <;> interval_cases f <;> simp [dec, s2]
/-- The tally and three more sums modulo `2`, for the left one of two neighbours. -/
def gL (v : St (ZMod 2)) : List (ZMod 2) := [v.p 0 0, v.p 0 1, v.p 1 0, v.p 1 1, v.r 0 0, v.r 0 1, v.p 0 2, v.p 1 2, v.r 0 2]
def sL : ℕ → ℕ → List R → List R
  | 0, 0, [a0, a1, a2, a3, a4, a5, a6, a7, a8] => [a0 + a3 + a5, a3 + a5, a3, a3, a2 + a4, 0, a1 + a7 + a8, a7, a3 + a5]
  | 0, 1, [a0, a1, a2, a3, a4, a5, a6, a7, a8] => [a0 + a2 + a3 + a4 + a5, a0, a2 + a3, 0, a2 + a4, a2 + a4, a1 + a3 + a5 + a7 + a8, a3 + a7, a3 + a5]
  | 1, 0, [a0, a1, a2, a3, a4, a5, a6, a7, a8] => [a0 + a1 + a3 + a5, a1 + a3 + a5, a0 + a5, a5, a0 + a2 + a4, 0, a1 + a6 + a7 + a8, a1 + a8, a1 + a3 + a5]
  | 1, 1, [a0, a1, a2, a3, a4, a5, a6, a7, a8] => [a1 + a2 + a3 + a4 + a5, a0, a0 + a4 + a5, a0, a0 + a2 + a4, a0 + a2 + a4, a3 + a5 + a6 + a7 + a8, a1 + a5 + a8, a1 + a3 + a5]
  | _, _, _ => []
theorem gL_child (v : St (ZMod 2)) : ∀ e < 2, ∀ f < 2, gL (v.child 2 e f) = sL e f (gL v) := by
  have h : (2 : ZMod 2) = 0 := by decide
  intro e he f hf
  interval_cases e <;> interval_cases f
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl)))))))))
    · rw [k00p00]; try linear_combination (0) * h
    · rw [k00p01]; try linear_combination ((1) * v.p 0 1 + (1) * v.r 0 2 + (1) * v.p 1 2) * h
    · rw [k00p10]; try linear_combination ((1) * v.p 1 0 + (1) * v.r 1 1 + (1) * v.p 2 1) * h
    · rw [k00p11]; try linear_combination ((2) * v.p 1 1 + (2) * v.r 1 2 + (1) * v.r 1 1 + (2) * v.p 2 2 + (1) * v.p 2 1 + (1) * v.p 1 2) * h
    · rw [k00r00]; try linear_combination (0) * h
    · rw [k00r01]; try linear_combination ((1) * v.r 0 1 + (1) * v.p 1 1) * h
    · rw [k00p02]; try linear_combination ((2) * v.p 0 2 + (1) * v.r 0 2 + (2) * v.r 0 3 + (1) * v.p 1 2 + (2) * v.p 1 3) * h
    · rw [k00p12]; try linear_combination ((1) * v.p 1 1 + (5) * v.p 1 2 + (3) * v.r 1 2 + (4) * v.r 1 3 + (3) * v.p 2 2 + (4) * v.p 2 3 + (2) * v.p 1 3) * h
    · rw [k00r02]; try linear_combination ((2) * v.r 0 2 + (2) * v.p 1 2) * h
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl)))))))))
    · rw [k01p00]; try linear_combination (0) * h
    · rw [k01p01]; try linear_combination ((1) * v.p 0 1 + (1) * v.r 0 1 + (1) * v.r 0 2 + (1) * v.p 1 1 + (1) * v.p 1 2) * h
    · rw [k01p10]; try linear_combination ((1) * v.p 1 0 + (1) * v.r 1 1 + (1) * v.r 1 0 + (1) * v.p 2 1 + (1) * v.p 2 0) * h
    · rw [k01p11]; try linear_combination ((1) * v.p 1 0 + (3) * v.p 1 1 + (2) * v.r 1 1 + (2) * v.r 1 2 + (2) * v.p 2 1 + (2) * v.p 2 2 + (1) * v.p 1 2) * h
    · rw [k01r00]; try linear_combination (0) * h
    · rw [k01r01]; try linear_combination ((1) * v.r 0 1 + (1) * v.p 1 1) * h
    · rw [k01p02]; try linear_combination ((1) * v.p 0 1 + (2) * v.p 0 2 + (2) * v.r 0 2 + (2) * v.r 0 3 + (2) * v.p 1 2 + (2) * v.p 1 3) * h
    · rw [k01p12]; try linear_combination ((3) * v.p 1 1 + (6) * v.p 1 2 + (5) * v.r 1 2 + (4) * v.r 1 3 + (1) * v.r 1 1 + (5) * v.p 2 2 + (4) * v.p 2 3 + (1) * v.p 2 1 + (2) * v.p 1 3) * h
    · rw [k01r02]; try linear_combination ((1) * v.r 0 1 + (2) * v.r 0 2 + (1) * v.p 1 1 + (2) * v.p 1 2) * h
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl)))))))))
    · rw [k10p00]; try linear_combination (0) * h
    · rw [k10p01]; try linear_combination ((1) * v.p 0 1 + (1) * v.r 0 2 + (1) * v.p 1 2 + (1) * v.p 0 2) * h
    · rw [k10p10]; try linear_combination ((1) * v.p 1 0 + (1) * v.r 1 1 + (1) * v.p 1 1 + (1) * v.p 2 1) * h
    · rw [k10p11]; try linear_combination ((1) * v.p 0 1 + (3) * v.p 1 1 + (1) * v.r 0 2 + (2) * v.r 1 2 + (1) * v.r 1 1 + (2) * v.p 1 2 + (2) * v.p 2 2 + (1) * v.p 2 1) * h
    · rw [k10r00]; try linear_combination (0) * h
    · rw [k10r01]; try linear_combination ((1) * v.r 0 1 + (1) * v.p 1 1 + (1) * v.p 0 1) * h
    · rw [k10p02]; try linear_combination ((3) * v.p 0 2 + (1) * v.r 0 2 + (2) * v.r 0 3 + (1) * v.p 1 2 + (2) * v.p 1 3 + (2) * v.p 0 3) * h
    · rw [k10p12]; try linear_combination ((2) * v.p 0 2 + (1) * v.p 1 1 + (7) * v.p 1 2 + (1) * v.r 0 2 + (2) * v.r 0 3 + (3) * v.r 1 2 + (4) * v.r 1 3 + (4) * v.p 1 3 + (3) * v.p 2 2 + (4) * v.p 2 3) * h
    · rw [k10r02]; try linear_combination ((2) * v.r 0 2 + (2) * v.p 1 2 + (2) * v.p 0 2) * h
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl)))))))))
    · rw [k11p00]; try linear_combination ((1) * v.p 0 0) * h
    · rw [k11p01]; try linear_combination ((2) * v.p 0 1 + (1) * v.r 0 1 + (1) * v.r 0 2 + (1) * v.p 1 1 + (1) * v.p 1 2 + (1) * v.p 0 2) * h
    · rw [k11p10]; try linear_combination ((2) * v.p 1 0 + (1) * v.r 1 1 + (1) * v.r 1 0 + (1) * v.p 1 1 + (1) * v.p 2 1 + (1) * v.p 2 0) * h
    · rw [k11p11]; try linear_combination ((1) * v.p 0 1 + (1) * v.p 1 0 + (4) * v.p 1 1 + (1) * v.r 0 1 + (1) * v.r 0 2 + (2) * v.r 1 1 + (2) * v.r 1 2 + (2) * v.p 1 2 + (2) * v.p 2 1 + (2) * v.p 2 2) * h
    · rw [k11r00]; try linear_combination (0) * h
    · rw [k11r01]; try linear_combination ((1) * v.r 0 1 + (1) * v.p 1 1 + (1) * v.p 0 1) * h
    · rw [k11p02]; try linear_combination ((2) * v.p 0 1 + (4) * v.p 0 2 + (2) * v.r 0 2 + (2) * v.r 0 3 + (2) * v.p 1 2 + (2) * v.p 1 3 + (2) * v.p 0 3) * h
    · rw [k11p12]; try linear_combination ((1) * v.p 0 1 + (2) * v.p 0 2 + (4) * v.p 1 1 + (9) * v.p 1 2 + (2) * v.r 0 2 + (2) * v.r 0 3 + (5) * v.r 1 2 + (4) * v.r 1 3 + (1) * v.r 1 1 + (4) * v.p 1 3 + (5) * v.p 2 2 + (4) * v.p 2 3 + (1) * v.p 2 1) * h
    · rw [k11r02]; try linear_combination ((1) * v.r 0 1 + (2) * v.r 0 2 + (1) * v.p 1 1 + (2) * v.p 1 2 + (1) * v.p 0 1 + (2) * v.p 0 2) * h
theorem sL_cast (n : ℕ) : ∀ e < 2, ∀ f < 2, sL e f ((dec 2 9 n).map (Nat.cast : ℕ → ZMod 2)) = (sL e f (dec 2 9 n)).map Nat.cast := by
  intro e he f hf
  interval_cases e <;> interval_cases f <;> simp [dec, sL]
/-- The tally and four more sums modulo `2`, for the upper one of two neighbours. -/
def gU (v : St (ZMod 2)) : List (ZMod 2) := [v.p 0 0, v.p 0 1, v.p 1 0, v.p 1 1, v.r 0 0, v.r 0 1, v.p 2 0, v.p 2 1, v.r 1 0, v.r 1 1]
def sU : ℕ → ℕ → List R → List R
  | 0, 0, [a0, a1, a2, a3, a4, a5, a6, a7, a8, a9] => [a0 + a3 + a5, a3 + a5, a3, a3, a2 + a4, 0, a2 + a7 + a9, a7 + a9, a2, 0]
  | 0, 1, [a0, a1, a2, a3, a4, a5, a6, a7, a8, a9] => [a0 + a2 + a3 + a4 + a5, a0, a2 + a3, 0, a2 + a4, a2 + a4, a2 + a6 + a7 + a8 + a9, a2, a2, a2]
  | 1, 0, [a0, a1, a2, a3, a4, a5, a6, a7, a8, a9] => [a0 + a1 + a3 + a5, a1 + a3 + a5, a0 + a5, a5, a0 + a2 + a4, 0, a2 + a3 + a7 + a9, a3 + a7 + a9, a4, 0]
  | 1, 1, [a0, a1, a2, a3, a4, a5, a6, a7, a8, a9] => [a1 + a2 + a3 + a4 + a5, a0, a0 + a4 + a5, a0, a0 + a2 + a4, a0 + a2 + a4, a3 + a6 + a7 + a8 + a9, a2, a4, a4]
  | _, _, _ => []
theorem gU_child (v : St (ZMod 2)) : ∀ e < 2, ∀ f < 2, gU (v.child 2 e f) = sU e f (gU v) := by
  have h : (2 : ZMod 2) = 0 := by decide
  intro e he f hf
  interval_cases e <;> interval_cases f
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl))))))))))
    · rw [k00p00]; try linear_combination (0) * h
    · rw [k00p01]; try linear_combination ((1) * v.p 0 1 + (1) * v.r 0 2 + (1) * v.p 1 2) * h
    · rw [k00p10]; try linear_combination ((1) * v.p 1 0 + (1) * v.r 1 1 + (1) * v.p 2 1) * h
    · rw [k00p11]; try linear_combination ((2) * v.p 1 1 + (2) * v.r 1 2 + (1) * v.r 1 1 + (2) * v.p 2 2 + (1) * v.p 2 1 + (1) * v.p 1 2) * h
    · rw [k00r00]; try linear_combination (0) * h
    · rw [k00r01]; try linear_combination ((1) * v.r 0 1 + (1) * v.p 1 1) * h
    · rw [k00p20]; try linear_combination ((2) * v.p 2 0 + (2) * v.r 2 1 + (1) * v.p 2 1 + (2) * v.p 3 1) * h
    · rw [k00p21]; try linear_combination ((1) * v.p 1 1 + (5) * v.p 2 1 + (1) * v.r 1 2 + (4) * v.r 2 2 + (2) * v.r 2 1 + (3) * v.p 2 2 + (4) * v.p 3 2 + (2) * v.p 3 1) * h
    · rw [k00r10]; try linear_combination ((1) * v.r 1 0 + (1) * v.p 2 0) * h
    · rw [k00r11]; try linear_combination ((2) * v.r 1 1 + (2) * v.p 2 1 + (1) * v.p 1 1) * h
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl))))))))))
    · rw [k01p00]; try linear_combination (0) * h
    · rw [k01p01]; try linear_combination ((1) * v.p 0 1 + (1) * v.r 0 1 + (1) * v.r 0 2 + (1) * v.p 1 1 + (1) * v.p 1 2) * h
    · rw [k01p10]; try linear_combination ((1) * v.p 1 0 + (1) * v.r 1 1 + (1) * v.r 1 0 + (1) * v.p 2 1 + (1) * v.p 2 0) * h
    · rw [k01p11]; try linear_combination ((1) * v.p 1 0 + (3) * v.p 1 1 + (2) * v.r 1 1 + (2) * v.r 1 2 + (2) * v.p 2 1 + (2) * v.p 2 2 + (1) * v.p 1 2) * h
    · rw [k01r00]; try linear_combination (0) * h
    · rw [k01r01]; try linear_combination ((1) * v.r 0 1 + (1) * v.p 1 1) * h
    · rw [k01p20]; try linear_combination ((3) * v.p 2 0 + (2) * v.r 2 1 + (2) * v.r 2 0 + (1) * v.p 2 1 + (2) * v.p 3 1 + (2) * v.p 3 0) * h
    · rw [k01p21]; try linear_combination ((1) * v.p 1 1 + (2) * v.p 2 0 + (7) * v.p 2 1 + (1) * v.r 1 1 + (1) * v.r 1 2 + (4) * v.r 2 1 + (4) * v.r 2 2 + (3) * v.p 2 2 + (4) * v.p 3 1 + (4) * v.p 3 2) * h
    · rw [k01r10]; try linear_combination ((1) * v.r 1 0 + (1) * v.p 2 0) * h
    · rw [k01r11]; try linear_combination ((1) * v.r 1 0 + (2) * v.r 1 1 + (1) * v.p 2 0 + (2) * v.p 2 1 + (1) * v.p 1 1) * h
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl))))))))))
    · rw [k10p00]; try linear_combination (0) * h
    · rw [k10p01]; try linear_combination ((1) * v.p 0 1 + (1) * v.r 0 2 + (1) * v.p 1 2 + (1) * v.p 0 2) * h
    · rw [k10p10]; try linear_combination ((1) * v.p 1 0 + (1) * v.r 1 1 + (1) * v.p 1 1 + (1) * v.p 2 1) * h
    · rw [k10p11]; try linear_combination ((1) * v.p 0 1 + (3) * v.p 1 1 + (1) * v.r 0 2 + (2) * v.r 1 2 + (1) * v.r 1 1 + (2) * v.p 1 2 + (2) * v.p 2 2 + (1) * v.p 2 1) * h
    · rw [k10r00]; try linear_combination (0) * h
    · rw [k10r01]; try linear_combination ((1) * v.r 0 1 + (1) * v.p 1 1 + (1) * v.p 0 1) * h
    · rw [k10p20]; try linear_combination ((1) * v.p 1 0 + (2) * v.p 2 0 + (1) * v.r 1 1 + (2) * v.r 2 1 + (2) * v.p 2 1 + (2) * v.p 3 1) * h
    · rw [k10p21]; try linear_combination ((3) * v.p 1 1 + (6) * v.p 2 1 + (3) * v.r 1 2 + (4) * v.r 2 2 + (1) * v.r 1 1 + (2) * v.r 2 1 + (5) * v.p 2 2 + (4) * v.p 3 2 + (2) * v.p 3 1 + (1) * v.p 1 2) * h
    · rw [k10r10]; try linear_combination ((1) * v.r 1 0 + (1) * v.p 1 0 + (1) * v.p 2 0) * h
    · rw [k10r11]; try linear_combination ((1) * v.r 0 1 + (2) * v.r 1 1 + (2) * v.p 1 1 + (2) * v.p 2 1) * h
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl))))))))))
    · rw [k11p00]; try linear_combination ((1) * v.p 0 0) * h
    · rw [k11p01]; try linear_combination ((2) * v.p 0 1 + (1) * v.r 0 1 + (1) * v.r 0 2 + (1) * v.p 1 1 + (1) * v.p 1 2 + (1) * v.p 0 2) * h
    · rw [k11p10]; try linear_combination ((2) * v.p 1 0 + (1) * v.r 1 1 + (1) * v.r 1 0 + (1) * v.p 1 1 + (1) * v.p 2 1 + (1) * v.p 2 0) * h
    · rw [k11p11]; try linear_combination ((1) * v.p 0 1 + (1) * v.p 1 0 + (4) * v.p 1 1 + (1) * v.r 0 1 + (1) * v.r 0 2 + (2) * v.r 1 1 + (2) * v.r 1 2 + (2) * v.p 1 2 + (2) * v.p 2 1 + (2) * v.p 2 2) * h
    · rw [k11r00]; try linear_combination (0) * h
    · rw [k11r01]; try linear_combination ((1) * v.r 0 1 + (1) * v.p 1 1 + (1) * v.p 0 1) * h
    · rw [k11p20]; try linear_combination ((2) * v.p 1 0 + (4) * v.p 2 0 + (1) * v.r 1 1 + (2) * v.r 2 1 + (1) * v.r 1 0 + (2) * v.r 2 0 + (2) * v.p 2 1 + (2) * v.p 3 1 + (2) * v.p 3 0) * h
    · rw [k11p21]; try linear_combination ((1) * v.p 1 0 + (4) * v.p 1 1 + (2) * v.p 2 0 + (9) * v.p 2 1 + (3) * v.r 1 1 + (3) * v.r 1 2 + (4) * v.r 2 1 + (4) * v.r 2 2 + (5) * v.p 2 2 + (4) * v.p 3 1 + (4) * v.p 3 2 + (1) * v.p 1 2) * h
    · rw [k11r10]; try linear_combination ((1) * v.r 1 0 + (1) * v.p 1 0 + (1) * v.p 2 0) * h
    · rw [k11r11]; try linear_combination ((1) * v.r 0 1 + (1) * v.r 1 0 + (2) * v.r 1 1 + (1) * v.p 1 0 + (2) * v.p 1 1 + (1) * v.p 2 0 + (2) * v.p 2 1) * h
theorem sU_cast (n : ℕ) : ∀ e < 2, ∀ f < 2, sU e f ((dec 2 10 n).map (Nat.cast : ℕ → ZMod 2)) = (sU e f (dec 2 10 n)).map Nat.cast := by
  intro e he f hf
  interval_cases e <;> interval_cases f <;> simp [dec, sU]
/-- The tally modulo `2`. -/
def gT (v : St (ZMod 2)) : List (ZMod 2) := [v.p 0 0, v.p 0 1, v.p 1 0, v.p 1 1, v.r 0 0, v.r 0 1]
def sT : ℕ → ℕ → List R → List R
  | 0, 0, [a0, a1, a2, a3, a4, a5] => [a0 + a3 + a5, a3 + a5, a3, a3, a2 + a4, 0]
  | 0, 1, [a0, a1, a2, a3, a4, a5] => [a0 + a2 + a3 + a4 + a5, a0, a2 + a3, 0, a2 + a4, a2 + a4]
  | 1, 0, [a0, a1, a2, a3, a4, a5] => [a0 + a1 + a3 + a5, a1 + a3 + a5, a0 + a5, a5, a0 + a2 + a4, 0]
  | 1, 1, [a0, a1, a2, a3, a4, a5] => [a1 + a2 + a3 + a4 + a5, a0, a0 + a4 + a5, a0, a0 + a2 + a4, a0 + a2 + a4]
  | _, _, _ => []
theorem gT_child (v : St (ZMod 2)) : ∀ e < 2, ∀ f < 2, gT (v.child 2 e f) = sT e f (gT v) := by
  have h : (2 : ZMod 2) = 0 := by decide
  intro e he f hf
  interval_cases e <;> interval_cases f
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl))))))
    · rw [k00p00]; try linear_combination (0) * h
    · rw [k00p01]; try linear_combination ((1) * v.p 0 1 + (1) * v.r 0 2 + (1) * v.p 1 2) * h
    · rw [k00p10]; try linear_combination ((1) * v.p 1 0 + (1) * v.r 1 1 + (1) * v.p 2 1) * h
    · rw [k00p11]; try linear_combination ((2) * v.p 1 1 + (2) * v.r 1 2 + (1) * v.r 1 1 + (2) * v.p 2 2 + (1) * v.p 2 1 + (1) * v.p 1 2) * h
    · rw [k00r00]; try linear_combination (0) * h
    · rw [k00r01]; try linear_combination ((1) * v.r 0 1 + (1) * v.p 1 1) * h
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl))))))
    · rw [k01p00]; try linear_combination (0) * h
    · rw [k01p01]; try linear_combination ((1) * v.p 0 1 + (1) * v.r 0 1 + (1) * v.r 0 2 + (1) * v.p 1 1 + (1) * v.p 1 2) * h
    · rw [k01p10]; try linear_combination ((1) * v.p 1 0 + (1) * v.r 1 1 + (1) * v.r 1 0 + (1) * v.p 2 1 + (1) * v.p 2 0) * h
    · rw [k01p11]; try linear_combination ((1) * v.p 1 0 + (3) * v.p 1 1 + (2) * v.r 1 1 + (2) * v.r 1 2 + (2) * v.p 2 1 + (2) * v.p 2 2 + (1) * v.p 1 2) * h
    · rw [k01r00]; try linear_combination (0) * h
    · rw [k01r01]; try linear_combination ((1) * v.r 0 1 + (1) * v.p 1 1) * h
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl))))))
    · rw [k10p00]; try linear_combination (0) * h
    · rw [k10p01]; try linear_combination ((1) * v.p 0 1 + (1) * v.r 0 2 + (1) * v.p 1 2 + (1) * v.p 0 2) * h
    · rw [k10p10]; try linear_combination ((1) * v.p 1 0 + (1) * v.r 1 1 + (1) * v.p 1 1 + (1) * v.p 2 1) * h
    · rw [k10p11]; try linear_combination ((1) * v.p 0 1 + (3) * v.p 1 1 + (1) * v.r 0 2 + (2) * v.r 1 2 + (1) * v.r 1 1 + (2) * v.p 1 2 + (2) * v.p 2 2 + (1) * v.p 2 1) * h
    · rw [k10r00]; try linear_combination (0) * h
    · rw [k10r01]; try linear_combination ((1) * v.r 0 1 + (1) * v.p 1 1 + (1) * v.p 0 1) * h
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl))))))
    · rw [k11p00]; try linear_combination ((1) * v.p 0 0) * h
    · rw [k11p01]; try linear_combination ((2) * v.p 0 1 + (1) * v.r 0 1 + (1) * v.r 0 2 + (1) * v.p 1 1 + (1) * v.p 1 2 + (1) * v.p 0 2) * h
    · rw [k11p10]; try linear_combination ((2) * v.p 1 0 + (1) * v.r 1 1 + (1) * v.r 1 0 + (1) * v.p 1 1 + (1) * v.p 2 1 + (1) * v.p 2 0) * h
    · rw [k11p11]; try linear_combination ((1) * v.p 0 1 + (1) * v.p 1 0 + (4) * v.p 1 1 + (1) * v.r 0 1 + (1) * v.r 0 2 + (2) * v.r 1 1 + (2) * v.r 1 2 + (2) * v.p 1 2 + (2) * v.p 2 1 + (2) * v.p 2 2) * h
    · rw [k11r00]; try linear_combination (0) * h
    · rw [k11r01]; try linear_combination ((1) * v.r 0 1 + (1) * v.p 1 1 + (1) * v.p 0 1) * h
theorem sT_cast (n : ℕ) : ∀ e < 2, ∀ f < 2, sT e f ((dec 2 6 n).map (Nat.cast : ℕ → ZMod 2)) = (sT e f (dec 2 6 n)).map Nat.cast := by
  intro e he f hf
  interval_cases e <;> interval_cases f <;> simp [dec, sT]
/-- All sums of order at most `2`, modulo `2`. -/
def gA (v : St (ZMod 2)) : List (ZMod 2) := [v.p 0 0, v.p 0 1, v.p 0 2, v.p 1 0, v.p 1 1, v.p 1 2, v.p 2 0, v.p 2 1, v.p 2 2, v.r 0 0, v.r 0 1, v.r 0 2, v.r 1 0, v.r 1 1, v.r 1 2, v.r 2 0, v.r 2 1, v.r 2 2]
def sA : ℕ → ℕ → List R → List R
  | 0, 0, [a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17] => [a0 + a4 + a10, a4 + a10, a1 + a5 + a11, a4, a4, a5, a3 + a7 + a13, a7 + a13, a4 + a8 + a14, a3 + a9, 0, a4 + a10, a3, 0, a4, a6 + a12, 0, a7 + a13]
  | 0, 1, [a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17] => [a0 + a3 + a4 + a9 + a10, a0, a1 + a4 + a5 + a10 + a11, a3 + a4, 0, a4 + a5, a3 + a6 + a7 + a12 + a13, a3, a4 + a7 + a8 + a13 + a14, a3 + a9, a3 + a9, a4 + a10, a3, a3, a4, a6 + a12, a6 + a12, a7 + a13]
  | 1, 0, [a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17] => [a0 + a1 + a4 + a10, a1 + a4 + a10, a1 + a2 + a5 + a11, a0 + a10, a10, a1 + a11, a3 + a4 + a7 + a13, a4 + a7 + a13, a4 + a5 + a8 + a14, a0 + a3 + a9, 0, a1 + a4 + a10, a9, 0, a10, a3 + a6 + a12, 0, a4 + a7 + a13]
  | 1, 1, [a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17] => [a1 + a3 + a4 + a9 + a10, a0, a2 + a4 + a5 + a10 + a11, a0 + a9 + a10, a0, a1 + a10 + a11, a4 + a6 + a7 + a12 + a13, a3, a5 + a7 + a8 + a13 + a14, a0 + a3 + a9, a0 + a3 + a9, a1 + a4 + a10, a9, a9, a10, a3 + a6 + a12, a3 + a6 + a12, a4 + a7 + a13]
  | _, _, _ => []
theorem gA_child (v : St (ZMod 2)) : ∀ e < 2, ∀ f < 2, gA (v.child 2 e f) = sA e f (gA v) := by
  have h : (2 : ZMod 2) = 0 := by decide
  intro e he f hf
  interval_cases e <;> interval_cases f
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl))))))))))))))))))
    · rw [k00p00]; try linear_combination (0) * h
    · rw [k00p01]; try linear_combination ((1) * v.p 0 1 + (1) * v.r 0 2 + (1) * v.p 1 2) * h
    · rw [k00p02]; try linear_combination ((2) * v.p 0 2 + (1) * v.r 0 2 + (2) * v.r 0 3 + (1) * v.p 1 2 + (2) * v.p 1 3) * h
    · rw [k00p10]; try linear_combination ((1) * v.p 1 0 + (1) * v.r 1 1 + (1) * v.p 2 1) * h
    · rw [k00p11]; try linear_combination ((2) * v.p 1 1 + (2) * v.r 1 2 + (1) * v.r 1 1 + (2) * v.p 2 2 + (1) * v.p 2 1 + (1) * v.p 1 2) * h
    · rw [k00p12]; try linear_combination ((1) * v.p 1 1 + (5) * v.p 1 2 + (3) * v.r 1 2 + (4) * v.r 1 3 + (3) * v.p 2 2 + (4) * v.p 2 3 + (2) * v.p 1 3) * h
    · rw [k00p20]; try linear_combination ((2) * v.p 2 0 + (2) * v.r 2 1 + (1) * v.p 2 1 + (2) * v.p 3 1) * h
    · rw [k00p21]; try linear_combination ((1) * v.p 1 1 + (5) * v.p 2 1 + (1) * v.r 1 2 + (4) * v.r 2 2 + (2) * v.r 2 1 + (3) * v.p 2 2 + (4) * v.p 3 2 + (2) * v.p 3 1) * h
    · rw [k00p22]; try linear_combination ((2) * v.p 1 2 + (2) * v.p 2 1 + (12) * v.p 2 2 + (1) * v.r 1 2 + (2) * v.r 1 3 + (6) * v.r 2 2 + (8) * v.r 2 3 + (6) * v.p 2 3 + (6) * v.p 3 2 + (8) * v.p 3 3) * h
    · rw [k00r00]; try linear_combination (0) * h
    · rw [k00r01]; try linear_combination ((1) * v.r 0 1 + (1) * v.p 1 1) * h
    · rw [k00r02]; try linear_combination ((2) * v.r 0 2 + (2) * v.p 1 2) * h
    · rw [k00r10]; try linear_combination ((1) * v.r 1 0 + (1) * v.p 2 0) * h
    · rw [k00r11]; try linear_combination ((2) * v.r 1 1 + (2) * v.p 2 1 + (1) * v.p 1 1) * h
    · rw [k00r12]; try linear_combination ((1) * v.r 1 1 + (4) * v.r 1 2 + (1) * v.p 2 1 + (4) * v.p 2 2 + (2) * v.p 1 2) * h
    · rw [k00r20]; try linear_combination ((2) * v.r 2 0 + (1) * v.p 2 0 + (2) * v.p 3 0) * h
    · rw [k00r21]; try linear_combination ((1) * v.r 1 1 + (4) * v.r 2 1 + (3) * v.p 2 1 + (4) * v.p 3 1) * h
    · rw [k00r22]; try linear_combination ((2) * v.r 1 2 + (2) * v.r 2 1 + (8) * v.r 2 2 + (1) * v.p 2 1 + (6) * v.p 2 2 + (2) * v.p 3 1 + (8) * v.p 3 2) * h
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl))))))))))))))))))
    · rw [k01p00]; try linear_combination (0) * h
    · rw [k01p01]; try linear_combination ((1) * v.p 0 1 + (1) * v.r 0 1 + (1) * v.r 0 2 + (1) * v.p 1 1 + (1) * v.p 1 2) * h
    · rw [k01p02]; try linear_combination ((1) * v.p 0 1 + (2) * v.p 0 2 + (2) * v.r 0 2 + (2) * v.r 0 3 + (2) * v.p 1 2 + (2) * v.p 1 3) * h
    · rw [k01p10]; try linear_combination ((1) * v.p 1 0 + (1) * v.r 1 1 + (1) * v.r 1 0 + (1) * v.p 2 1 + (1) * v.p 2 0) * h
    · rw [k01p11]; try linear_combination ((1) * v.p 1 0 + (3) * v.p 1 1 + (2) * v.r 1 1 + (2) * v.r 1 2 + (2) * v.p 2 1 + (2) * v.p 2 2 + (1) * v.p 1 2) * h
    · rw [k01p12]; try linear_combination ((3) * v.p 1 1 + (6) * v.p 1 2 + (5) * v.r 1 2 + (4) * v.r 1 3 + (1) * v.r 1 1 + (5) * v.p 2 2 + (4) * v.p 2 3 + (1) * v.p 2 1 + (2) * v.p 1 3) * h
    · rw [k01p20]; try linear_combination ((3) * v.p 2 0 + (2) * v.r 2 1 + (2) * v.r 2 0 + (1) * v.p 2 1 + (2) * v.p 3 1 + (2) * v.p 3 0) * h
    · rw [k01p21]; try linear_combination ((1) * v.p 1 1 + (2) * v.p 2 0 + (7) * v.p 2 1 + (1) * v.r 1 1 + (1) * v.r 1 2 + (4) * v.r 2 1 + (4) * v.r 2 2 + (3) * v.p 2 2 + (4) * v.p 3 1 + (4) * v.p 3 2) * h
    · rw [k01p22]; try linear_combination ((1) * v.p 1 1 + (2) * v.p 1 2 + (7) * v.p 2 1 + (15) * v.p 2 2 + (2) * v.r 1 2 + (2) * v.r 1 3 + (10) * v.r 2 2 + (8) * v.r 2 3 + (2) * v.r 2 1 + (6) * v.p 2 3 + (10) * v.p 3 2 + (8) * v.p 3 3 + (2) * v.p 3 1) * h
    · rw [k01r00]; try linear_combination (0) * h
    · rw [k01r01]; try linear_combination ((1) * v.r 0 1 + (1) * v.p 1 1) * h
    · rw [k01r02]; try linear_combination ((1) * v.r 0 1 + (2) * v.r 0 2 + (1) * v.p 1 1 + (2) * v.p 1 2) * h
    · rw [k01r10]; try linear_combination ((1) * v.r 1 0 + (1) * v.p 2 0) * h
    · rw [k01r11]; try linear_combination ((1) * v.r 1 0 + (2) * v.r 1 1 + (1) * v.p 2 0 + (2) * v.p 2 1 + (1) * v.p 1 1) * h
    · rw [k01r12]; try linear_combination ((3) * v.r 1 1 + (4) * v.r 1 2 + (3) * v.p 2 1 + (4) * v.p 2 2 + (1) * v.p 1 1 + (2) * v.p 1 2) * h
    · rw [k01r20]; try linear_combination ((2) * v.r 2 0 + (1) * v.p 2 0 + (2) * v.p 3 0) * h
    · rw [k01r21]; try linear_combination ((1) * v.r 1 1 + (2) * v.r 2 0 + (4) * v.r 2 1 + (1) * v.p 2 0 + (3) * v.p 2 1 + (2) * v.p 3 0 + (4) * v.p 3 1) * h
    · rw [k01r22]; try linear_combination ((1) * v.r 1 1 + (2) * v.r 1 2 + (6) * v.r 2 1 + (8) * v.r 2 2 + (4) * v.p 2 1 + (6) * v.p 2 2 + (6) * v.p 3 1 + (8) * v.p 3 2) * h
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl))))))))))))))))))
    · rw [k10p00]; try linear_combination (0) * h
    · rw [k10p01]; try linear_combination ((1) * v.p 0 1 + (1) * v.r 0 2 + (1) * v.p 1 2 + (1) * v.p 0 2) * h
    · rw [k10p02]; try linear_combination ((3) * v.p 0 2 + (1) * v.r 0 2 + (2) * v.r 0 3 + (1) * v.p 1 2 + (2) * v.p 1 3 + (2) * v.p 0 3) * h
    · rw [k10p10]; try linear_combination ((1) * v.p 1 0 + (1) * v.r 1 1 + (1) * v.p 1 1 + (1) * v.p 2 1) * h
    · rw [k10p11]; try linear_combination ((1) * v.p 0 1 + (3) * v.p 1 1 + (1) * v.r 0 2 + (2) * v.r 1 2 + (1) * v.r 1 1 + (2) * v.p 1 2 + (2) * v.p 2 2 + (1) * v.p 2 1) * h
    · rw [k10p12]; try linear_combination ((2) * v.p 0 2 + (1) * v.p 1 1 + (7) * v.p 1 2 + (1) * v.r 0 2 + (2) * v.r 0 3 + (3) * v.r 1 2 + (4) * v.r 1 3 + (4) * v.p 1 3 + (3) * v.p 2 2 + (4) * v.p 2 3) * h
    · rw [k10p20]; try linear_combination ((1) * v.p 1 0 + (2) * v.p 2 0 + (1) * v.r 1 1 + (2) * v.r 2 1 + (2) * v.p 2 1 + (2) * v.p 3 1) * h
    · rw [k10p21]; try linear_combination ((3) * v.p 1 1 + (6) * v.p 2 1 + (3) * v.r 1 2 + (4) * v.r 2 2 + (1) * v.r 1 1 + (2) * v.r 2 1 + (5) * v.p 2 2 + (4) * v.p 3 2 + (2) * v.p 3 1 + (1) * v.p 1 2) * h
    · rw [k10p22]; try linear_combination ((1) * v.p 1 1 + (7) * v.p 1 2 + (2) * v.p 2 1 + (15) * v.p 2 2 + (4) * v.r 1 2 + (6) * v.r 1 3 + (6) * v.r 2 2 + (8) * v.r 2 3 + (10) * v.p 2 3 + (6) * v.p 3 2 + (8) * v.p 3 3 + (2) * v.p 1 3) * h
    · rw [k10r00]; try linear_combination (0) * h
    · rw [k10r01]; try linear_combination ((1) * v.r 0 1 + (1) * v.p 1 1 + (1) * v.p 0 1) * h
    · rw [k10r02]; try linear_combination ((2) * v.r 0 2 + (2) * v.p 1 2 + (2) * v.p 0 2) * h
    · rw [k10r10]; try linear_combination ((1) * v.r 1 0 + (1) * v.p 1 0 + (1) * v.p 2 0) * h
    · rw [k10r11]; try linear_combination ((1) * v.r 0 1 + (2) * v.r 1 1 + (2) * v.p 1 1 + (2) * v.p 2 1) * h
    · rw [k10r12]; try linear_combination ((2) * v.r 0 2 + (1) * v.r 1 1 + (4) * v.r 1 2 + (1) * v.p 1 1 + (4) * v.p 1 2 + (1) * v.p 2 1 + (4) * v.p 2 2) * h
    · rw [k10r20]; try linear_combination ((1) * v.r 1 0 + (2) * v.r 2 0 + (2) * v.p 2 0 + (2) * v.p 3 0) * h
    · rw [k10r21]; try linear_combination ((3) * v.r 1 1 + (4) * v.r 2 1 + (5) * v.p 2 1 + (4) * v.p 3 1 + (1) * v.p 1 1) * h
    · rw [k10r22]; try linear_combination ((1) * v.r 1 1 + (6) * v.r 1 2 + (2) * v.r 2 1 + (8) * v.r 2 2 + (2) * v.p 2 1 + (10) * v.p 2 2 + (2) * v.p 3 1 + (8) * v.p 3 2 + (2) * v.p 1 2) * h
  · refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (rfl))))))))))))))))))
    · rw [k11p00]; try linear_combination ((1) * v.p 0 0) * h
    · rw [k11p01]; try linear_combination ((2) * v.p 0 1 + (1) * v.r 0 1 + (1) * v.r 0 2 + (1) * v.p 1 1 + (1) * v.p 1 2 + (1) * v.p 0 2) * h
    · rw [k11p02]; try linear_combination ((2) * v.p 0 1 + (4) * v.p 0 2 + (2) * v.r 0 2 + (2) * v.r 0 3 + (2) * v.p 1 2 + (2) * v.p 1 3 + (2) * v.p 0 3) * h
    · rw [k11p10]; try linear_combination ((2) * v.p 1 0 + (1) * v.r 1 1 + (1) * v.r 1 0 + (1) * v.p 1 1 + (1) * v.p 2 1 + (1) * v.p 2 0) * h
    · rw [k11p11]; try linear_combination ((1) * v.p 0 1 + (1) * v.p 1 0 + (4) * v.p 1 1 + (1) * v.r 0 1 + (1) * v.r 0 2 + (2) * v.r 1 1 + (2) * v.r 1 2 + (2) * v.p 1 2 + (2) * v.p 2 1 + (2) * v.p 2 2) * h
    · rw [k11p12]; try linear_combination ((1) * v.p 0 1 + (2) * v.p 0 2 + (4) * v.p 1 1 + (9) * v.p 1 2 + (2) * v.r 0 2 + (2) * v.r 0 3 + (5) * v.r 1 2 + (4) * v.r 1 3 + (1) * v.r 1 1 + (4) * v.p 1 3 + (5) * v.p 2 2 + (4) * v.p 2 3 + (1) * v.p 2 1) * h
    · rw [k11p20]; try linear_combination ((2) * v.p 1 0 + (4) * v.p 2 0 + (1) * v.r 1 1 + (2) * v.r 2 1 + (1) * v.r 1 0 + (2) * v.r 2 0 + (2) * v.p 2 1 + (2) * v.p 3 1 + (2) * v.p 3 0) * h
    · rw [k11p21]; try linear_combination ((1) * v.p 1 0 + (4) * v.p 1 1 + (2) * v.p 2 0 + (9) * v.p 2 1 + (3) * v.r 1 1 + (3) * v.r 1 2 + (4) * v.r 2 1 + (4) * v.r 2 2 + (5) * v.p 2 2 + (4) * v.p 3 1 + (4) * v.p 3 2 + (1) * v.p 1 2) * h
    · rw [k11p22]; try linear_combination ((5) * v.p 1 1 + (8) * v.p 1 2 + (8) * v.p 2 1 + (20) * v.p 2 2 + (7) * v.r 1 2 + (6) * v.r 1 3 + (10) * v.r 2 2 + (8) * v.r 2 3 + (1) * v.r 1 1 + (2) * v.r 2 1 + (10) * v.p 2 3 + (10) * v.p 3 2 + (8) * v.p 3 3 + (2) * v.p 3 1 + (2) * v.p 1 3) * h
    · rw [k11r00]; try linear_combination (0) * h
    · rw [k11r01]; try linear_combination ((1) * v.r 0 1 + (1) * v.p 1 1 + (1) * v.p 0 1) * h
    · rw [k11r02]; try linear_combination ((1) * v.r 0 1 + (2) * v.r 0 2 + (1) * v.p 1 1 + (2) * v.p 1 2 + (1) * v.p 0 1 + (2) * v.p 0 2) * h
    · rw [k11r10]; try linear_combination ((1) * v.r 1 0 + (1) * v.p 1 0 + (1) * v.p 2 0) * h
    · rw [k11r11]; try linear_combination ((1) * v.r 0 1 + (1) * v.r 1 0 + (2) * v.r 1 1 + (1) * v.p 1 0 + (2) * v.p 1 1 + (1) * v.p 2 0 + (2) * v.p 2 1) * h
    · rw [k11r12]; try linear_combination ((1) * v.r 0 1 + (2) * v.r 0 2 + (3) * v.r 1 1 + (4) * v.r 1 2 + (3) * v.p 1 1 + (4) * v.p 1 2 + (3) * v.p 2 1 + (4) * v.p 2 2) * h
    · rw [k11r20]; try linear_combination ((1) * v.r 1 0 + (2) * v.r 2 0 + (2) * v.p 2 0 + (2) * v.p 3 0) * h
    · rw [k11r21]; try linear_combination ((1) * v.r 1 0 + (3) * v.r 1 1 + (2) * v.r 2 0 + (4) * v.r 2 1 + (2) * v.p 2 0 + (5) * v.p 2 1 + (2) * v.p 3 0 + (4) * v.p 3 1 + (1) * v.p 1 1) * h
    · rw [k11r22]; try linear_combination ((4) * v.r 1 1 + (6) * v.r 1 2 + (6) * v.r 2 1 + (8) * v.r 2 2 + (7) * v.p 2 1 + (10) * v.p 2 2 + (6) * v.p 3 1 + (8) * v.p 3 2 + (1) * v.p 1 1 + (2) * v.p 1 2) * h
theorem sA_cast (n : ℕ) : ∀ e < 2, ∀ f < 2, sA e f ((dec 2 18 n).map (Nat.cast : ℕ → ZMod 2)) = (sA e f (dec 2 18 n)).map Nat.cast := by
  intro e he f hf
  interval_cases e <;> interval_cases f <;> simp [dec, sA]
end Fate
