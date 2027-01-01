import Sampling
namespace Sampling
variable {S E : Type}
-- Integer event columns, including the constant via the empty moment.
-- A row basis of r points containing t provides the first-order hypothesis.
def detects (r : S → E → Int) (t : S) (core : List S) :=
  ∀ b : S → Int, (∀ w : List E, w.length ≤ 1 → moment r b core w = 0) → b t = 0

theorem extendBasis (r : S → E → Int) (t : S) (core extra : List S)
    (base : detects r t core) (sep : ∀ s ∈ extra, ∃ e, r t e ≠ r s e)
    (a : S → Int)
    (h : ∀ w : List E, w.length ≤ extra.length + 1 →
      moment r a (extra ++ core) w = 0) : a t = 0 := by
  induction extra generalizing a with
  | nil => exact base a h
  | cons s l ih =>
    obtain ⟨e, he⟩ := sep s (by simp)
    have m : ∀ w : List E, w.length ≤ l.length + 1 →
        moment r (fun x => a x * (r x e - r s e)) (l ++ core) w = 0 := by
      intro w le
      have z := step r a ((s::l) ++ core) e w (r s e)
      rw [h (e::w) (by simpa using le), h w (by simp; omega)] at z
      simpa [moment] using z
    have a0 := ih (fun x hx => sep x (by simp [hx])) _ m
    exact (Int.mul_eq_zero.mp a0).resolve_right (by omega)

theorem nMinusRank (r : S → E → Int) (t : S) (core extra : List S)
    (n rank : Nat) (hn : n = (extra ++ core).length) (hr : rank = core.length)
    (base : detects r t core) (sep : ∀ s ∈ extra, ∃ e, r t e ≠ r s e)
    (a : S → Int)
    (h : ∀ w : List E, w.length ≤ n - rank + 1 →
      moment r a (extra ++ core) w = 0) : a t = 0 := by
  apply extendBasis r t core extra base sep a
  intro w le
  apply h
  rw [List.length_append] at hn
  omega
end Sampling
