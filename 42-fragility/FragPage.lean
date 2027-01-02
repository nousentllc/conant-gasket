import FragStates
/-! # Proposition 8.22: how fragile the outcome is, on the page -/
set_option linter.all false
set_option linter.deprecated false
set_option maxRecDepth 100000
namespace Frag
open Conant Finset Fate Filter Topology

/-! ### Classes of cells -/

theorem closedTC : (TC.all fun k => Nat.blt (k % 128) N && (TC.mem (enc 2 (sA 0 0 (dec 2 18 (k / 128))) * 128 + cN 0 0 (k % 128)) && (TC.mem (enc 2 (sA 0 1 (dec 2 18 (k / 128))) * 128 + cN 0 1 (k % 128))
    && (TC.mem (enc 2 (sA 1 0 (dec 2 18 (k / 128))) * 128 + cN 1 0 (k % 128)) && TC.mem (enc 2 (sA 1 1 (dec 2 18 (k / 128))) * 128 + cN 1 1 (k % 128)))))) = true := by decide +kernel
theorem startTC : TC.mem (513 * 128 + rootN) = true := by decide +kernel
/-- Class `0` is the white cells of even kind. -/
theorem zeroTC : (TC.all fun k => match dec 2 18 (k / 128) with
    | [p00, p01, _, p10, p11, p12, _, p21, p22, r00, r01, _, _, _, _, _, _, _] =>
      Nat.beq (bif Nat.beq (p00 + p01 + p10 + p11 + r00 + r01) 0 && Nat.beq ((p22 + p12 + p21) % 2) 0 then 0 else 1) (bif Nat.beq (k % 128) 0 then 0 else 1)
    | _ => false) = true := by decide +kernel

def dg (x : ℕ) : Fin 2 := ⟨x % 2, Nat.mod_lt _ (by norm_num)⟩
/-- The class of the cell `(x,y)` after `n` levels. -/
def cls : ℕ → ℕ → ℕ → Fin N
  | 0, _, _ => rt
  | n + 1, x, y => C (cls n (x / 2) (y / 2)) (dg x, dg y)

theorem cls_spec : ∀ n x y, Inside 2 n 0 0 x y → ∃ k, TC.mem k = true ∧ k % 128 = (cls n x y).val ∧ gA (st (page2 n) x y) = (dec 2 18 (k / 128)).map Nat.cast := by
  intro n
  induction n with
  | zero =>
    intro x y hin; obtain ⟨rfl, rfl⟩ : x = 0 ∧ y = 0 := by simpa [Inside] using hin
    refine ⟨513 * 128 + rootN, startTC, by decide, ?_⟩
    have h := L.mk.inj (root (ZMod 2)); simp only [gA, page2, levels_zero, h]; decide
  | succ n ih =>
    intro x y hin
    obtain ⟨k, k1, k2, k3⟩ := ih _ _ hin.parent
    have c := T.of_all closedTC k1
    simp only [Bool.and_eq_true] at c
    have he : x % 2 < 2 := Nat.mod_lt x (by norm_num)
    have hf : y % 2 < 2 := Nat.mod_lt y (by norm_num)
    have hm : TC.mem (enc 2 (sA (x % 2) (y % 2) (dec 2 18 (k / 128))) * 128 + cN (x % 2) (y % 2) (k % 128)) = true := by
      generalize x % 2 = e at he ⊢; generalize y % 2 = f at hf ⊢
      interval_cases e <;> interval_cases f
      exacts [c.2.1, c.2.2.1, c.2.2.2.1, c.2.2.2.2]
    have cv : (cls (n + 1) x y).val = cN (x % 2) (y % 2) (k % 128) := by rw [cls, C_val, k2]; rfl
    have cl : cN (x % 2) (y % 2) (k % 128) < 128 := by rw [← cv]; exact (cls (n + 1) x y).2.trans (by norm_num)
    refine ⟨_, hm, by rw [cv]; omega, ?_⟩
    rw [show (enc 2 (sA (x % 2) (y % 2) (dec 2 18 (k / 128))) * 128 + cN (x % 2) (y % 2) (k % 128)) / 128 = enc 2 (sA (x % 2) (y % 2) (dec 2 18 (k / 128))) by omega]
    have a := gA_child (st (page2 n) (x / 2) (y / 2)) _ he _ hf
    rw [← part n (x / 2) (y / 2) he hf, digits_eq, digits_eq, k3, sA_cast _ _ he _ hf] at a
    have hl : (sA (x % 2) (y % 2) (dec 2 18 (k / 128))).length = 18 := by
      interval_cases x % 2 <;> interval_cases y % 2 <;> rfl
    have d := dec_enc (m := 2) (by norm_num) (sA (x % 2) (y % 2) (dec 2 18 (k / 128)))
    rw [hl] at d
    rw [a, d, List.map_map]
    exact List.map_congr_left fun b _ => (ZMod.natCast_mod b 2).symm

