import Mathlib
/-! # Two points that move through a finite chain

`A` is a finite set of states, `C a d` the state of the part with digits `d` of a cell in state `a`, and `S` the set of states that never change.  Two points start
together; their digits agree with probability `1 - ε` and differ with probability `ε`. -/
set_option linter.all false
set_option linter.deprecated false
namespace Frag
open Finset Filter Topology

abbrev Dg := Fin 2 × Fin 2
variable {A : Type} [Fintype A] [DecidableEq A] (C : A → Dg → A) (S : A → Prop) [DecidablePred S]

/-- The average over the four parts. -/
noncomputable def B (φ : A → ℝ) (a : A) : ℝ := ∑ d : Dg, φ (C a d) / 4
noncomputable def om (ε : ℝ) (s t : Fin 2) : ℝ := if s = t then 1 - ε else ε
/-- The average over the sixteen pairs of parts. -/
noncomputable def M (ε : ℝ) (φ : A × A → ℝ) (p : A × A) : ℝ := ∑ d : Dg, ∑ d' : Dg, om ε d.1 d'.1 * om ε d.2 d'.2 / 4 * φ (C p.1 d, C p.2 d')

theorem B_mono {φ ψ : A → ℝ} (h : ∀ a, φ a ≤ ψ a) (a : A) : B C φ a ≤ B C ψ a :=
  Finset.sum_le_sum fun d _ => div_le_div_of_nonneg_right (h _) (by norm_num)
theorem B_iter_mono {φ ψ : A → ℝ} (h : ∀ a, φ a ≤ ψ a) (n : ℕ) : ∀ a, (B C)^[n] φ a ≤ (B C)^[n] ψ a := by
  induction n generalizing φ ψ with
  | zero => exact h
  | succ n ih => intro a; rw [Function.iterate_succ_apply, Function.iterate_succ_apply]; exact ih (B_mono C h) a
theorem B_smul (k : ℝ) (φ : A → ℝ) : B C (fun a => k * φ a) = fun a => k * B C φ a := by
  funext a; simp only [B, Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by ring
theorem B_iter_smul (k : ℝ) (φ : A → ℝ) (n : ℕ) : (B C)^[n] (fun a => k * φ a) = fun a => k * (B C)^[n] φ a := by
  induction n generalizing φ with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply, B_smul, ih, Function.iterate_succ_apply]
theorem B_add (φ ψ : A → ℝ) : B C (fun a => φ a + ψ a) = fun a => B C φ a + B C ψ a := by
  funext a; simp only [B, ← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun _ _ => by ring
theorem B_iter_add (φ ψ : A → ℝ) (n : ℕ) : (B C)^[n] (fun a => φ a + ψ a) = fun a => (B C)^[n] φ a + (B C)^[n] ψ a := by
  induction n generalizing φ ψ with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply, B_add, ih, Function.iterate_succ_apply, Function.iterate_succ_apply]
theorem B_const (k : ℝ) : B C (fun _ => k) = fun _ => k := by
  funext a; simp [B, Finset.sum_const, Finset.card_univ]; ring
theorem B_iter_const (k : ℝ) (n : ℕ) : (B C)^[n] (fun _ => k) = fun _ => k := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply, B_const, ih]

/-! ### Almost every point settles -/

def nS (a : A) : ℝ := if S a then 0 else 1
variable {C S}
theorem nS_nonneg (a : A) : 0 ≤ nS S a := by rw [nS]; split_ifs <;> norm_num
theorem nS_le (a : A) : nS S a ≤ 1 := by rw [nS]; split_ifs <;> norm_num

section settle
variable (hS : ∀ a, S a → ∀ d, C a d = a) {rk : A → ℕ} {dir : A → Dg} {L : ℕ} (hL : ∀ a, rk a ≤ L) (hr : ∀ a, ¬ S a → rk (C a (dir a)) < rk a)
include hS

theorem B_settled {φ : A → ℝ} {a : A} (h : S a) : B C φ a = φ a := by
  simp only [B, hS a h]; simp [Finset.sum_const, Finset.card_univ]; ring
theorem B_iter_settled {φ : A → ℝ} {a : A} (h : S a) (n : ℕ) : (B C)^[n] φ a = φ a := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', B_settled hS h, ih]

