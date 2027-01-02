import FragTables
import FragRational
import FateAreas
/-! # The classes of cells of the blank page, and the four solved systems -/
set_option linter.all false
set_option linter.deprecated false
set_option maxRecDepth 100000
namespace Frag
open Conant Finset Fate Filter Topology

def cN (e f a : ℕ) : ℕ := Nat.shiftRight (bif Nat.beq e 0 then bif Nat.beq f 0 then tab00 else tab01 else bif Nat.beq f 0 then tab10 else tab11) (8 * a) % 256
def uN (a : ℕ) : ℕ := Nat.shiftRight tabU (8 * a) % 256
def oN (a b : ℕ) : ℕ := Nat.shiftRight tabO (8 * (N * a + b)) % 256
def gN (a b : ℕ) : ℕ := Nat.shiftRight tabG (8 * (N * a + b)) % 256
def iN (a : ℕ) : ℕ := Nat.shiftRight tabI (16 * a) % 65536
def rN (a : ℕ) : ℕ := Nat.shiftRight tabR (8 * a) % 256
def dN (a : ℕ) : ℕ := Nat.shiftRight tabD (8 * a) % 256

/-- The class of a part. -/
def C (a : Fin N) (d : Dg) : Fin N := ⟨cN d.1 d.2 a % N, Nat.mod_lt _ (by norm_num)⟩
def S (a : Fin N) : Prop := a.val < 2
instance : DecidablePred S := fun a => inferInstanceAs (Decidable (a.val < 2))
def rt : Fin N := ⟨rootN, by decide⟩

/-! ### The checks -/
theorem ok_C : ((List.range N).all fun a => Nat.blt (cN 0 0 a) N && (Nat.blt (cN 0 1 a) N && (Nat.blt (cN 1 0 a) N && Nat.blt (cN 1 1 a) N))) = true := by decide +kernel
theorem ok_S : ∀ a : Fin N, S a → ∀ d, C a d = a := by decide +kernel
theorem ok_R : ∀ a : Fin N, rN a ≤ 3 ∧ (¬ S a → rN (C a (⟨dN a / 2 % 2, Nat.mod_lt _ (by norm_num)⟩, ⟨dN a % 2, Nat.mod_lt _ (by norm_num)⟩)) < rN a) := by decide +kernel
theorem ok_U : ((List.range N).all fun a => Nat.beq (4 * uN a) (uN (cN 0 0 a) + uN (cN 0 1 a) + uN (cN 1 0 a) + uN (cN 1 1 a)) && Nat.ble (uN a) 40) = true := by decide +kernel
theorem ok_O : ((List.range N).all fun a => (List.range N).all fun b => Nat.beq (4 * oN a b)
    (oN (cN 0 0 a) (cN 1 1 b) + oN (cN 0 1 a) (cN 1 0 b) + oN (cN 1 0 a) (cN 0 1 b) + oN (cN 1 1 a) (cN 0 0 b))) = true := by decide +kernel
theorem ok_G : ((List.range N).all fun a => (List.range N).all fun b => Nat.beq (4 * gN a b)
    (gN (cN 0 0 a) (cN 0 0 b) + gN (cN 0 1 a) (cN 0 1 b) + gN (cN 1 0 a) (cN 1 0 b) + gN (cN 1 1 a) (cN 1 1 b))) = true := by decide +kernel
/-- The flips of the column digit and of the row digit, added over the four parts. -/
def f0 (a : ℕ) : ℕ := gN (cN 0 0 a) (cN 1 0 a) + gN (cN 0 1 a) (cN 1 1 a) + gN (cN 1 0 a) (cN 0 0 a) + gN (cN 1 1 a) (cN 0 1 a)
def f1 (a : ℕ) : ℕ := gN (cN 0 0 a) (cN 0 1 a) + gN (cN 0 1 a) (cN 0 0 a) + gN (cN 1 0 a) (cN 1 1 a) + gN (cN 1 1 a) (cN 1 0 a)
theorem ok_I : ((List.range N).all fun a => Nat.blt a 2 || Nat.beq (4 * iN a) (iN (cN 0 0 a) + iN (cN 0 1 a) + iN (cN 1 0 a) + iN (cN 1 1 a) + 2 * (f0 a + f1 a))) = true := by decide +kernel
theorem ends : uN 0 = 40 ∧ uN 1 = 0 ∧ oN 0 0 = 0 ∧ oN 0 1 = 120 ∧ oN 1 0 = 120 ∧ oN 1 1 = 0 ∧ gN 0 0 = 0 ∧ gN 0 1 = 120 ∧ gN 1 0 = 120 ∧ gN 1 1 = 0 ∧ iN 0 = 0 ∧ iN 1 = 0 := by decide +kernel
theorem ok_diag : ∀ a : Fin N, gN a a = 0 := by decide +kernel
theorem at_root : uN rootN = 17 ∧ oN rootN rootN = 66 ∧ iN rootN = 5903 := by decide +kernel

