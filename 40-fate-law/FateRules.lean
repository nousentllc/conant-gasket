import ConantGasket
/-! # Halving: the sums of the four parts of a cell, and what follows in a bubble

Written by `rules.py`.  Every line is checked by Lean; the program only finds the integer combinations.  `A` is any commutative ring:
all relations hold for every number of colours at once. -/
set_option linter.all false
set_option linter.deprecated false
namespace Fate
open Conant
variable {A : Type*} [CommRing A]

theorem k00p00 (v : St A) : (v.child 2 0 0).p 0 0 = v.p 0 0 + v.p 1 1 + v.r 0 1 := by
  simp [St.cp0, St.u0, St.t0, Nat.choose]; try ring
theorem k00p01 (v : St A) : (v.child 2 0 0).p 0 1 = 2 * v.p 0 1 + v.p 1 1 + 2 * v.p 1 2 + v.r 0 1 + 2 * v.r 0 2 := by
  simp [St.cp1, St.u0, St.t0, Nat.choose]; try ring
theorem k00p02 (v : St A) : (v.child 2 0 0).p 0 2 = v.p 0 1 + 4 * v.p 0 2 + 3 * v.p 1 2 + 4 * v.p 1 3 + 3 * v.r 0 2 + 4 * v.r 0 3 := by
  simp [St.cp2, St.u0, St.t0, Nat.choose]; try ring
theorem k00p10 (v : St A) : (v.child 2 0 0).p 1 0 = 2 * v.p 1 0 + v.p 1 1 + 2 * v.p 2 1 + 2 * v.r 1 1 := by
  simp [St.cp0, St.u1, St.t1, Nat.choose]; try ring
theorem k00p11 (v : St A) : (v.child 2 0 0).p 1 1 = 5 * v.p 1 1 + 2 * v.p 1 2 + 2 * v.p 2 1 + 4 * v.p 2 2 + 2 * v.r 1 1 + 4 * v.r 1 2 := by
  simp [St.cp1, St.u1, St.t1, Nat.choose]; try ring
theorem k00p12 (v : St A) : (v.child 2 0 0).p 1 2 = 2 * v.p 1 1 + 11 * v.p 1 2 + 4 * v.p 1 3 + 6 * v.p 2 2 + 8 * v.p 2 3 + 6 * v.r 1 2 + 8 * v.r 1 3 := by
  simp [St.cp2, St.u1, St.t1, Nat.choose]; try ring
theorem k00p20 (v : St A) : (v.child 2 0 0).p 2 0 = v.p 1 0 + 4 * v.p 2 0 + 3 * v.p 2 1 + 4 * v.p 3 1 + v.r 1 1 + 4 * v.r 2 1 := by
  simp [St.cp0, St.u2, St.t2, Nat.choose]; try ring
theorem k00p21 (v : St A) : (v.child 2 0 0).p 2 1 = 2 * v.p 1 1 + 11 * v.p 2 1 + 6 * v.p 2 2 + 4 * v.p 3 1 + 8 * v.p 3 2 + v.r 1 1 + 2 * v.r 1 2 + 4 * v.r 2 1 + 8 * v.r 2 2 := by
  simp [St.cp1, St.u2, St.t2, Nat.choose]; try ring
theorem k00p22 (v : St A) : (v.child 2 0 0).p 2 2 = v.p 1 1 + 4 * v.p 1 2 + 4 * v.p 2 1 + 25 * v.p 2 2 + 12 * v.p 2 3 + 12 * v.p 3 2 + 16 * v.p 3 3 + 3 * v.r 1 2 + 4 * v.r 1 3 + 12 * v.r 2 2 + 16 * v.r 2 3 := by
  simp [St.cp2, St.u2, St.t2, Nat.choose]; try ring
theorem k00r00 (v : St A) : (v.child 2 0 0).r 0 0 = v.p 1 0 + v.r 0 0 := by
  simp [St.cr0, St.u0, St.t0, Nat.choose]; try ring
theorem k00r01 (v : St A) : (v.child 2 0 0).r 0 1 = 2 * v.p 1 1 + 2 * v.r 0 1 := by
  simp [St.cr1, St.u0, St.t0, Nat.choose]; try ring
theorem k00r02 (v : St A) : (v.child 2 0 0).r 0 2 = v.p 1 1 + 4 * v.p 1 2 + v.r 0 1 + 4 * v.r 0 2 := by
  simp [St.cr2, St.u0, St.t0, Nat.choose]; try ring
theorem k00r10 (v : St A) : (v.child 2 0 0).r 1 0 = v.p 1 0 + 2 * v.p 2 0 + 2 * v.r 1 0 := by
  simp [St.cr0, St.u1, St.t1, Nat.choose]; try ring
theorem k00r11 (v : St A) : (v.child 2 0 0).r 1 1 = 2 * v.p 1 1 + 4 * v.p 2 1 + 4 * v.r 1 1 := by
  simp [St.cr1, St.u1, St.t1, Nat.choose]; try ring
theorem k00r12 (v : St A) : (v.child 2 0 0).r 1 2 = v.p 1 1 + 4 * v.p 1 2 + 2 * v.p 2 1 + 8 * v.p 2 2 + 2 * v.r 1 1 + 8 * v.r 1 2 := by
  simp [St.cr2, St.u1, St.t1, Nat.choose]; try ring
theorem k00r20 (v : St A) : (v.child 2 0 0).r 2 0 = 3 * v.p 2 0 + 4 * v.p 3 0 + v.r 1 0 + 4 * v.r 2 0 := by
  simp [St.cr0, St.u2, St.t2, Nat.choose]; try ring
theorem k00r21 (v : St A) : (v.child 2 0 0).r 2 1 = 6 * v.p 2 1 + 8 * v.p 3 1 + 2 * v.r 1 1 + 8 * v.r 2 1 := by
  simp [St.cr1, St.u2, St.t2, Nat.choose]; try ring
theorem k00r22 (v : St A) : (v.child 2 0 0).r 2 2 = 3 * v.p 2 1 + 12 * v.p 2 2 + 4 * v.p 3 1 + 16 * v.p 3 2 + v.r 1 1 + 4 * v.r 1 2 + 4 * v.r 2 1 + 16 * v.r 2 2 := by
  simp [St.cr2, St.u2, St.t2, Nat.choose]; try ring
theorem k01p00 (v : St A) : (v.child 2 0 1).p 0 0 = v.p 0 0 + v.p 1 0 + v.p 1 1 + v.r 0 0 + v.r 0 1 := by
  simp [St.cp0, St.u0, St.t0, Nat.choose]; try ring
theorem k01p01 (v : St A) : (v.child 2 0 1).p 0 1 = v.p 0 0 + 2 * v.p 0 1 + 2 * v.p 1 1 + 2 * v.p 1 2 + 2 * v.r 0 1 + 2 * v.r 0 2 := by
  simp [St.cp1, St.u0, St.t0, Nat.choose]; try ring
theorem k01p02 (v : St A) : (v.child 2 0 1).p 0 2 = 3 * v.p 0 1 + 4 * v.p 0 2 + v.p 1 1 + 5 * v.p 1 2 + 4 * v.p 1 3 + v.r 0 1 + 5 * v.r 0 2 + 4 * v.r 0 3 := by
  simp [St.cp2, St.u0, St.t0, Nat.choose]; try ring
