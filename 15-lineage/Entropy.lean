import Std
/- H(c) = log₂ N - log₂ (∏ cᵢ^cᵢ) / N. Compare distributions
at a common denominator using only natural-number arithmetic. -/
namespace Lineage.Entropy
def mass (n : Nat) := n^n
def prod (l : List Nat) := (l.map mass).prod

theorem bern (a k : Nat) :
    (a+1)^(k+1) ≤ (a+1)*a^k + k*(a+1)^k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have p := Nat.pow_le_pow_left (Nat.le_succ a) k
    have p' := Nat.mul_le_mul_left (a+1) p
    have u := Nat.mul_le_mul_left (a+1) ih
    simp only [Nat.pow_succ] at p' u ⊢
    grind

theorem strict (n : Nat) : mass (n+1)*mass (n+1) < mass n*mass (n+2) := by
  let a := n*(n+2)
  let x := (n+1)^2
  have hx : a+1 = x := by unfold a x; simp only [Nat.pow_succ,Nat.pow_zero]; grind
  have h := bern a n
  rw [hx,Nat.pow_succ] at h
  have g : x*x + n*((n+2)^2) < x*((n+2)^2) := by
    unfold x; simp only [Nat.pow_succ,Nat.pow_zero]; grind
  have p : 0 < x^n := Nat.pow_pos (by unfold x; exact Nat.pow_pos (by omega))
  have q := Nat.mul_lt_mul_of_pos_left g p
  have u := Nat.mul_le_mul_right ((n+2)^2) h
  have z : x^n*x < a^n*(n+2)^2 := by
    apply Nat.lt_of_mul_lt_mul_left (a:=x)
    grind
  unfold mass
  rw [← Nat.mul_pow,← Nat.pow_two, Nat.pow_succ x n] -- normalize below
  unfold a at z
  rw [Nat.mul_pow] at z
  rw [Nat.pow_add (n+2)]
  rw [← Nat.mul_assoc (n^n)]; exact z

theorem ratios (a b : Nat) (hab : a ≤ b) :
    mass (a+1)*mass b ≤ mass a*mass (b+1) := by
  induction hab with
  | refl => exact Nat.le_of_eq (Nat.mul_comm _ _)
  | @step b _ ih =>
    have p : 0 < mass b := by
      by_cases e : b=0
      · subst b; decide
      exact Nat.pow_pos (by omega)
    apply Nat.le_of_mul_le_mul_left _ p
    have u := Nat.mul_le_mul_right (mass (b+1)) ih
    have v := Nat.mul_le_mul_left (mass a) (Nat.le_of_lt (strict b))
    grind

theorem transfer (s a b : Nat) (ab : a ≤ b) (bs : b ≤ s) :
    mass s * mass b ≤ mass (s+(b-a)) * mass a := by
  induction ab generalizing s with
  | refl => simp
  | @step b hab ih =>
    have le : a ≤ b := hab
    have z := ratios b s (by omega)
    have h := ih (s+1) (by omega)
    rw [show s+(b+1-a)=s+1+(b-a) by omega]
    exact Nat.le_trans (by rw [Nat.mul_comm,Nat.mul_comm (mass (s+1))]; exact z) h

inductive Shrinks (cap : Nat) : List Nat → List Nat → Prop where
| nil : Shrinks cap [] []
| cons {x y xs ys} : y ≤ x → x ≤ cap → Shrinks cap xs ys → Shrinks cap (x::xs) (y::ys)

theorem concentrate (cap s : Nat) (before after : List Nat)
    (h : Shrinks cap before after) (hs : cap ≤ s) :
    after.sum ≤ before.sum ∧
    mass s * prod before ≤ mass (s+(before.sum-after.sum)) * prod after := by
  induction h generalizing s with
  | nil => simp
  | @cons x y xs ys a1 a2 _ ih =>
    obtain ⟨le,p⟩ := ih (s+(x-y)) (by omega)
    have u := Nat.mul_le_mul_right (prod xs) (transfer s y x a1 (by omega))
    have v := Nat.mul_le_mul_right (mass y) p
    simp only [List.sum_cons]
    refine ⟨by omega,?_⟩
    rw [show s+(x+xs.sum-(y+ys.sum))=s+(x-y)+(xs.sum-ys.sum) by omega]
    have eq (n : Nat) (l : List Nat) : prod (n::l) = mass n * prod l := by simp [prod]
    rw [eq,eq]; grind
end Lineage.Entropy

namespace Lineage.Entropy
-- K is a precision multiplier.  Avoid constructing the huge products themselves.
inductive Bracket (K : Nat) : List Nat → Nat → Nat → Prop where
| nil : Bracket K [] 0 0
| cons {n b l u xs} : 2^b ≤ n^K → n^K < 2^(b+1) →
    Bracket K xs l u → Bracket K (n::xs) (b*n+l) ((b+1)*n+u)

theorem bracket {K l u : Nat} {xs : List Nat} (h : Bracket K xs l u) :
    2^l ≤ (prod xs)^K ∧ (prod xs)^K ≤ 2^u := by
  induction h with
  | nil => simp [prod]
  | @cons n b l u xs h1 h2 _ ih =>
    have eq : prod (n::xs) = mass n * prod xs := by simp [prod]
    rw [eq,mass,Nat.mul_pow,← Nat.pow_mul,Nat.mul_comm n K,Nat.pow_mul,
      Nat.pow_add,Nat.pow_add,Nat.pow_mul,Nat.pow_mul]
    exact ⟨Nat.mul_le_mul (Nat.pow_le_pow_left h1 n) ih.1,
      Nat.mul_le_mul (Nat.pow_le_pow_left (Nat.le_of_lt h2) n) ih.2⟩

def higher (x y : List Nat) := x.sum = y.sum ∧ prod x < prod y

theorem compare {x y : List Nat} {K a b c d : Nat}
    (sx : Bracket K x a b) (sy : Bracket K y c d) (sum : x.sum = y.sum)
    (gap : b < c) : higher x y := by
  have t := Nat.lt_of_le_of_lt (bracket sx).2
    (Nat.lt_of_lt_of_le (Nat.pow_lt_pow_right (by decide : 1 < 2) gap) (bracket sy).1)
  refine ⟨sum,?_⟩
  exact Nat.lt_of_not_ge (fun h => Nat.not_le_of_lt t (Nat.pow_le_pow_left h K))

def scale (b : Nat) (x : List Nat) := x.map (b * ·)

theorem scaling (b : Nat) (x : List Nat) :
    prod (scale b x) = b^(b*x.sum) * (prod x)^b := by
  induction x with
  | nil => simp [scale,prod]
  | cons a x ih =>
    have eq (n : Nat) (l : List Nat) : prod (n::l) = mass n * prod l := by simp [prod]
    rw [show scale b (a::x) = b*a::scale b x from rfl,eq,eq,ih,List.sum_cons,Nat.mul_add,
      Nat.pow_add,Nat.mul_pow,mass,mass,Nat.mul_pow,← Nat.pow_mul,Nat.mul_comm a b]
    ac_rfl
end Lineage.Entropy