theorem C_val (a : Fin N) (d : Dg) : (C a d).val = cN d.1 d.2 a := by
  have h := List.all_eq_true.1 ok_C a (List.mem_range.2 a.2)
  simp only [Bool.and_eq_true] at h
  have l : ∀ {x : ℕ}, Nat.blt x N = true → x < N := fun h => Nat.le_of_ble_eq_true h
  have : cN d.1 d.2 a < N := by
    obtain ⟨⟨e, he⟩, ⟨f, hf⟩⟩ := d
    interval_cases e <;> interval_cases f
    exacts [l h.1, l h.2.1, l h.2.2.1, l h.2.2.2]
  exact Nat.mod_eq_of_lt this

/-- **Almost every point reaches a white block.** -/
theorem settled (a : Fin N) : Tendsto (fun n => (B C)^[n] (nS S) a) atTop (𝓝 0) :=
  settles ok_S (fun a => (ok_R a).1) (fun a => (ok_R a).2) a

/-! ### The solutions as real functions -/

theorem sum4 (F : Dg → ℝ) : ∑ d, F d = F (0, 0) + F (0, 1) + F (1, 0) + F (1, 1) := by
  simp only [Fintype.sum_prod_type, Fin.sum_univ_two]; ring

noncomputable def uR (a : Fin N) : ℝ := uN a / 40
noncomputable def oR (p : Fin N × Fin N) : ℝ := oN p.1 p.2 / 120
noncomputable def gR (p : Fin N × Fin N) : ℝ := gN p.1 p.2 / 120
noncomputable def iR (a : Fin N) : ℝ := iN a / 240
/-- Exactly one of two settled points is in a block of even kind. -/
noncomputable def Φ (p : Fin N × Fin N) : ℝ := if (p.1.val = 0 ↔ p.2.val = 0) then 0 else 1

theorem uR_harm : B C uR = uR := by
  funext a
  have h := List.all_eq_true.1 ok_U a (List.mem_range.2 a.2)
  simp only [Bool.and_eq_true] at h
  have h' := Nat.eq_of_beq_eq_true h.1
  have h'' : (4 : ℝ) * uN a = uN (cN 0 0 a) + uN (cN 0 1 a) + uN (cN 1 0 a) + uN (cN 1 1 a) := by exact_mod_cast h'
  rw [B, sum4]; simp only [uR, C_val]
  simp only [Fin.val_zero, Fin.val_one]; linarith
theorem M_one (φ : Fin N × Fin N → ℝ) (p : Fin N × Fin N) : M C 1 φ p = ∑ d : Dg, φ (C p.1 d, C p.2 (d.1 + 1, d.2 + 1)) / 4 := by
  rw [M]; simp only [Fintype.sum_prod_type, Fin.sum_univ_two, om]; norm_num; ring
theorem oR_harm : M C 1 oR = oR := by
  funext p
  have h := Nat.eq_of_beq_eq_true (List.all_eq_true.1 (List.all_eq_true.1 ok_O p.1 (List.mem_range.2 p.1.2)) p.2 (List.mem_range.2 p.2.2))
  have h'' : (4 : ℝ) * oN p.1 p.2 = oN (cN 0 0 p.1) (cN 1 1 p.2) + oN (cN 0 1 p.1) (cN 1 0 p.2) + oN (cN 1 0 p.1) (cN 0 1 p.2) + oN (cN 1 1 p.1) (cN 0 0 p.2) := by exact_mod_cast h
  rw [M_one, sum4]; simp only [oR, C_val]
  simp only [Fin.val_zero, Fin.val_one, zero_add, show (1 : Fin 2) + 1 = 0 from rfl]; linarith