theorem k01p10 (v : St A) : (v.child 2 0 1).p 1 0 = 3 * v.p 1 0 + v.p 1 1 + 2 * v.p 2 0 + 2 * v.p 2 1 + 2 * v.r 1 0 + 2 * v.r 1 1 := by
  simp [St.cp0, St.u1, St.t1, Nat.choose]; try ring
theorem k01p11 (v : St A) : (v.child 2 0 1).p 1 1 = 2 * v.p 1 0 + 6 * v.p 1 1 + 2 * v.p 1 2 + 4 * v.p 2 1 + 4 * v.p 2 2 + 4 * v.r 1 1 + 4 * v.r 1 2 := by
  simp [St.cp1, St.u1, St.t1, Nat.choose]; try ring
theorem k01p12 (v : St A) : (v.child 2 0 1).p 1 2 = 7 * v.p 1 1 + 13 * v.p 1 2 + 4 * v.p 1 3 + 2 * v.p 2 1 + 10 * v.p 2 2 + 8 * v.p 2 3 + 2 * v.r 1 1 + 10 * v.r 1 2 + 8 * v.r 1 3 := by
  simp [St.cp2, St.u1, St.t1, Nat.choose]; try ring
theorem k01p20 (v : St A) : (v.child 2 0 1).p 2 0 = v.p 1 0 + 7 * v.p 2 0 + 3 * v.p 2 1 + 4 * v.p 3 0 + 4 * v.p 3 1 + v.r 1 0 + v.r 1 1 + 4 * v.r 2 0 + 4 * v.r 2 1 := by
  simp [St.cp0, St.u2, St.t2, Nat.choose]; try ring
theorem k01p21 (v : St A) : (v.child 2 0 1).p 2 1 = v.p 1 0 + 2 * v.p 1 1 + 4 * v.p 2 0 + 14 * v.p 2 1 + 6 * v.p 2 2 + 8 * v.p 3 1 + 8 * v.p 3 2 + 2 * v.r 1 1 + 2 * v.r 1 2 + 8 * v.r 2 1 + 8 * v.r 2 2 := by
  simp [St.cp1, St.u2, St.t2, Nat.choose]; try ring
theorem k01p22 (v : St A) : (v.child 2 0 1).p 2 2 = 3 * v.p 1 1 + 4 * v.p 1 2 + 15 * v.p 2 1 + 31 * v.p 2 2 + 12 * v.p 2 3 + 4 * v.p 3 1 + 20 * v.p 3 2 + 16 * v.p 3 3 + v.r 1 1 + 5 * v.r 1 2 + 4 * v.r 1 3 + 4 * v.r 2 1 + 20 * v.r 2 2 + 16 * v.r 2 3 := by
  simp [St.cp2, St.u2, St.t2, Nat.choose]; try ring
theorem k01r00 (v : St A) : (v.child 2 0 1).r 0 0 = v.p 1 0 + v.r 0 0 := by
  simp [St.cr0, St.u0, St.t0, Nat.choose]; try ring
theorem k01r01 (v : St A) : (v.child 2 0 1).r 0 1 = v.p 1 0 + 2 * v.p 1 1 + v.r 0 0 + 2 * v.r 0 1 := by
  simp [St.cr1, St.u0, St.t0, Nat.choose]; try ring
theorem k01r02 (v : St A) : (v.child 2 0 1).r 0 2 = 3 * v.p 1 1 + 4 * v.p 1 2 + 3 * v.r 0 1 + 4 * v.r 0 2 := by
  simp [St.cr2, St.u0, St.t0, Nat.choose]; try ring
theorem k01r10 (v : St A) : (v.child 2 0 1).r 1 0 = v.p 1 0 + 2 * v.p 2 0 + 2 * v.r 1 0 := by
  simp [St.cr0, St.u1, St.t1, Nat.choose]; try ring
theorem k01r11 (v : St A) : (v.child 2 0 1).r 1 1 = v.p 1 0 + 2 * v.p 1 1 + 2 * v.p 2 0 + 4 * v.p 2 1 + 2 * v.r 1 0 + 4 * v.r 1 1 := by
  simp [St.cr1, St.u1, St.t1, Nat.choose]; try ring
theorem k01r12 (v : St A) : (v.child 2 0 1).r 1 2 = 3 * v.p 1 1 + 4 * v.p 1 2 + 6 * v.p 2 1 + 8 * v.p 2 2 + 6 * v.r 1 1 + 8 * v.r 1 2 := by
  simp [St.cr2, St.u1, St.t1, Nat.choose]; try ring
theorem k01r20 (v : St A) : (v.child 2 0 1).r 2 0 = 3 * v.p 2 0 + 4 * v.p 3 0 + v.r 1 0 + 4 * v.r 2 0 := by
  simp [St.cr0, St.u2, St.t2, Nat.choose]; try ring
theorem k01r21 (v : St A) : (v.child 2 0 1).r 2 1 = 3 * v.p 2 0 + 6 * v.p 2 1 + 4 * v.p 3 0 + 8 * v.p 3 1 + v.r 1 0 + 2 * v.r 1 1 + 4 * v.r 2 0 + 8 * v.r 2 1 := by
  simp [St.cr1, St.u2, St.t2, Nat.choose]; try ring
theorem k01r22 (v : St A) : (v.child 2 0 1).r 2 2 = 9 * v.p 2 1 + 12 * v.p 2 2 + 12 * v.p 3 1 + 16 * v.p 3 2 + 3 * v.r 1 1 + 4 * v.r 1 2 + 12 * v.r 2 1 + 16 * v.r 2 2 := by
  simp [St.cr2, St.u2, St.t2, Nat.choose]; try ring
theorem k10p00 (v : St A) : (v.child 2 1 0).p 0 0 = v.p 0 0 + v.p 0 1 + v.p 1 1 + v.r 0 1 := by
  simp [St.cp0, St.u0, St.t0, Nat.choose]; try ring
theorem k10p01 (v : St A) : (v.child 2 1 0).p 0 1 = 3 * v.p 0 1 + 2 * v.p 0 2 + v.p 1 1 + 2 * v.p 1 2 + v.r 0 1 + 2 * v.r 0 2 := by
  simp [St.cp1, St.u0, St.t0, Nat.choose]; try ring
theorem k10p02 (v : St A) : (v.child 2 1 0).p 0 2 = v.p 0 1 + 7 * v.p 0 2 + 4 * v.p 0 3 + 3 * v.p 1 2 + 4 * v.p 1 3 + 3 * v.r 0 2 + 4 * v.r 0 3 := by
  simp [St.cp2, St.u0, St.t0, Nat.choose]; try ring
theorem k10p10 (v : St A) : (v.child 2 1 0).p 1 0 = v.p 0 0 + 2 * v.p 1 0 + 2 * v.p 1 1 + 2 * v.p 2 1 + v.r 0 1 + 2 * v.r 1 1 := by
  simp [St.cp0, St.u1, St.t1, Nat.choose]; try ring
