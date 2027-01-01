import WiringLock
import CutOrder
/-! The ring wiring `1 → 2 → ⋯ → D → 1` of `WiringLock` is the cut of `Gasket.Grid`, on which Theorem 11.5 rests. -/
namespace WiringBridge
open Gasket Gasket.Grid WiringLock
variable {n : ℕ} {A : Type*} [CommRing A]

/-- The ring. -/
def ring (n : ℕ) : Fin n → Fin n → ℕ := fun j l => if SeedProof.inc n j.val = l.val then 1 else 0

theorem put_update (q : Machine.Orders n) (j : Fin n) (a : ℕ) : Machine.putAt q j a = Function.update q j a := by
  funext k; simp [Machine.putAt, Function.update_apply]

theorem sum_X (f : ℕ → ℕ) (k : ℕ) : Sheet.X f k = ∑ t ∈ Finset.range k, f t := by
  induction k with
  | zero => rfl
  | succ k ih => rw [Sheet.X, ih, Finset.sum_range_succ]

theorem same_cut (j : Fin n) (e : Bool) (s : Cell n) (l : Fin n) (q : Pos n) :
    (((visit j e s).1 l q : ℕ) : A) = cut (ring n) j (fun l q => ((s.1 l q : ℕ) : A)) l q := by
  have h2 : ∀ t, Function.update (Function.update q j (q j / 2)) j t = Function.update q j t := fun t =>
    Function.update_idem ..
  rw [CutOrder.visit_board]
  unfold CutOrder.stepB cut ring
  split
  · rw [addF, CutOrder.act_copy, CutOrder.act_add, sum_X]
    simp only [half, WiringLock.X, line, put_update, Function.update_self, h2, Nat.cast_one, one_mul]
    push_cast
    congr 2
    rcases Nat.mod_two_eq_zero_or_one (q j) with c | c <;> simp [c]
  · rw [CutOrder.act_copy, put_update]; simp [half]
end WiringBridge
#print axioms WiringBridge.same_cut
