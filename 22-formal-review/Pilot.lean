import Entropy
namespace Lineage.Entropy
def lower (K : Nat) : List Nat → Nat
| [] => 0
| n::l => (n^K).log2 * n + lower K l
theorem bracketLower (K : Nat) (xs : List Nat) (pos : ∀ n ∈ xs, n ≠ 0) :
    Bracket K xs (lower K xs) (lower K xs + xs.sum) := by
  induction xs with
  | nil => exact .nil
  | cons x xs ih =>
    have h : 0 < x^K := Nat.pow_pos (Nat.pos_of_ne_zero (pos x (by simp)))
    have u := ih (fun n hn => pos n (by simp [hn]))
    simp only [lower,List.sum_cons]
    rw [show (x^K).log2*x+lower K xs+(x+xs.sum)=((x^K).log2+1)*x+(lower K xs+xs.sum)
      by rw [Nat.succ_mul]; omega]
    exact .cons (Nat.log2_self_le (by omega)) Nat.lt_log2_self u


-- A common mass and precision for all levels 0..17.
def N := 8^17
def K := 512
def cert (xs : List Nat) (b : Nat) :=
  xs.all (· != 0) && xs.sum == N && lower K xs == b

theorem valid {x : List Nat} {b : Nat} (h : cert x b = true) :
    x.sum = N ∧ Bracket K x b (b+N) := by
  simp [cert,List.all_eq_true] at h
  obtain ⟨⟨p,s⟩,e⟩ := h
  exact ⟨s,by rw [← e,← s]; exact bracketLower K x p⟩

theorem order {x y : List Nat} {a b : Nat}
    (hx : cert x a = true) (hy : cert y b = true) (gap : a+N < b) :
    higher x y :=
  compare (valid hx).2 (valid hy).2 ((valid hx).1.trans (valid hy).1.symm) gap
end Lineage.Entropy