theorem cls_zero {n x y : ℕ} (hin : Inside 2 n 0 0 x y) : (cls n x y).val = 0 ↔ White n x y ∧ Even (key n x y) := by
  obtain ⟨k, k1, k2, k3⟩ := cls_spec n x y hin
  have c := T.of_all zeroTC k1
  rw [← k2]
  generalize k / 128 = s at k3 c
  simp only [gA, dec, List.map_cons, List.cons.injEq] at k3 c
  obtain ⟨p00, p01, -, p10, p11, p12, -, p21, p22, r00, r01, -⟩ := k3
  have z : ∀ {a : ℕ} {v : ZMod 2}, v = ((a % 2 : ℕ) : ZMod 2) → (v = 0 ↔ a % 2 = 0) := by
    intro a v h; rw [h, ZMod.natCast_eq_zero_iff]; omega
  have hw : White n x y ↔ (s % 2 + s / 2 % 2 + s / 2 / 2 / 2 % 2 + s / 2 / 2 / 2 / 2 % 2 + s / 2 / 2 / 2 / 2 / 2 / 2 / 2 / 2 / 2 % 2 + s / 2 / 2 / 2 / 2 / 2 / 2 / 2 / 2 / 2 / 2 % 2) = 0 := by
    constructor
    · intro hw
      have g := hw.zero
      simp only [g2, List.cons.injEq] at g
      have h1 := (z p00).1 g.1; have h2 := (z p01).1 g.2.1; have h3 := (z p10).1 g.2.2.1; have h4 := (z p11).1 g.2.2.2.1
      have h5 := (z r00).1 g.2.2.2.2.1; have h6 := (z r01).1 g.2.2.2.2.2.1
      omega
    · intro h
      refine ⟨hin, persistence le_rfl (by decide) ?_⟩
      exact Tally.ext ((z p00).2 (by omega)) ((z r00).2 (by omega)) ((z p10).2 (by omega)) ((z p01).2 (by omega)) ((z r01).2 (by omega)) ((z p11).2 (by omega))
  have hk : Even (key n x y) ↔ (s / 2 / 2 / 2 / 2 / 2 / 2 / 2 / 2 % 2 + s / 2 / 2 / 2 / 2 / 2 % 2 + s / 2 / 2 / 2 / 2 / 2 / 2 / 2 % 2) % 2 = 0 := by
    have e : ((key n x y : ℤ) : ZMod 2) = ((s / 2 / 2 / 2 / 2 / 2 / 2 / 2 / 2 % 2 + s / 2 / 2 / 2 / 2 / 2 % 2 + s / 2 / 2 / 2 / 2 / 2 / 2 / 2 % 2 : ℕ) : ZMod 2) := by
      rw [st2] at p12 p21 p22
      rw [key]; push_cast at p12 p21 p22 ⊢
      rw [← p12, ← p21, ← p22]; rfl
    rw [even_iff_two_dvd, show (2 : ℤ) = ((2 : ℕ) : ℤ) from rfl, ← ZMod.intCast_zmod_eq_zero_iff_dvd, e, ZMod.natCast_eq_zero_iff]; omega
  rw [hw, hk]
  generalize s % 2 + s / 2 % 2 + s / 2 / 2 / 2 % 2 + s / 2 / 2 / 2 / 2 % 2 + s / 2 / 2 / 2 / 2 / 2 / 2 / 2 / 2 / 2 % 2 + s / 2 / 2 / 2 / 2 / 2 / 2 / 2 / 2 / 2 / 2 % 2 = u at c ⊢
  generalize (s / 2 / 2 / 2 / 2 / 2 / 2 / 2 / 2 % 2 + s / 2 / 2 / 2 / 2 / 2 % 2 + s / 2 / 2 / 2 / 2 / 2 / 2 / 2 % 2) % 2 = w at c ⊢
  have b0 : ∀ a : ℕ, Nat.beq a 0 = decide (a = 0) := fun a => by cases a <;> rfl
  have c' := Nat.eq_of_beq_eq_true c
  rw [b0, b0, b0] at c'
  by_cases h1 : u = 0 <;> by_cases h2 : w = 0 <;> by_cases h3 : k % 128 = 0 <;> simp [h1, h2, h3] at c' ⊢