include hr
theorem reach (r : ℕ) : ∀ a, rk a ≤ r → (B C)^[r] (nS S) a ≤ 1 - (1 / 4) ^ r := by
  induction r with
  | zero =>
    intro a ha
    have : S a := by by_contra h; have := hr a h; omega
    simp [nS, this]
  | succ r ih =>
    intro a ha
    by_cases h : S a
    · rw [B_iter_settled hS h, nS, if_pos h]; have : (1 / 4 : ℝ) ^ (r + 1) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num); linarith
    rw [Function.iterate_succ_apply', B]
    have one : ∀ b, (B C)^[r] (nS S) b ≤ 1 := fun b => by
      have := B_iter_mono C (ψ := fun _ => 1) (nS_le (S := S)) r b; rwa [B_iter_const] at this
    have i := ih (C a (dir a)) (by have := hr a h; omega)
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ (dir a))]
    have : ∑ d ∈ Finset.univ.erase (dir a), (B C)^[r] (nS S) (C a d) / 4 ≤ ∑ d ∈ (Finset.univ : Finset Dg).erase (dir a), (1 / 4 : ℝ) :=
      Finset.sum_le_sum fun d _ => div_le_div_of_nonneg_right (one _) (by norm_num)
    have c : ((Finset.univ : Finset Dg).erase (dir a)).card = 3 := by rw [Finset.card_erase_of_mem (Finset.mem_univ _)]; rfl
    rw [Finset.sum_const, c, nsmul_eq_mul] at this
    push_cast at this
    rw [pow_succ]; linarith

