import Horizon
open Filter
open scoped Topology
namespace Envelope
variable {ι : Type}
-- P acts on signed scores. L applies one lazy step.
noncomputable def L (P : (ι → ℝ) → ι → ℝ) (x : ι → ℝ) (i : ι) := (x i + P x i)/2

theorem enclose (P : (ι → ℝ) → ι → ℝ) (mono : Monotone P)
    (lo x hi : ι → ℝ) (a : lo ≤ x) (b : x ≤ hi)
    (sub : lo ≤ P lo) (sup : P hi ≤ hi) (n : ℕ) :
    lo ≤ P^[n] x ∧ P^[n] x ≤ hi := by
  induction n with
  | zero => exact ⟨a,b⟩
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    exact ⟨sub.trans (mono ih.1),(mono ih.2).trans sup⟩

theorem rounding (P : (ι → ℝ) → ι → ℝ) (mono : Monotone P)
    (shift : ∀ (x : ι → ℝ) (c : ℝ) i, P (fun j => x j + c) i = P x i + c)
    (x : ℕ → ι → ℝ) (floor : ∀ n i, x (n+1) i ≤ L P (x n) i)
    (ceil : ∀ n i, L P (x n) i ≤ x (n+1) i + 1)
    (n : ℕ) : x n ≤ (L P)^[n] (x 0) ∧
      (L P)^[n] (x 0) ≤ fun i => x n i + n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    constructor
    · intro i
      apply (floor n i).trans
      unfold L
      exact div_le_div_of_nonneg_right (add_le_add (ih.1 i) (mono ih.1 i)) (by norm_num)
    · intro i
      have u := mono ih.2 i
      rw [shift] at u
      have t := ceil n i
      unfold L at t
      change ((L P)^[n] (x 0) i + P ((L P)^[n] (x 0)) i) / 2 ≤ x (n+1) i + ((n+1:ℕ):ℝ)
      rw [Nat.cast_succ]
      linarith [ih.2 i]

-- Finite averaging preserves the scalar limit without needing aperiodicity.
theorem smoothing (P : (ι → ℝ) → ι → ℝ) (w : (ι → ℝ) → ℝ)
    (mix : ∀ x n, w (P^[n] (L P x)) = (w (P^[n] x) + w (P^[n+1] x))/2)
    (x : ι → ℝ) (q : ℝ) (limit : Tendsto (fun n => w (P^[n] x)) atTop (𝓝 q))
    (m : ℕ) : Tendsto (fun n => w (P^[n] ((L P)^[m] x))) atTop (𝓝 q) := by
  induction m with
  | zero => exact limit
  | succ m ih =>
    have u := (ih.add ((tendsto_add_atTop_iff_nat 1).mpr ih)).div_const 2
    rw [show (q+q)/2=q by ring] at u
    apply u.congr'
    exact Eventually.of_forall fun n => by rw [Function.iterate_succ_apply' (L P)]; exact (mix _ n).symm

theorem certificate (P : (ι → ℝ) → ι → ℝ) (mono : Monotone P)
    (w : (ι → ℝ) → ℝ) (pos : Monotone w)
    (mix : ∀ x n, w (P^[n] (L P x)) = (w (P^[n] x) + w (P^[n+1] x))/2)
    (x lo hi : ι → ℝ) (q : ℝ) (limit : Tendsto (fun n => w (P^[n] x)) atTop (𝓝 q))
    (m t : ℕ) (a : lo ≤ (L P)^[m] x) (b : (L P)^[m] x ≤ hi)
    (sub : lo ≤ P lo) (sup : P hi ≤ hi) :
    w (P^[t] lo) ≤ q ∧ q ≤ w (P^[t] hi) := by
  have H := (tendsto_add_atTop_iff_nat t).mpr (smoothing P w mix x q limit m)
  constructor
  · apply ge_of_tendsto H
    exact Eventually.of_forall fun n => by
      rw [Nat.add_comm,Function.iterate_add_apply]
      exact pos (mono.iterate t (enclose P mono lo _ hi a b sub sup n).1)
  · apply le_of_tendsto H
    exact Eventually.of_forall fun n => by
      rw [Nat.add_comm,Function.iterate_add_apply]
      exact pos (mono.iterate t (enclose P mono lo _ hi a b sub sup n).2)
end Envelope
