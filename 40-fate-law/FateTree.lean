import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
/-! # Finite lists of vectors, as search trees of numbers -/
set_option linter.all false
namespace Fate

inductive T | e | n (l : T) (k : ℕ) (r : T)

/-- Search. -/
def T.mem : T → ℕ → Bool
  | .e, _ => false
  | .n l k r, x => bif Nat.blt x k then l.mem x else bif Nat.blt k x then r.mem x else true

def T.all (f : ℕ → Bool) : T → Bool
  | .e => true
  | .n l k r => f k && (l.all f && r.all f)

theorem T.of_all {f : ℕ → Bool} {t : T} (h : t.all f = true) {x : ℕ} (hx : t.mem x = true) : f x = true := by
  induction t with
  | e => simp [mem] at hx
  | n l k r hl hr =>
    simp only [all, Bool.and_eq_true] at h
    simp only [mem] at hx
    cases h1 : Nat.blt x k with
    | true => rw [h1] at hx; exact hl h.2.1 hx
    | false =>
      rw [h1] at hx
      cases h2 : Nat.blt k x with
      | true => rw [h2] at hx; exact hr h.2.2 hx
      | false =>
        have a : ¬ x < k := fun h' => by have : Nat.blt x k = true := by simpa using h'
                                         rw [h1] at this; cases this
        have b : ¬ k < x := fun h' => by have : Nat.blt k x = true := by simpa using h'
                                         rw [h2] at this; cases this
        obtain rfl : x = k := by omega
        exact h.1

/-- The first `k` digits of `n` in base `m`, and back. -/
def dec (m : ℕ) : ℕ → ℕ → List ℕ
  | 0, _ => []
  | k + 1, n => n % m :: dec m k (n / m)
def enc (m : ℕ) : List ℕ → ℕ
  | [] => 0
  | a :: l => a % m + m * enc m l

theorem dec_enc {m : ℕ} (hm : 0 < m) (l : List ℕ) : dec m l.length (enc m l) = l.map (· % m) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [List.length_cons, dec, enc, List.map_cons]
    rw [Nat.add_mul_mod_self_left, Nat.mod_mod, Nat.add_mul_div_left _ _ hm, Nat.div_eq_of_lt (Nat.mod_lt _ hm), zero_add, ih]

/-- The vector `l` is in the list `t`. -/
def Has (t : T) (m k : ℕ) (l : List (ZMod m)) : Prop := ∃ n, t.mem n = true ∧ l = (dec m k n).map Nat.cast

theorem Has.step {t t' : T} {m k k' : ℕ} (hm : 0 < m) {F : List ℕ → List ℕ} {F' : List (ZMod m) → List (ZMod m)}
    (hF : ∀ n, F' ((dec m k n).map Nat.cast) = (F (dec m k n)).map Nat.cast) (hk : ∀ n, (F (dec m k n)).length = k')
    (hc : t.all (fun n => t'.mem (enc m (F (dec m k n)))) = true) {l : List (ZMod m)} (h : Has t m k l) : Has t' m k' (F' l) := by
  obtain ⟨n, hn, rfl⟩ := h
  refine ⟨_, T.of_all hc hn, ?_⟩
  rw [hF, ← hk n, dec_enc hm, List.map_map]
  exact List.map_congr_left fun a _ => (ZMod.natCast_mod a m).symm

/-- The same for the four parts of a cell at once. -/
theorem Has.steps {t t' : T} {m k k' : ℕ} (hm : 0 < m) {F : ℕ → ℕ → List ℕ → List ℕ} {F' : ℕ → ℕ → List (ZMod m) → List (ZMod m)}
    (hF : ∀ n, ∀ e < 2, ∀ f < 2, F' e f ((dec m k n).map Nat.cast) = (F e f (dec m k n)).map Nat.cast)
    (hk : ∀ n, ∀ e < 2, ∀ f < 2, (F e f (dec m k n)).length = k')
    (hc : (t.all fun n => t'.mem (enc m (F 0 0 (dec m k n))) && (t'.mem (enc m (F 0 1 (dec m k n)))
      && (t'.mem (enc m (F 1 0 (dec m k n))) && t'.mem (enc m (F 1 1 (dec m k n)))))) = true)
    {l : List (ZMod m)} (h : Has t m k l) : ∀ e < 2, ∀ f < 2, Has t' m k' (F' e f l) := by
  obtain ⟨n, hn, rfl⟩ := h
  have c := T.of_all hc hn
  simp only [Bool.and_eq_true] at c
  intro e he f hf
  have c' : t'.mem (enc m (F e f (dec m k n))) = true := by
    interval_cases e <;> interval_cases f
    exacts [c.1, c.2.1, c.2.2.1, c.2.2.2]
  refine ⟨_, c', ?_⟩
  rw [hF n e he f hf, ← hk n e he f hf, dec_enc hm, List.map_map]
  exact List.map_congr_left fun a _ => (ZMod.natCast_mod a m).symm
end Fate