include hL
/-- The share of the points that have not settled tends to `0`. -/
theorem settles (a : A) : Tendsto (fun n => (B C)^[n] (nS S) a) atTop (𝓝 0) := by
  let q : ℝ := 1 - (1 / 4) ^ (L + 1)
  have q0 : 0 ≤ q := by have : (1 / 4 : ℝ) ^ (L + 1) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num); simp only [q]; linarith
  have q1 : q < 1 := by have : (0 : ℝ) < (1 / 4) ^ (L + 1) := by positivity
                        simp only [q]; linarith
  have low : ∀ n a, 0 ≤ (B C)^[n] (nS S) a := fun n a => by
    have := B_iter_mono C (φ := fun _ => 0) (nS_nonneg (S := S)) n a; rwa [B_iter_const] at this
  have hi : ∀ n a, (B C)^[n] (nS S) a ≤ 1 := fun n a => by
    have := B_iter_mono C (ψ := fun _ => 1) (nS_le (S := S)) n a; rwa [B_iter_const] at this
  have base : ∀ a, (B C)^[L + 1] (nS S) a ≤ q * nS S a := by
    intro a
    by_cases h : S a
    · rw [B_iter_settled hS h, nS, if_pos h, mul_zero]
    · have e : nS S a = 1 := by rw [nS, if_neg h]
      rw [e, mul_one]; exact reach hS hr (L + 1) a ((hL a).trans (Nat.le_succ L))
  have stp : ∀ n a, (B C)^[n + (L + 1)] (nS S) a ≤ q * (B C)^[n] (nS S) a := by
    intro n a
    rw [Function.iterate_add_apply]
    have := B_iter_mono C base n a
    rwa [B_iter_smul] at this
  have pw : ∀ k r a, (B C)^[r + (L + 1) * k] (nS S) a ≤ q ^ k := by
    intro k
    induction k with
    | zero => intro r a; rw [pow_zero, mul_zero, add_zero]; exact hi _ _
    | succ k ih =>
      intro r a
      rw [show r + (L + 1) * (k + 1) = r + (L + 1) * k + (L + 1) by ring, pow_succ']
      exact (stp _ _).trans (mul_le_mul_of_nonneg_left (ih r a) q0)
  refine squeeze_zero (fun n => low n a) (fun n => ?_) ((tendsto_pow_atTop_nhds_zero_of_lt_one q0 q1).comp (Nat.tendsto_div_const_atTop (Nat.succ_ne_zero L)))
  have := pw (n / (L + 1)) (n % (L + 1)) a
  rwa [Nat.mod_add_div] at this
end settle

/-! ### Pairs -/
section pairs
variable {ε : ℝ}

theorem om_sum (ε : ℝ) (s : Fin 2) : ∑ t, om ε s t = 1 := by fin_cases s <;> simp [om, Fin.sum_univ_two]
theorem om_sum' (ε : ℝ) (t : Fin 2) : ∑ s, om ε s t = 1 := by fin_cases t <;> simp [om, Fin.sum_univ_two]
theorem om_nonneg (h0 : 0 ≤ ε) (h1 : ε ≤ 1) (s t : Fin 2) : 0 ≤ om ε s t := by rw [om]; split_ifs <;> linarith

theorem M_mono (h0 : 0 ≤ ε) (h1 : ε ≤ 1) {φ ψ : A × A → ℝ} (h : ∀ p, φ p ≤ ψ p) (p : A × A) : M C ε φ p ≤ M C ε ψ p :=
  Finset.sum_le_sum fun d _ => Finset.sum_le_sum fun d' _ => mul_le_mul_of_nonneg_left (h _)
    (div_nonneg (mul_nonneg (om_nonneg h0 h1 _ _) (om_nonneg h0 h1 _ _)) (by norm_num))
theorem M_iter_mono (h0 : 0 ≤ ε) (h1 : ε ≤ 1) {φ ψ : A × A → ℝ} (h : ∀ p, φ p ≤ ψ p) (n : ℕ) : ∀ p, (M C ε)^[n] φ p ≤ (M C ε)^[n] ψ p := by
  induction n generalizing φ ψ with
  | zero => exact h
  | succ n ih => intro p; rw [Function.iterate_succ_apply, Function.iterate_succ_apply]; exact ih (M_mono h0 h1 h) p
theorem M_lin (k : ℝ) (φ ψ : A × A → ℝ) : M C ε (fun p => k * φ p + ψ p) = fun p => k * M C ε φ p + M C ε ψ p := by
  funext p; simp only [M, Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
theorem M_iter_lin (k : ℝ) (φ ψ : A × A → ℝ) (n : ℕ) : (M C ε)^[n] (fun p => k * φ p + ψ p) = fun p => k * (M C ε)^[n] φ p + (M C ε)^[n] ψ p := by
  induction n generalizing φ ψ with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply, M_lin, ih, Function.iterate_succ_apply, Function.iterate_succ_apply]
theorem M_fst (φ : A → ℝ) : M C ε (fun p => φ p.1) = fun p => B C φ p.1 := by
  funext p; simp only [M, B]
  refine Finset.sum_congr rfl fun d _ => ?_
  rw [Fintype.sum_prod_type]
  simp only [← Finset.sum_mul, ← Finset.sum_div, ← Finset.mul_sum, om_sum]; ring
theorem M_snd (φ : A → ℝ) : M C ε (fun p => φ p.2) = fun p => B C φ p.2 := by
  funext p; simp only [M, B]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun d _ => ?_
  rw [Fintype.sum_prod_type]
  simp only [← Finset.sum_mul, ← Finset.sum_div, ← Finset.mul_sum, om_sum']; ring
theorem M_iter_marg (φ : A → ℝ) (n : ℕ) : (M C ε)^[n] (fun p => φ p.1 + φ p.2) = fun p => (B C)^[n] φ p.1 + (B C)^[n] φ p.2 := by
  have f1 : ∀ n (φ : A → ℝ), (M C ε)^[n] (fun p => φ p.1) = fun p => (B C)^[n] φ p.1 := by
    intro n; induction n with
    | zero => intro φ; rfl
    | succ n ih => intro φ; rw [Function.iterate_succ_apply, M_fst, ih, Function.iterate_succ_apply]
  have f2 : ∀ n (φ : A → ℝ), (M C ε)^[n] (fun p => φ p.2) = fun p => (B C)^[n] φ p.2 := by
    intro n; induction n with
    | zero => intro φ; rfl
    | succ n ih => intro φ; rw [Function.iterate_succ_apply, M_snd, ih, Function.iterate_succ_apply]
  have := M_iter_lin (C := C) (ε := ε) 1 (fun p => φ p.1) (fun p => φ p.2) n
  simp only [one_mul] at this
  rw [this, f1, f2]

variable (h0 : 0 ≤ ε) (h1 : ε ≤ 1) (hB : ∀ a, Tendsto (fun n => (B C)^[n] (nS S) a) atTop (𝓝 0))
include h0 h1 hB

/-- A function that vanishes when both points have settled is forgotten. -/
theorem kill {φ : A × A → ℝ} (hφ : ∀ p : A × A, S p.1 → S p.2 → φ p = 0) (p : A × A) : Tendsto (fun n => (M C ε)^[n] φ p) atTop (𝓝 0) := by
  let c : ℝ := ∑ p, |φ p|
  have c0 : 0 ≤ c := Finset.sum_nonneg fun _ _ => abs_nonneg _
  have bd : ∀ p : A × A, |φ p| ≤ c * (nS S p.1 + nS S p.2) := by
    intro p
    have hc : |φ p| ≤ c := Finset.single_le_sum (f := fun p => |φ p|) (fun _ _ => abs_nonneg _) (Finset.mem_univ p)
    by_cases a : S p.1
    · by_cases b : S p.2
      · rw [hφ p a b, abs_zero]; exact mul_nonneg c0 (add_nonneg (nS_nonneg _) (nS_nonneg _))
      · rw [show nS S p.2 = 1 by rw [nS, if_neg b]]; nlinarith [nS_nonneg (S := S) p.1]
    · rw [show nS S p.1 = 1 by rw [nS, if_neg a]]; nlinarith [nS_nonneg (S := S) p.2]
  have lin0 : ∀ (k : ℝ) n, (M C ε)^[n] (fun p => k * (nS S p.1 + nS S p.2)) p = k * ((B C)^[n] (nS S) p.1 + (B C)^[n] (nS S) p.2) := by
    intro k n
    have z : (M C ε)^[n] (fun _ => (0 : ℝ)) = fun _ => 0 := by
      induction n with
      | zero => rfl
      | succ n ih =>
        rw [Function.iterate_succ_apply, show M C ε (fun _ => (0 : ℝ)) = fun _ => 0 by funext q; simp [M]]
        exact ih
    have := M_iter_lin (C := C) (ε := ε) k (fun p => nS S p.1 + nS S p.2) (fun _ => 0) n
    simp only [add_zero, z] at this
    rw [this, M_iter_marg]
  have lim : Tendsto (fun n => c * ((B C)^[n] (nS S) p.1 + (B C)^[n] (nS S) p.2)) atTop (𝓝 0) := by
    have := ((hB p.1).add (hB p.2)).const_mul c; simpa using this
  refine squeeze_zero_norm (fun n => ?_) lim
  rw [Real.norm_eq_abs, abs_le]
  constructor
  · have := M_iter_mono (C := C) h0 h1 (φ := fun p => (-c) * (nS S p.1 + nS S p.2)) (ψ := φ) (fun p => by have := (abs_le.1 (bd p)).1; linarith) n p
    rw [lin0] at this; linarith
  · have := M_iter_mono (C := C) h0 h1 (φ := φ) (fun p => (abs_le.1 (bd p)).2) n p
    rwa [lin0] at this

/-- A harmonic function is the limit of every function with the same values at settled pairs. -/
theorem conv {φ x : A × A → ℝ} (hx : M C ε x = x) (hφ : ∀ p : A × A, S p.1 → S p.2 → φ p = x p) (p : A × A) :
    Tendsto (fun n => (M C ε)^[n] φ p) atTop (𝓝 (x p)) := by
  have k := kill (φ := fun p => (-1) * x p + φ p) h0 h1 hB (fun p a b => by rw [hφ p a b]; ring) p
  simp only [M_iter_lin, Function.iterate_fixed hx] at k
  have := k.add_const (x p)
  rw [zero_add] at this
  exact this.congr fun n => by ring
theorem uniq {x y : A × A → ℝ} (hx : M C ε x = x) (hy : M C ε y = y) (h : ∀ p : A × A, S p.1 → S p.2 → x p = y p) : x = y :=
  funext fun p => tendsto_nhds_unique (conv h0 h1 hB hx (fun _ _ _ => rfl) p) (conv h0 h1 hB hy h p)
end pairs
end Frag