theorem k10p11 (v : St A) : (v.child 2 1 0).p 1 1 = 2 * v.p 0 1 + 6 * v.p 1 1 + 4 * v.p 1 2 + 2 * v.p 2 1 + 4 * v.p 2 2 + v.r 0 1 + 2 * v.r 0 2 + 2 * v.r 1 1 + 4 * v.r 1 2 := by
  simp [St.cp1, St.u1, St.t1, Nat.choose]; try ring
theorem k10p12 (v : St A) : (v.child 2 1 0).p 1 2 = v.p 0 1 + 4 * v.p 0 2 + 2 * v.p 1 1 + 14 * v.p 1 2 + 8 * v.p 1 3 + 6 * v.p 2 2 + 8 * v.p 2 3 + 3 * v.r 0 2 + 4 * v.r 0 3 + 6 * v.r 1 2 + 8 * v.r 1 3 := by
  simp [St.cp2, St.u1, St.t1, Nat.choose]; try ring
theorem k10p20 (v : St A) : (v.child 2 1 0).p 2 0 = 3 * v.p 1 0 + v.p 1 1 + 4 * v.p 2 0 + 5 * v.p 2 1 + 4 * v.p 3 1 + 3 * v.r 1 1 + 4 * v.r 2 1 := by
  simp [St.cp0, St.u2, St.t2, Nat.choose]; try ring
theorem k10p21 (v : St A) : (v.child 2 1 0).p 2 1 = 7 * v.p 1 1 + 2 * v.p 1 2 + 13 * v.p 2 1 + 10 * v.p 2 2 + 4 * v.p 3 1 + 8 * v.p 3 2 + 3 * v.r 1 1 + 6 * v.r 1 2 + 4 * v.r 2 1 + 8 * v.r 2 2 := by
  simp [St.cp1, St.u2, St.t2, Nat.choose]; try ring
theorem k10p22 (v : St A) : (v.child 2 1 0).p 2 2 = 3 * v.p 1 1 + 15 * v.p 1 2 + 4 * v.p 1 3 + 4 * v.p 2 1 + 31 * v.p 2 2 + 20 * v.p 2 3 + 12 * v.p 3 2 + 16 * v.p 3 3 + 9 * v.r 1 2 + 12 * v.r 1 3 + 12 * v.r 2 2 + 16 * v.r 2 3 := by
  simp [St.cp2, St.u2, St.t2, Nat.choose]; try ring
theorem k10r00 (v : St A) : (v.child 2 1 0).r 0 0 = v.p 0 0 + v.p 1 0 + v.r 0 0 := by
  simp [St.cr0, St.u0, St.t0, Nat.choose]; try ring
theorem k10r01 (v : St A) : (v.child 2 1 0).r 0 1 = 2 * v.p 0 1 + 2 * v.p 1 1 + 2 * v.r 0 1 := by
  simp [St.cr1, St.u0, St.t0, Nat.choose]; try ring
theorem k10r02 (v : St A) : (v.child 2 1 0).r 0 2 = v.p 0 1 + 4 * v.p 0 2 + v.p 1 1 + 4 * v.p 1 2 + v.r 0 1 + 4 * v.r 0 2 := by
  simp [St.cr2, St.u0, St.t0, Nat.choose]; try ring
theorem k10r10 (v : St A) : (v.child 2 1 0).r 1 0 = 2 * v.p 1 0 + 2 * v.p 2 0 + v.r 0 0 + 2 * v.r 1 0 := by
  simp [St.cr0, St.u1, St.t1, Nat.choose]; try ring
theorem k10r11 (v : St A) : (v.child 2 1 0).r 1 1 = 4 * v.p 1 1 + 4 * v.p 2 1 + 2 * v.r 0 1 + 4 * v.r 1 1 := by
  simp [St.cr1, St.u1, St.t1, Nat.choose]; try ring
theorem k10r12 (v : St A) : (v.child 2 1 0).r 1 2 = 2 * v.p 1 1 + 8 * v.p 1 2 + 2 * v.p 2 1 + 8 * v.p 2 2 + v.r 0 1 + 4 * v.r 0 2 + 2 * v.r 1 1 + 8 * v.r 1 2 := by
  simp [St.cr2, St.u1, St.t1, Nat.choose]; try ring
theorem k10r20 (v : St A) : (v.child 2 1 0).r 2 0 = v.p 1 0 + 5 * v.p 2 0 + 4 * v.p 3 0 + 3 * v.r 1 0 + 4 * v.r 2 0 := by
  simp [St.cr0, St.u2, St.t2, Nat.choose]; try ring
theorem k10r21 (v : St A) : (v.child 2 1 0).r 2 1 = 2 * v.p 1 1 + 10 * v.p 2 1 + 8 * v.p 3 1 + 6 * v.r 1 1 + 8 * v.r 2 1 := by
  simp [St.cr1, St.u2, St.t2, Nat.choose]; try ring
theorem k10r22 (v : St A) : (v.child 2 1 0).r 2 2 = v.p 1 1 + 4 * v.p 1 2 + 5 * v.p 2 1 + 20 * v.p 2 2 + 4 * v.p 3 1 + 16 * v.p 3 2 + 3 * v.r 1 1 + 12 * v.r 1 2 + 4 * v.r 2 1 + 16 * v.r 2 2 := by
  simp [St.cr2, St.u2, St.t2, Nat.choose]; try ring
theorem k11p00 (v : St A) : (v.child 2 1 1).p 0 0 = 2 * v.p 0 0 + v.p 0 1 + v.p 1 0 + v.p 1 1 + v.r 0 0 + v.r 0 1 := by
  simp [St.cp0, St.u0, St.t0, Nat.choose]; try ring
theorem k11p01 (v : St A) : (v.child 2 1 1).p 0 1 = v.p 0 0 + 4 * v.p 0 1 + 2 * v.p 0 2 + 2 * v.p 1 1 + 2 * v.p 1 2 + 2 * v.r 0 1 + 2 * v.r 0 2 := by
  simp [St.cp1, St.u0, St.t0, Nat.choose]; try ring
theorem k11p02 (v : St A) : (v.child 2 1 1).p 0 2 = 4 * v.p 0 1 + 9 * v.p 0 2 + 4 * v.p 0 3 + v.p 1 1 + 5 * v.p 1 2 + 4 * v.p 1 3 + v.r 0 1 + 5 * v.r 0 2 + 4 * v.r 0 3 := by
  simp [St.cp2, St.u0, St.t0, Nat.choose]; try ring
theorem k11p10 (v : St A) : (v.child 2 1 1).p 1 0 = v.p 0 0 + 4 * v.p 1 0 + 2 * v.p 1 1 + 2 * v.p 2 0 + 2 * v.p 2 1 + v.r 0 0 + v.r 0 1 + 2 * v.r 1 0 + 2 * v.r 1 1 := by
  simp [St.cp0, St.u1, St.t1, Nat.choose]; try ring
theorem k11p11 (v : St A) : (v.child 2 1 1).p 1 1 = v.p 0 0 + 2 * v.p 0 1 + 2 * v.p 1 0 + 8 * v.p 1 1 + 4 * v.p 1 2 + 4 * v.p 2 1 + 4 * v.p 2 2 + 2 * v.r 0 1 + 2 * v.r 0 2 + 4 * v.r 1 1 + 4 * v.r 1 2 := by
  simp [St.cp1, St.u1, St.t1, Nat.choose]; try ring