/-! ### Sums over the cells of a level -/

/-- The sum over the cells of level `n`. -/
noncomputable def G (n : ℕ) (F : ℕ → ℕ → ℝ) : ℝ := ∑ x ∈ range (2 ^ n), ∑ y ∈ range (2 ^ n), F x y

theorem split (n : ℕ) (F : ℕ → ℝ) : ∑ x ∈ range (2 ^ (n + 1)), F x = ∑ x ∈ range (2 ^ n), ∑ e : Fin 2, F (2 * x + e) := by
  rw [pow_succ']
  generalize 2 ^ n = m
  induction m with
  | zero => simp
  | succ m ih => rw [show 2 * (m + 1) = 2 * m + 1 + 1 by ring, Finset.sum_range_succ, Finset.sum_range_succ, ih, Finset.sum_range_succ, Fin.sum_univ_two]; simp; ring
theorem G_succ (n : ℕ) (F : ℕ → ℕ → ℝ) : G (n + 1) F = G n fun x y => ∑ d : Dg, F (2 * x + d.1) (2 * y + d.2) := by
  rw [G, split, G]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.sum_congr rfl fun e _ => split n _, Finset.sum_comm]
  exact Finset.sum_congr rfl fun y _ => (Fintype.sum_prod_type (fun d : Dg => F (2 * x + d.1) (2 * y + d.2))).symm
theorem G_sum (n : ℕ) (F : Dg → ℕ → ℕ → ℝ) : G n (fun x y => ∑ d, F d x y) = ∑ d, G n (F d) := by
  simp only [G]
  rw [Finset.sum_congr rfl fun x _ => Finset.sum_comm, Finset.sum_comm]
theorem G_mono (n : ℕ) {F F' : ℕ → ℕ → ℝ} (h : ∀ x < 2 ^ n, ∀ y < 2 ^ n, F x y ≤ F' x y) : G n F ≤ G n F' :=
  Finset.sum_le_sum fun x hx => Finset.sum_le_sum fun y hy => h x (Finset.mem_range.1 hx) y (Finset.mem_range.1 hy)
theorem G_congr (n : ℕ) {F F' : ℕ → ℕ → ℝ} (h : ∀ x < 2 ^ n, ∀ y < 2 ^ n, F x y = F' x y) : G n F = G n F' :=
  Finset.sum_congr rfl fun x hx => Finset.sum_congr rfl fun y hy => h x (Finset.mem_range.1 hx) y (Finset.mem_range.1 hy)
theorem G_add (n : ℕ) (F F' : ℕ → ℕ → ℝ) : G n (fun x y => F x y + F' x y) = G n F + G n F' := by simp only [G, Finset.sum_add_distrib]
theorem G_mul (n : ℕ) (k : ℝ) (F : ℕ → ℕ → ℝ) : G n (fun x y => k * F x y) = k * G n F := by simp only [G, Finset.mul_sum]

end Frag
