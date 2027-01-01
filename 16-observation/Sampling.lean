import Init
namespace Sampling
variable {S E : Type}
-- r s e is an event probability scaled by a common denominator.
def moment (r : S → E → Int) (a : S → Int) (l : List S) (es : List E) : Int :=
  (l.map fun s => a s * (es.map (r s)).prod).sum

theorem step (r : S → E → Int) (a : S → Int) (l : List S) (e : E)
    (es : List E) (c : Int) :
    moment r (fun s => a s * (r s e - c)) l es =
      moment r a l (e::es) - c * moment r a l es := by
  induction l with
  | nil => simp [moment]
  | cons x l ih =>
    have id : ∀ u v w z : Int, u * (v - w) * z = u * (v * z) - w * (u * z) := by
      intro u v w z
      rw [Int.mul_sub, Int.sub_mul, Int.mul_assoc, Int.mul_comm u w, Int.mul_assoc]
    simp only [moment, List.map_cons, List.sum_cons, List.prod_cons] at *
    rw [id, ih, Int.mul_add]
    omega

-- One observation per competing state suffices when rows are distinct.
-- a is the signed difference in weights of two candidate populations.
theorem identify (r : S → E → Int) (t : S) (l : List S) (a : S → Int)
    (sep : ∀ s ∈ l, ∃ e, r t e ≠ r s e)
    (h : ∀ es : List E, es.length ≤ l.length → moment r a (t::l) es = 0) :
    a t = 0 := by
  induction l generalizing a with
  | nil => simpa [moment] using h [] (by simp)
  | cons s l ih =>
    obtain ⟨e, he⟩ := sep s (by simp)
    have m : ∀ es : List E, es.length ≤ l.length →
        moment r (fun x => a x * (r x e - r s e)) (t::l) es = 0 := by
      intro es le
      have z := step r a (t::s::l) e es (r s e)
      rw [h (e::es) (by simpa using le), h es (by simp; omega)] at z
      simpa [moment] using z
    have a0 := ih _ (fun x hx => sep x (by simp [hx])) m
    exact (Int.mul_eq_zero.mp a0).resolve_right (by omega)
end Sampling