theorem k11p12 (v : St A) : (v.child 2 1 1).p 1 2 = 3 * v.p 0 1 + 4 * v.p 0 2 + 8 * v.p 1 1 + 18 * v.p 1 2 + 8 * v.p 1 3 + 2 * v.p 2 1 + 10 * v.p 2 2 + 8 * v.p 2 3 + v.r 0 1 + 5 * v.r 0 2 + 4 * v.r 0 3 + 2 * v.r 1 1 + 10 * v.r 1 2 + 8 * v.r 1 3 := by
  simp [St.cp2, St.u1, St.t1, Nat.choose]; try ring
theorem k11p20 (v : St A) : (v.child 2 1 1).p 2 0 = 4 * v.p 1 0 + v.p 1 1 + 9 * v.p 2 0 + 5 * v.p 2 1 + 4 * v.p 3 0 + 4 * v.p 3 1 + 3 * v.r 1 0 + 3 * v.r 1 1 + 4 * v.r 2 0 + 4 * v.r 2 1 := by
  simp [St.cp0, St.u2, St.t2, Nat.choose]; try ring
theorem k11p21 (v : St A) : (v.child 2 1 1).p 2 1 = 3 * v.p 1 0 + 8 * v.p 1 1 + 2 * v.p 1 2 + 4 * v.p 2 0 + 18 * v.p 2 1 + 10 * v.p 2 2 + 8 * v.p 3 1 + 8 * v.p 3 2 + 6 * v.r 1 1 + 6 * v.r 1 2 + 8 * v.r 2 1 + 8 * v.r 2 2 := by
  simp [St.cp1, St.u2, St.t2, Nat.choose]; try ring
theorem k11p22 (v : St A) : (v.child 2 1 1).p 2 2 = 10 * v.p 1 1 + 17 * v.p 1 2 + 4 * v.p 1 3 + 17 * v.p 2 1 + 41 * v.p 2 2 + 20 * v.p 2 3 + 4 * v.p 3 1 + 20 * v.p 3 2 + 16 * v.p 3 3 + 3 * v.r 1 1 + 15 * v.r 1 2 + 12 * v.r 1 3 + 4 * v.r 2 1 + 20 * v.r 2 2 + 16 * v.r 2 3 := by
  simp [St.cp2, St.u2, St.t2, Nat.choose]; try ring
theorem k11r00 (v : St A) : (v.child 2 1 1).r 0 0 = v.p 0 0 + v.p 1 0 + v.r 0 0 := by
  simp [St.cr0, St.u0, St.t0, Nat.choose]; try ring
theorem k11r01 (v : St A) : (v.child 2 1 1).r 0 1 = v.p 0 0 + 2 * v.p 0 1 + v.p 1 0 + 2 * v.p 1 1 + v.r 0 0 + 2 * v.r 0 1 := by
  simp [St.cr1, St.u0, St.t0, Nat.choose]; try ring
theorem k11r02 (v : St A) : (v.child 2 1 1).r 0 2 = 3 * v.p 0 1 + 4 * v.p 0 2 + 3 * v.p 1 1 + 4 * v.p 1 2 + 3 * v.r 0 1 + 4 * v.r 0 2 := by
  simp [St.cr2, St.u0, St.t0, Nat.choose]; try ring
theorem k11r10 (v : St A) : (v.child 2 1 1).r 1 0 = 2 * v.p 1 0 + 2 * v.p 2 0 + v.r 0 0 + 2 * v.r 1 0 := by
  simp [St.cr0, St.u1, St.t1, Nat.choose]; try ring
theorem k11r11 (v : St A) : (v.child 2 1 1).r 1 1 = 2 * v.p 1 0 + 4 * v.p 1 1 + 2 * v.p 2 0 + 4 * v.p 2 1 + v.r 0 0 + 2 * v.r 0 1 + 2 * v.r 1 0 + 4 * v.r 1 1 := by
  simp [St.cr1, St.u1, St.t1, Nat.choose]; try ring
theorem k11r12 (v : St A) : (v.child 2 1 1).r 1 2 = 6 * v.p 1 1 + 8 * v.p 1 2 + 6 * v.p 2 1 + 8 * v.p 2 2 + 3 * v.r 0 1 + 4 * v.r 0 2 + 6 * v.r 1 1 + 8 * v.r 1 2 := by
  simp [St.cr2, St.u1, St.t1, Nat.choose]; try ring
theorem k11r20 (v : St A) : (v.child 2 1 1).r 2 0 = v.p 1 0 + 5 * v.p 2 0 + 4 * v.p 3 0 + 3 * v.r 1 0 + 4 * v.r 2 0 := by
  simp [St.cr0, St.u2, St.t2, Nat.choose]; try ring
theorem k11r21 (v : St A) : (v.child 2 1 1).r 2 1 = v.p 1 0 + 2 * v.p 1 1 + 5 * v.p 2 0 + 10 * v.p 2 1 + 4 * v.p 3 0 + 8 * v.p 3 1 + 3 * v.r 1 0 + 6 * v.r 1 1 + 4 * v.r 2 0 + 8 * v.r 2 1 := by
  simp [St.cr1, St.u2, St.t2, Nat.choose]; try ring
theorem k11r22 (v : St A) : (v.child 2 1 1).r 2 2 = 3 * v.p 1 1 + 4 * v.p 1 2 + 15 * v.p 2 1 + 20 * v.p 2 2 + 12 * v.p 3 1 + 16 * v.p 3 2 + 9 * v.r 1 1 + 12 * v.r 1 2 + 12 * v.r 2 1 + 16 * v.r 2 2 := by
  simp [St.cr2, St.u2, St.t2, Nat.choose]; try ring

/-- No line is drawn in the cell at the next level: `P = T₀ = 0`. -/
structure Q0 (v : St A) : Prop where
  h1 : v.p 0 0 = 0
  h2 : v.p 1 0 + v.r 0 0 = 0

/-- First consequences at the cell itself. -/
structure K0a (v : St A) : Prop where
  h1 : v.p 0 0 = 0
  h2 : v.p 1 0 + v.r 0 0 = 0
  p01 : v.p 0 1 = 0
  r01 : v.p 1 1 + v.r 0 1 = 0
  p20 : 2 * v.p 2 0 - v.r 0 0 + 2 * v.r 1 0 = 0
  p21 : 2 * v.p 2 1 - 2 * v.r 0 0 - v.r 0 1 + 2 * v.r 1 1 = 0

/-- All that is needed at a cell whose inside is white. -/
structure K0 (v : St A) : Prop where
  h1 : v.p 0 0 = 0
  h2 : v.p 1 0 + v.r 0 0 = 0
  p01 : v.p 0 1 = 0
  r01 : v.p 1 1 + v.r 0 1 = 0
  p20 : 2 * v.p 2 0 - v.r 0 0 + 2 * v.r 1 0 = 0
  p21 : 2 * v.p 2 1 - 2 * v.r 0 0 - v.r 0 1 + 2 * v.r 1 1 = 0
  p02 : 2 * v.p 0 2 = 0
  r02 : 2 * v.p 1 2 + 2 * v.r 0 2 = 0
  p22 : 4 * v.p 2 2 + 2 * v.r 0 0 - 4 * v.r 0 1 - 2 * v.r 0 2 + 4 * v.r 1 2 = 0