theorem gR_harm : M C 0 gR = gR := by
  funext p
  have h := Nat.eq_of_beq_eq_true (List.all_eq_true.1 (List.all_eq_true.1 ok_G p.1 (List.mem_range.2 p.1.2)) p.2 (List.mem_range.2 p.2.2))
  have h'' : (4 : ℝ) * gN p.1 p.2 = gN (cN 0 0 p.1) (cN 0 0 p.2) + gN (cN 0 1 p.1) (cN 0 1 p.2) + gN (cN 1 0 p.1) (cN 1 0 p.2) + gN (cN 1 1 p.1) (cN 1 1 p.2) := by exact_mod_cast h
  rw [M_zero, sum4]; simp only [gR, C_val]
  simp only [Fin.val_zero, Fin.val_one]; linarith

theorem two_cases {a : Fin N} (h : S a) : a.val = 0 ∨ a.val = 1 := by have : a.val < 2 := h; omega
theorem oR_end (p : Fin N × Fin N) (h1 : S p.1) (h2 : S p.2) : oR p = Φ p := by
  obtain ⟨-, -, e1, e2, e3, e4, -⟩ := ends
  rcases two_cases h1 with a | a <;> rcases two_cases h2 with b | b <;> simp [oR, Φ, a, b, e1, e2, e3, e4]
theorem gR_end (p : Fin N × Fin N) (h1 : S p.1) (h2 : S p.2) : gR p = Φ p := by
  obtain ⟨-, -, -, -, -, -, e1, e2, e3, e4, -⟩ := ends
  rcases two_cases h1 with a | a <;> rcases two_cases h2 with b | b <;> simp [gR, Φ, a, b, e1, e2, e3, e4]

/-- At `ε = 1/2` the two points are independent. -/
theorem half_harm : M C (1 / 2) (fun p => uR p.1 * (1 - uR p.2) + (1 - uR p.1) * uR p.2) = fun p => uR p.1 * (1 - uR p.2) + (1 - uR p.1) * uR p.2 := by
  have o : ∀ s t, om (1 / 2) s t = 1 / 2 := fun s t => by rw [om]; split_ifs <;> norm_num
  have pr : ∀ φ ψ : Fin N → ℝ, M C (1 / 2) (fun p => φ p.1 * ψ p.2) = fun p => B C φ p.1 * B C ψ p.2 := by
    intro φ ψ; funext p; simp only [M, B, o, Finset.sum_mul_sum]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
  have c1 : B C (fun a => 1 - uR a) = fun a => 1 - uR a := by
    have := B_add C (fun _ => 1) (fun a => (-1) * uR a)
    rw [B_const, B_smul, uR_harm] at this
    have e : (fun a => 1 - uR a) = fun a => 1 + (-1) * uR a := by funext a; ring
    rw [e, this]
  have := M_lin (C := C) (ε := 1 / 2) 1 (fun p => uR p.1 * (1 - uR p.2)) (fun p => (1 - uR p.1) * uR p.2)
  simp only [one_mul] at this
  rw [this, pr uR (fun a => 1 - uR a), pr (fun a => 1 - uR a) uR, uR_harm, c1]
theorem half_end (p : Fin N × Fin N) (h1 : S p.1) (h2 : S p.2) : uR p.1 * (1 - uR p.2) + (1 - uR p.1) * uR p.2 = Φ p := by
  obtain ⟨e1, e2, -⟩ := ends
  rcases two_cases h1 with a | a <;> rcases two_cases h2 with b | b <;> simp [uR, Φ, a, b, e1, e2]

theorem Φ_diag (a : Fin N) : Φ (a, a) = 0 := by simp [Φ]

/-- The solution of the system, as a function of `ε`, at the start. -/
noncomputable def F (ε : ℝ) : ℝ := Fx (C := C) (S := S) Φ ε (rt, rt)
theorem F_zero : F 0 = 0 := Fx_diag ok_S settled Φ_diag rt
theorem F_half : F (1 / 2) = 391 / 800 := by
  rw [F, Fx_eq ok_S settled (by norm_num) (by norm_num) half_harm half_end]
  simp only [uR, rt, at_root.1]; norm_num
theorem F_one : F 1 = 11 / 20 := by
  rw [F, Fx_eq ok_S settled zero_le_one le_rfl oR_harm oR_end]
  simp only [oR, rt, at_root.2.1]; norm_num
theorem Fx_gR : Fx (C := C) (S := S) Φ 0 = gR := Fx_eq ok_S settled le_rfl zero_le_one gR_harm gR_end

