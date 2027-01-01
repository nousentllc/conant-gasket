import Entropy
namespace Lineage.Histogram
open Entropy
abbrev Data := List (Nat × Nat)
def N := 8^17
def K := 512
def counts (l : Data) := l.map Prod.fst
def lower (l : Data) := (l.map fun p => p.2*p.1).sum
def checks (l : Data) := l.all fun p => (p.1^K >>> p.2) == 1

theorem bracketed (l : Data) (h : checks l = true) :
    Bracket K (counts l) (lower l) (lower l + (counts l).sum) := by
  induction l with
  | nil => exact .nil
  | cons p l ih =>
    obtain ⟨n,b⟩ := p
    simp only [checks,List.all_cons,Bool.and_eq_true,beq_iff_eq,Nat.shiftRight_eq_div_pow] at h
    have pos := Nat.two_pow_pos b
    have hi : n^K / 2^b < 2 := by omega
    have lo : 1 ≤ n^K / 2^b := by omega
    have a := (Nat.le_div_iff_mul_le pos).mp lo
    have c := (Nat.div_lt_iff_lt_mul pos).mp hi
    rw [Nat.one_mul] at a
    rw [← Nat.pow_succ'] at c
    rw [show counts ((n,b)::l) = n :: counts l by rfl,
        show lower ((n,b)::l) = b*n+lower l by simp [lower],List.sum_cons,
        show b*n+lower l+(n+(counts l).sum) = (b+1)*n+(lower l+(counts l).sum)
          by rw [Nat.succ_mul]; omega]
    exact .cons a c (ih (by simpa [checks,Nat.shiftRight_eq_div_pow] using h.2))
def cert (l : Data) (b : Nat) := checks l && (counts l).sum == N && lower l == b

theorem order {x y : Data} {a b : Nat}
    (hx : cert x a = true) (hy : cert y b = true) (gap : a+N < b) :
    higher (counts x) (counts y) := by
  simp only [cert,Bool.and_eq_true,beq_iff_eq] at hx hy
  exact Entropy.compare (bracketed x hx.1.1) (bracketed y hy.1.1)
    (hx.1.2.trans hy.1.2.symm) (by rw [hx.2,hx.1.2,hy.2]; exact gap)
end Lineage.Histogram

namespace Lineage.Histogram
open Entropy
def tailOK (s : Nat) (p : Data) :=
  p.all fun t => decide (0 < t.2 ∧ t.2 < 8*t.1 ∧ t.1 ≤ s)

theorem shrink {s : Nat} {p : Data} (h : tailOK s p = true) :
    Shrinks (8*s) (scale 8 (counts p)) (p.map Prod.snd) := by
  induction p with
  | nil => exact .nil
  | cons v l ih =>
    change (_ && tailOK s l) = true at h
    have a := Bool.and_eq_true_iff.mp h
    have t : 0 < v.2 ∧ v.2 < 8*v.1 ∧ v.1 ≤ s := of_decide_eq_true a.1
    exact .cons (by change v.2 ≤ 8*v.1; omega) (by change 8*v.1 ≤ 8*s; omega) (ih a.2)

def bounds (r q u : Nat) (p : Data) :=
  p.all fun t => decide (0 < t.1 ∧ r*t.1 ≤ q*t.2 ∧ q*t.2 ≤ u*t.1)

theorem boundAt {r q u : Nat} {p : Data} (h : bounds r q u p = true)
    (x y : Nat) (atRow : (x,y) ∈ p) : 0 < x ∧ r*x ≤ q*y ∧ q*y ≤ u*x := by
  exact of_decide_eq_true (List.all_eq_true.mp h (x,y) atRow)
end Lineage.Histogram