theorem k0a {v : St A} (h : Q0 v) (hc : ∀ e < 2, ∀ f < 2, Q0 (v.child 2 e f)) : K0a v := by
  obtain ⟨h1, h2⟩ := h
  have h1_00 := (hc 0 (by omega) 0 (by omega)).h1
  rw [k00p00] at h1_00
  have h1_10 := (hc 1 (by omega) 0 (by omega)).h1
  rw [k10p00] at h1_10
  have p01 : v.p 0 1 = 0 := by linear_combination -h1_00 + h1_10
  have r01 : v.p 1 1 + v.r 0 1 = 0 := by linear_combination -h1 + h1_00
  have h2_00 := (hc 0 (by omega) 0 (by omega)).h2
  rw [k00p10, k00r00] at h2_00
  have h2_01 := (hc 0 (by omega) 1 (by omega)).h2
  rw [k01p10, k01r00] at h2_01
  have p20 : 2 * v.p 2 0 - v.r 0 0 + 2 * v.r 1 0 = 0 := by linear_combination -h2 - h2_00 + h2_01
  have h1_01 := (hc 0 (by omega) 1 (by omega)).h1
  rw [k01p00] at h1_01
  have h2_10 := (hc 1 (by omega) 0 (by omega)).h2
  rw [k10p10, k10r00] at h2_10
  have p21 : 2 * v.p 2 1 - 2 * v.r 0 0 - v.r 0 1 + 2 * v.r 1 1 = 0 := by linear_combination -h2 - 2 * h1_01 + h2_10
  exact ⟨h1, h2, p01, r01, p20, p21⟩

theorem k0 {v : St A} (h : K0a v) (hc : ∀ e < 2, ∀ f < 2, K0a (v.child 2 e f)) : K0 v := by
  obtain ⟨h1, h2, p01, r01, p20, p21⟩ := h
  have p01_00 := (hc 0 (by omega) 0 (by omega)).p01
  rw [k00p01] at p01_00
  have p01_10 := (hc 1 (by omega) 0 (by omega)).p01
  rw [k10p01] at p01_10
  have p02 : 2 * v.p 0 2 = 0 := by linear_combination -p01 - p01_00 + p01_10
  have r02 : 2 * v.p 1 2 + 2 * v.r 0 2 = 0 := by linear_combination -2 * p01 - r01 + p01_00
  have r01_00 := (hc 0 (by omega) 0 (by omega)).r01
  rw [k00p11, k00r01] at r01_00
  have p22 : 4 * v.p 2 2 + 2 * v.r 0 0 - 4 * v.r 0 1 - 2 * v.r 0 2 + 4 * v.r 1 2 = 0 := by linear_combination -7 * r01 - p21 - r02 + r01_00
  exact ⟨h1, h2, p01, r01, p20, p21, p02, r02, p22⟩

theorem down1 {v : St A} (h : K0 v) : ∀ e < 2, ∀ f < 2, (v.child 2 e f).r 0 0 = 0 ∧ (v.child 2 e f).r 1 0 = 0 ∧ (v.child 2 e f).r 0 1 = 0 ∧ (v.child 2 e f).r 0 2 = 0 := by
  obtain ⟨h1, h2, p01, r01, p20, p21, p02, r02, p22⟩ := h
  intro e he f hf
  interval_cases e <;> interval_cases f
  · exact ⟨(by rw [k00r00]; linear_combination h2), (by rw [k00r10]; linear_combination h2 + p20), (by rw [k00r01]; linear_combination 2 * r01), (by rw [k00r02]; linear_combination r01 + 2 * r02)⟩
  · exact ⟨(by rw [k01r00]; linear_combination h2), (by rw [k01r10]; linear_combination h2 + p20), (by rw [k01r01]; linear_combination h2 + 2 * r01), (by rw [k01r02]; linear_combination 3 * r01 + 2 * r02)⟩
  · exact ⟨(by rw [k10r00]; linear_combination h1 + h2), (by rw [k10r10]; linear_combination 2 * h2 + p20), (by rw [k10r01]; linear_combination 2 * p01 + 2 * r01), (by rw [k10r02]; linear_combination p01 + r01 + 2 * p02 + 2 * r02)⟩
  · exact ⟨(by rw [k11r00]; linear_combination h1 + h2), (by rw [k11r10]; linear_combination 2 * h2 + p20), (by rw [k11r01]; linear_combination h1 + h2 + 2 * p01 + 2 * r01), (by rw [k11r02]; linear_combination 3 * p01 + 3 * r01 + 2 * p02 + 2 * r02)⟩

/-- What holds one level inside. -/
structure K1 (v : St A) : Prop where
  p00 : v.p 0 0 = 0
  r00 : v.r 0 0 = 0
  p10 : v.p 1 0 = 0
  r10 : v.r 1 0 = 0
  p01 : v.p 0 1 = 0
  r01 : v.r 0 1 = 0
  p11 : v.p 1 1 = 0
  r02 : v.r 0 2 = 0
  p02 : 2 * v.p 0 2 = 0
  p12 : 2 * v.p 1 2 = 0
  p20 : 2 * v.p 2 0 = 0
  p21 : 2 * v.p 2 1 + 2 * v.r 1 1 = 0
  p22 : 4 * v.p 2 2 + 4 * v.r 1 2 = 0

theorem k1 {v : St A} (h : K0 v) (h00 : v.r 0 0 = 0) (h10 : v.r 1 0 = 0) (h01 : v.r 0 1 = 0) (h02 : v.r 0 2 = 0) : K1 v := by
  obtain ⟨kh1, kh2, kp01, kr01, kp20, kp21, kp02, kr02, kp22⟩ := h
  exact ⟨(by linear_combination kh1),
    (by linear_combination h00),
    (by linear_combination kh2 - h00),
    (by linear_combination h10),
    (by linear_combination kp01),
    (by linear_combination h01),
    (by linear_combination kr01 - h01),
    (by linear_combination h02),
    (by linear_combination kp02),
    (by linear_combination kr02 - 2 * h02),
    (by linear_combination kp20 + h00 - 2 * h10),
    (by linear_combination kp21 + 2 * h00 + h01),
    (by linear_combination kp22 - 2 * h00 + 4 * h01 + 2 * h02)⟩