theorem cost0 (a : Fin N) : cost C gR 0 a = f0 a / 480 := by
  rw [cost, sum4]; simp only [fl, if_true, gR, C_val, f0]
  simp only [Fin.val_zero, Fin.val_one, zero_add, show (1 : Fin 2) + 1 = 0 from rfl]; push_cast; ring
theorem cost1 (a : Fin N) : cost C gR 1 a = f1 a / 480 := by
  rw [cost, sum4]; simp only [fl, one_ne_zero, if_false, gR, C_val, f1]
  simp only [Fin.val_zero, Fin.val_one, zero_add, show (1 : Fin 2) + 1 = 0 from rfl]; push_cast; ring
theorem iR_row (a : Fin N) (ha : ¬ S a) : iR a = B C iR a + (cost C gR 0 a + cost C gR 1 a) := by
  have h := List.all_eq_true.1 ok_I a (List.mem_range.2 a.2)
  rw [Bool.or_eq_true] at h
  rcases h with h | h
  · exact absurd (show a.val < 2 from Nat.le_of_ble_eq_true h) ha
  have h'' : (4 : ℝ) * iN a = iN (cN 0 0 a) + iN (cN 0 1 a) + iN (cN 1 0 a) + iN (cN 1 1 a) + 2 * (f0 a + f1 a) := by exact_mod_cast Nat.eq_of_beq_eq_true h
  rw [cost0, cost1, B, sum4]; simp only [iR, C_val]
  simp only [Fin.val_zero, Fin.val_one]; linarith
theorem iR_end (a : Fin N) (ha : S a) : iR a = 0 := by
  obtain ⟨-, -, -, -, -, -, -, -, -, -, e1, e2⟩ := ends
  rcases two_cases ha with h | h <;> simp [iR, h, e1, e2]
/-- **The derivative at `0`.** -/
theorem F_deriv : HasDerivAt F (5903 / 240) 0 := by
  have := deriv_eq (C := C) (S := S) ok_S settled Φ_diag (I := iR) (by rw [Fx_gR]; exact iR_row) iR_end rt
  rwa [show iR rt = 5903 / 240 by simp only [iR, rt, at_root.2.2]; norm_num] at this
theorem infl_total : HasSum (infl C gR rt) (5903 / 240) := by
  have := infl_sum (C := C) (S := S) ok_S settled (g := gR) (fun p => div_nonneg (Nat.cast_nonneg _) (by norm_num)) iR_row iR_end
    (fun a => by simp [gR, ok_diag a]) rt
  rwa [show iR rt = 5903 / 240 by simp only [iR, rt, at_root.2.2]; norm_num] at this

/-- Sums over the four parts in whole numbers. -/
def bN (φ : ℕ → ℕ) (a : ℕ) : ℕ := φ (cN 0 0 a) + φ (cN 0 1 a) + φ (cN 1 0 a) + φ (cN 1 1 a)
theorem B_bN (φ : ℕ → ℕ) (k : ℝ) : B C (fun a : Fin N => (φ a : ℝ) / k) = fun a : Fin N => (bN φ a : ℝ) / (4 * k) := by
  funext a; rw [B, sum4]; simp only [C_val, bN]; simp only [Fin.val_zero, Fin.val_one]; push_cast; ring
theorem six_nat : f0 rootN = 176 ∧ f1 rootN = 208 ∧ bN f0 rootN = 840 ∧ bN f1 rootN = 832 ∧ bN (bN f0) rootN = 3328 ∧ bN (bN f1) rootN = 3520 := by decide +kernel
/-- **The chances for the first six digits.** -/
theorem first_six : infl C gR rt 0 = 11 / 30 ∧ infl C gR rt 1 = 13 / 30 ∧ infl C gR rt 2 = 7 / 16 ∧ infl C gR rt 3 = 13 / 30 ∧
    infl C gR rt 4 = 13 / 30 ∧ infl C gR rt 5 = 11 / 24 := by
  have c0 : cost C gR 0 = fun a : Fin N => (f0 a : ℝ) / 480 := funext cost0
  have c1 : cost C gR 1 = fun a : Fin N => (f1 a : ℝ) / 480 := funext cost1
  obtain ⟨n0, n1, n2, n3, n4, n5⟩ := six_nat
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp only [infl] <;> norm_num [Function.iterate_succ, c0, c1, B_bN, rt, n0, n1, n2, n3, n4, n5]
end Frag