theorem down2 {v : St A} (h : K1 v) : ∀ e < 2, ∀ f < 2, (v.child 2 e f).r 1 1 = 0 ∧ (v.child 2 e f).r 1 2 = 0 := by
  obtain ⟨p00, r00, p10, r10, p01, r01, p11, r02, p02, p12, p20, p21, p22⟩ := h
  intro e he f hf
  interval_cases e <;> interval_cases f
  · exact ⟨(by rw [k00r11]; linear_combination 2 * p11 + 2 * p21), (by rw [k00r12]; linear_combination p11 + 2 * p12 + p21 + 2 * p22)⟩
  · exact ⟨(by rw [k01r11]; linear_combination p10 + 2 * r10 + 2 * p11 + p20 + 2 * p21), (by rw [k01r12]; linear_combination 3 * p11 + 2 * p12 + 3 * p21 + 2 * p22)⟩
  · exact ⟨(by rw [k10r11]; linear_combination 2 * r01 + 4 * p11 + 2 * p21), (by rw [k10r12]; linear_combination r01 + 2 * p11 + 4 * r02 + 4 * p12 + p21 + 2 * p22)⟩
  · exact ⟨(by rw [k11r11]; linear_combination r00 + 2 * p10 + 2 * r10 + 2 * r01 + 4 * p11 + p20 + 2 * p21), (by rw [k11r12]; linear_combination 3 * r01 + 6 * p11 + 4 * r02 + 4 * p12 + 3 * p21 + 2 * p22)⟩

/-- What holds two levels inside. -/
structure K2 (v : St A) : Prop where
  p00 : v.p 0 0 = 0
  r00 : v.r 0 0 = 0
  p10 : v.p 1 0 = 0
  r10 : v.r 1 0 = 0
  p01 : v.p 0 1 = 0
  r01 : v.r 0 1 = 0
  p11 : v.p 1 1 = 0
  r02 : v.r 0 2 = 0
  p02 : 2 * v.p 0 2 = 0
  p12 : 2 * v.p 1 2 = 0
  p20 : 2 * v.p 2 0 = 0
  r11 : v.r 1 1 = 0
  r12 : v.r 1 2 = 0
  p21 : 2 * v.p 2 1 = 0
  p22 : 4 * v.p 2 2 = 0

theorem k2 {v : St A} (h : K1 v) (h11 : v.r 1 1 = 0) (h12 : v.r 1 2 = 0) : K2 v := by
  obtain ⟨kp00, kr00, kp10, kr10, kp01, kr01, kp11, kr02, kp02, kp12, kp20, kp21, kp22⟩ := h
  exact ⟨(by linear_combination kp00),
    (by linear_combination kr00),
    (by linear_combination kp10),
    (by linear_combination kr10),
    (by linear_combination kp01),
    (by linear_combination kr01),
    (by linear_combination kp11),
    (by linear_combination kr02),
    (by linear_combination kp02),
    (by linear_combination kp12),
    (by linear_combination kp20),
    (by linear_combination h11),
    (by linear_combination h12),
    (by linear_combination kp21 - 2 * h11),
    (by linear_combination kp22 - 4 * h12)⟩

theorem down3 {v : St A} (h : K2 v) (hc : ∀ e < 2, ∀ f < 2, K2 (v.child 2 e f)) : ∀ e < 2, ∀ f < 2, 2 * (v.child 2 e f).r 2 0 = 0 ∧ 2 * (v.child 2 e f).r 2 1 = 0 ∧ 2 * (v.child 2 e f).r 2 2 = 0 := by
  obtain ⟨p00, r00, p10, r10, p01, r01, p11, r02, p02, p12, p20, r11, r12, p21, p22⟩ := h
  have p20_00 := (hc 0 (by omega) 0 (by omega)).p20
  rw [k00p20] at p20_00
  have p20_01 := (hc 0 (by omega) 1 (by omega)).p20
  rw [k01p20] at p20_01
  have p10_00 := (hc 0 (by omega) 0 (by omega)).p10
  rw [k00p10] at p10_00
  have p10_01 := (hc 0 (by omega) 1 (by omega)).p10
  rw [k01p10] at p10_01
  have r11_01 := (hc 0 (by omega) 1 (by omega)).r11
  rw [k01r11] at r11_01
  have p11_00 := (hc 0 (by omega) 0 (by omega)).p11
  rw [k00p11] at p11_00
  have r12_00 := (hc 0 (by omega) 0 (by omega)).r12
  rw [k00r12] at r12_00
  have p21_00 := (hc 0 (by omega) 0 (by omega)).p21
  rw [k00p21] at p21_00
  have p11_01 := (hc 0 (by omega) 1 (by omega)).p11
  rw [k01p11] at p11_01
  have r12_01 := (hc 0 (by omega) 1 (by omega)).r12
  rw [k01r12] at r12_01
  have p21_01 := (hc 0 (by omega) 1 (by omega)).p21
  rw [k01p21] at p21_01
  have p20_10 := (hc 1 (by omega) 0 (by omega)).p20
  rw [k10p20] at p20_10
  have p20_11 := (hc 1 (by omega) 1 (by omega)).p20
  rw [k11p20] at p20_11
  have r11_00 := (hc 0 (by omega) 0 (by omega)).r11
  rw [k00r11] at r11_00
  intro e he f hf
  interval_cases e <;> interval_cases f
  · exact ⟨(by rw [k00r20]; linear_combination -p20_00 + p20_01), (by rw [k00r21]; linear_combination -8 * p20 - p10_00 + 2 * p20_00 - p10_01 + r11_01), (by rw [k00r22]; linear_combination 4 * p20 - 16 * p21 + p10_00 - 2 * p11_00 - p20_00 + r12_00 + 2 * p21_00)⟩
  · exact ⟨(by rw [k01r20]; linear_combination -p20_00 + p20_01), (by rw [k01r21]; linear_combination -8 * p20 - p10_00 + p20_00 - p10_01 + p20_01 + r11_01), (by rw [k01r22]; linear_combination -4 * p20 - 16 * p21 - p11_00 + p21_00 - p11_01 + r12_01 + p21_01)⟩
  · exact ⟨(by rw [k10r20]; linear_combination -p20_10 + p20_11), (by rw [k10r21]; linear_combination -8 * p20 + 2 * p20_00 + r11_00 - 2 * p10_01 + 2 * r11_01), (by rw [k10r22]; linear_combination 4 * p20 - 16 * p21 + p10_00 - 2 * p11_00 - p20_00 + 3 * r12_00 + 2 * p21_00)⟩
  · exact ⟨(by rw [k11r20]; linear_combination -p20_10 + p20_11), (by rw [k11r21]; linear_combination -8 * p20 - p10_00 + p20_00 - p10_01 + p20_01 + 3 * r11_01), (by rw [k11r22]; linear_combination -4 * p20 - 16 * p21 - p11_00 + p21_00 - p11_01 + 3 * r12_01 + p21_01)⟩

/-- The functional whose power of `2` decides the fate. -/
def c (v : St A) : A := 2 * v.p 1 1 + v.p 1 2 + v.p 2 1 + v.p 2 2 + 3 * v.r 1 1 + 3 * v.r 1 2

/-- `c` goes to `± c`, and `z = X²Y²P` of the last part is `c`. -/
structure Law (v : St A) : Prop where
  h00 : c (v.child 2 0 0) = c v
  h01 : c (v.child 2 0 1) = -c v
  h10 : c (v.child 2 1 0) = -c v
  h11 : c (v.child 2 1 1) = c v
  z11 : (v.child 2 1 1).p 2 2 = c v

/-- Four times every sum `X^a Y^c` with `a, c ≤ N` vanishes. -/
def Four (N : ℕ) (v : St A) : Prop := ∀ a ≤ N, ∀ i ≤ N, 4 * v.p a i = 0 ∧ 4 * v.r a i = 0

/-- The law one level inside, if four times the sums of order at most `3` vanish. -/
theorem law1 {v : St A} (h : K1 v) (h4 : Four 3 v) : Law v := by
  obtain ⟨kp00, kr00, kp10, kr10, kp01, kr01, kp11, kr02, kp02, kp12, kp20, kp21, kp22⟩ := h
  exact ⟨(by rw [c, c, k00p11, k00p12, k00p21, k00p22, k00r11, k00r12]; linear_combination 2 * kp11 + kp12 + 10 * kp22 + 5 * (h4 1 (by omega) 1 (by omega)).1 + 7 * (h4 1 (by omega) 2 (by omega)).1 + (h4 1 (by omega) 3 (by omega)).1 + 9 * (h4 2 (by omega) 1 (by omega)).1 + 7 * (h4 2 (by omega) 2 (by omega)).1 + 5 * (h4 2 (by omega) 3 (by omega)).1 + (h4 3 (by omega) 1 (by omega)).1 + 5 * (h4 3 (by omega) 2 (by omega)).1 + 4 * (h4 3 (by omega) 3 (by omega)).1 + 5 * (h4 1 (by omega) 1 (by omega)).2 + 3 * (h4 1 (by omega) 3 (by omega)).2 + (h4 2 (by omega) 1 (by omega)).2 + 5 * (h4 2 (by omega) 2 (by omega)).2 + 4 * (h4 2 (by omega) 3 (by omega)).2),
    (by rw [c, c, k01p11, k01p12, k01p21, k01p22, k01r11, k01r12]; linear_combination 2 * kr10 + kp11 + kp12 + kp20 + kp21 + 13 * kp22 + 2 * (h4 1 (by omega) 0 (by omega)).1 + 10 * (h4 1 (by omega) 1 (by omega)).1 + 8 * (h4 1 (by omega) 2 (by omega)).1 + (h4 1 (by omega) 3 (by omega)).1 + 2 * (h4 2 (by omega) 0 (by omega)).1 + 17 * (h4 2 (by omega) 1 (by omega)).1 + 7 * (h4 2 (by omega) 2 (by omega)).1 + 5 * (h4 2 (by omega) 3 (by omega)).1 + 3 * (h4 3 (by omega) 1 (by omega)).1 + 7 * (h4 3 (by omega) 2 (by omega)).1 + 4 * (h4 3 (by omega) 3 (by omega)).1 + (h4 1 (by omega) 0 (by omega)).2 + 11 * (h4 1 (by omega) 1 (by omega)).2 + 3 * (h4 1 (by omega) 3 (by omega)).2 + 3 * (h4 2 (by omega) 1 (by omega)).2 + 7 * (h4 2 (by omega) 2 (by omega)).2 + 4 * (h4 2 (by omega) 3 (by omega)).2),
    (by rw [c, c, k10p11, k10p12, k10p21, k10p22, k10r11, k10r12]; linear_combination kp01 - kr01 - kr02 + 14 * kp22 + (h4 0 (by omega) 1 (by omega)).1 + (h4 0 (by omega) 2 (by omega)).1 + 11 * (h4 1 (by omega) 1 (by omega)).1 + 16 * (h4 1 (by omega) 2 (by omega)).1 + 3 * (h4 1 (by omega) 3 (by omega)).1 + 10 * (h4 2 (by omega) 1 (by omega)).1 + 6 * (h4 2 (by omega) 2 (by omega)).1 + 7 * (h4 2 (by omega) 3 (by omega)).1 + (h4 3 (by omega) 1 (by omega)).1 + 5 * (h4 3 (by omega) 2 (by omega)).1 + 4 * (h4 3 (by omega) 3 (by omega)).1 + 3 * (h4 0 (by omega) 1 (by omega)).2 + 5 * (h4 0 (by omega) 2 (by omega)).2 + (h4 0 (by omega) 3 (by omega)).2 + 7 * (h4 1 (by omega) 1 (by omega)).2 + 5 * (h4 1 (by omega) 3 (by omega)).2 + (h4 2 (by omega) 1 (by omega)).2 + 5 * (h4 2 (by omega) 2 (by omega)).2 + 4 * (h4 2 (by omega) 3 (by omega)).2),
    (by rw [c, c, k11p11, k11p12, k11p21, k11p22, k11r11, k11r12]; linear_combination 2 * kp00 - kr00 + kp10 + 2 * kr10 - kp01 + 2 * kp11 + kr02 + kp20 + 23 * kp21 + 15 * kp22 + 2 * (h4 0 (by omega) 1 (by omega)).1 + (h4 0 (by omega) 2 (by omega)).1 + 3 * (h4 1 (by omega) 0 (by omega)).1 + 17 * (h4 1 (by omega) 1 (by omega)).1 + 17 * (h4 1 (by omega) 2 (by omega)).1 + 3 * (h4 1 (by omega) 3 (by omega)).1 + 2 * (h4 2 (by omega) 0 (by omega)).1 + 7 * (h4 2 (by omega) 1 (by omega)).1 + 8 * (h4 2 (by omega) 2 (by omega)).1 + 7 * (h4 2 (by omega) 3 (by omega)).1 + 3 * (h4 3 (by omega) 1 (by omega)).1 + 7 * (h4 3 (by omega) 2 (by omega)).1 + 4 * (h4 3 (by omega) 3 (by omega)).1 + (h4 0 (by omega) 0 (by omega)).2 + 5 * (h4 0 (by omega) 1 (by omega)).2 + 5 * (h4 0 (by omega) 2 (by omega)).2 + (h4 0 (by omega) 3 (by omega)).2 + (h4 1 (by omega) 0 (by omega)).2 + 5 * (h4 1 (by omega) 3 (by omega)).2 + 3 * (h4 2 (by omega) 1 (by omega)).2 + 7 * (h4 2 (by omega) 2 (by omega)).2 + 4 * (h4 2 (by omega) 3 (by omega)).2),
    (by rw [c, k11p22]; linear_combination 3 * kp22 + 2 * (h4 1 (by omega) 1 (by omega)).1 + 4 * (h4 1 (by omega) 2 (by omega)).1 + (h4 1 (by omega) 3 (by omega)).1 + 4 * (h4 2 (by omega) 1 (by omega)).1 + 7 * (h4 2 (by omega) 2 (by omega)).1 + 5 * (h4 2 (by omega) 3 (by omega)).1 + (h4 3 (by omega) 1 (by omega)).1 + 5 * (h4 3 (by omega) 2 (by omega)).1 + 4 * (h4 3 (by omega) 3 (by omega)).1 + 3 * (h4 1 (by omega) 3 (by omega)).2 + (h4 2 (by omega) 1 (by omega)).2 + 5 * (h4 2 (by omega) 2 (by omega)).2 + 4 * (h4 2 (by omega) 3 (by omega)).2)⟩

/-- What holds already at the outermost cells of a bubble on the blank page. -/
structure B0 (v : St A) : Prop where
  p00 : v.p 0 0 = 0
  p01 : v.p 0 1 = 0
  p10 : v.p 1 0 = 0
  p11 : v.p 1 1 = 0
  r00 : v.r 0 0 = 0
  r01 : v.r 0 1 = 0
  r02 : v.r 0 2 = 0
  r1 : v.r 1 1 + v.r 1 2 = 0
  p02 : 2 * v.p 0 2 = 0
  p12 : 2 * v.p 1 2 = 0
  p20 : 2 * v.p 2 0 + 2 * v.r 1 0 = 0
  p21 : 2 * v.p 2 1 + 2 * v.r 1 1 = 0
/-- The law at those cells. -/
theorem law0 {v : St A} (h : B0 v) (h4 : Four 3 v) : Law v := by
  obtain ⟨kp00, kp01, kp10, kp11, kr00, kr01, kr02, kr1, kp02, kp12, kp20, kp21⟩ := h
  exact ⟨(by rw [c, c, k00p11, k00p12, k00p21, k00p22, k00r11, k00r12]; linear_combination 2 * kp11 + kp12 + 10 * kp21 + 5 * (h4 1 (by omega) 1 (by omega)).1 + 7 * (h4 1 (by omega) 2 (by omega)).1 + (h4 1 (by omega) 3 (by omega)).1 + 4 * (h4 2 (by omega) 1 (by omega)).1 + 17 * (h4 2 (by omega) 2 (by omega)).1 + 5 * (h4 2 (by omega) 3 (by omega)).1 + (h4 3 (by omega) 1 (by omega)).1 + 5 * (h4 3 (by omega) 2 (by omega)).1 + 4 * (h4 3 (by omega) 3 (by omega)).1 + 10 * (h4 1 (by omega) 2 (by omega)).2 + 3 * (h4 1 (by omega) 3 (by omega)).2 + (h4 2 (by omega) 1 (by omega)).2 + 5 * (h4 2 (by omega) 2 (by omega)).2 + 4 * (h4 2 (by omega) 3 (by omega)).2),
    (by rw [c, c, k01p11, k01p12, k01p21, k01p22, k01r11, k01r12]; linear_combination kp11 + kp12 + 3 * kp20 + 23 * kp21 + 2 * (h4 1 (by omega) 0 (by omega)).1 + 10 * (h4 1 (by omega) 1 (by omega)).1 + 8 * (h4 1 (by omega) 2 (by omega)).1 + (h4 1 (by omega) 3 (by omega)).1 + (h4 2 (by omega) 0 (by omega)).1 + 6 * (h4 2 (by omega) 1 (by omega)).1 + 20 * (h4 2 (by omega) 2 (by omega)).1 + 5 * (h4 2 (by omega) 3 (by omega)).1 + 3 * (h4 3 (by omega) 1 (by omega)).1 + 7 * (h4 3 (by omega) 2 (by omega)).1 + 4 * (h4 3 (by omega) 3 (by omega)).1 + 13 * (h4 1 (by omega) 2 (by omega)).2 + 3 * (h4 1 (by omega) 3 (by omega)).2 + 3 * (h4 2 (by omega) 1 (by omega)).2 + 7 * (h4 2 (by omega) 2 (by omega)).2 + 4 * (h4 2 (by omega) 3 (by omega)).2),
    (by rw [c, c, k10p11, k10p12, k10p21, k10p22, k10r11, k10r12]; linear_combination kp01 - kr01 - kr02 + 14 * kp21 + (h4 0 (by omega) 1 (by omega)).1 + (h4 0 (by omega) 2 (by omega)).1 + 11 * (h4 1 (by omega) 1 (by omega)).1 + 16 * (h4 1 (by omega) 2 (by omega)).1 + 3 * (h4 1 (by omega) 3 (by omega)).1 + 3 * (h4 2 (by omega) 1 (by omega)).1 + 20 * (h4 2 (by omega) 2 (by omega)).1 + 7 * (h4 2 (by omega) 3 (by omega)).1 + (h4 3 (by omega) 1 (by omega)).1 + 5 * (h4 3 (by omega) 2 (by omega)).1 + 4 * (h4 3 (by omega) 3 (by omega)).1 + 3 * (h4 0 (by omega) 1 (by omega)).2 + 5 * (h4 0 (by omega) 2 (by omega)).2 + (h4 0 (by omega) 3 (by omega)).2 + 14 * (h4 1 (by omega) 2 (by omega)).2 + 5 * (h4 1 (by omega) 3 (by omega)).2 + (h4 2 (by omega) 1 (by omega)).2 + 5 * (h4 2 (by omega) 2 (by omega)).2 + 4 * (h4 2 (by omega) 3 (by omega)).2),
    (by rw [c, c, k11p11, k11p12, k11p21, k11p22, k11r11, k11r12]; linear_combination 2 * kp00 - kp01 + kp10 + 2 * kp11 - kr00 + kr02 + 3 * kp20 + kp21 + 2 * (h4 0 (by omega) 1 (by omega)).1 + (h4 0 (by omega) 2 (by omega)).1 + 3 * (h4 1 (by omega) 0 (by omega)).1 + 17 * (h4 1 (by omega) 1 (by omega)).1 + 17 * (h4 1 (by omega) 2 (by omega)).1 + 3 * (h4 1 (by omega) 3 (by omega)).1 + (h4 2 (by omega) 0 (by omega)).1 + 18 * (h4 2 (by omega) 1 (by omega)).1 + 23 * (h4 2 (by omega) 2 (by omega)).1 + 7 * (h4 2 (by omega) 3 (by omega)).1 + 3 * (h4 3 (by omega) 1 (by omega)).1 + 7 * (h4 3 (by omega) 2 (by omega)).1 + 4 * (h4 3 (by omega) 3 (by omega)).1 + (h4 0 (by omega) 0 (by omega)).2 + 5 * (h4 0 (by omega) 1 (by omega)).2 + 5 * (h4 0 (by omega) 2 (by omega)).2 + (h4 0 (by omega) 3 (by omega)).2 + 11 * (h4 1 (by omega) 1 (by omega)).2 + 15 * (h4 1 (by omega) 2 (by omega)).2 + 5 * (h4 1 (by omega) 3 (by omega)).2 + 3 * (h4 2 (by omega) 1 (by omega)).2 + 7 * (h4 2 (by omega) 2 (by omega)).2 + 4 * (h4 2 (by omega) 3 (by omega)).2),
    (by rw [c, k11p22]; linear_combination 2 * (h4 1 (by omega) 1 (by omega)).1 + 4 * (h4 1 (by omega) 2 (by omega)).1 + (h4 1 (by omega) 3 (by omega)).1 + 4 * (h4 2 (by omega) 1 (by omega)).1 + 10 * (h4 2 (by omega) 2 (by omega)).1 + 5 * (h4 2 (by omega) 3 (by omega)).1 + (h4 3 (by omega) 1 (by omega)).1 + 5 * (h4 3 (by omega) 2 (by omega)).1 + 4 * (h4 3 (by omega) 3 (by omega)).1 + 3 * (h4 1 (by omega) 2 (by omega)).2 + 3 * (h4 1 (by omega) 3 (by omega)).2 + (h4 2 (by omega) 1 (by omega)).2 + 5 * (h4 2 (by omega) 2 (by omega)).2 + 4 * (h4 2 (by omega) 3 (by omega)).2)⟩
end Fate
