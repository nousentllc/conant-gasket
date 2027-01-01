import Entropy
namespace Lineage.Growth
variable {I : Type}
-- Each list records the multiset of live parents of one daughter type.
def advance (parents : I → List I) (v : I → Nat) (i : I) :=
  ((parents i).map v).sum

def counts (parents : I → List I) (seed : I → Nat) : Nat → I → Nat
| 0 => seed
| k+1 => advance parents (counts parents seed k)

def total (L : List I) (v : I → Nat) := (L.map v).sum

theorem combine (L : List I) (a b : Nat) (v w : I → Nat)
    (h : ∀ i, a*v i ≤ b*w i) : a * total L v ≤ b * total L w := by
  unfold total
  induction L with
  | nil => simp
  | cons i L ih =>
    simp only [List.map_cons,List.sum_cons,Nat.mul_add]
    exact Nat.add_le_add (h i) ih

variable (P : I → List I) (v : I → Nat)

theorem propagate (a b t : Nat)
    (hyp : ∀ i, a*counts P v t i ≤ b*counts P v (t+1) i)
    (k : Nat) (i : I) :
    a*counts P v (t+k) i ≤ b*counts P v (t+k+1) i := by
  induction k generalizing i with
  | zero => exact hyp i
  | succ k ih => exact combine (P i) a b _ _ ih

theorem ratio (a b t : Nat)
    (hyp : ∀ i, a*counts P v t i ≤ b*counts P v (t+1) i)
    (L : List I) (k : Nat) :
    a^k * total L (counts P v t) ≤ b^k * total L (counts P v (t+k)) := by
  induction k with
  | zero => exact Nat.le_refl _
  | succ k ih =>
    have z := combine L _ _ _ _ (propagate P v a b t hyp k)
    have g := Nat.mul_le_mul_left a ih
    have u := Nat.mul_le_mul_left (b^k) z
    simp only [Nat.pow_succ]
    grind

theorem upperStep (a b t : Nat)
    (hyp : ∀ i, b*counts P v (t+1) i ≤ a*counts P v t i)
    (k : Nat) (i : I) :
    b*counts P v (t+k+1) i ≤ a*counts P v (t+k) i := by
  induction k generalizing i with
  | zero => exact hyp i
  | succ k ih => exact combine (P i) b a _ _ ih

theorem ceiling (a b t : Nat)
    (hyp : ∀ i, b*counts P v (t+1) i ≤ a*counts P v t i)
    (L : List I) (k : Nat) :
    b^k * total L (counts P v (t+k)) ≤ a^k * total L (counts P v t) := by
  induction k with
  | zero => exact Nat.le_refl _
  | succ k ih =>
    have z := combine L _ _ _ _ (upperStep P v a b t hyp k)
    have g := Nat.mul_le_mul_left a ih
    have u := Nat.mul_le_mul_left (b^k) z
    simp only [Nat.pow_succ]
    grind

def grouped (parts : List (List I)) (w : I → Nat) :=
  parts.map fun L => total L w

theorem entropyStep (B t s : Nat)
    (hyp : ∀ i, counts P v (t+1) i ≤ B*counts P v t i)
    (parts : List (List I)) (cap : ∀ L ∈ parts, total L (counts P v t) ≤ s)
    (k : Nat) :
    let old := Entropy.scale B (grouped parts (counts P v (t+k)))
    let new := grouped parts (counts P v (t+k+1))
    let sink := B^(k+1)*s
    new.sum ≤ old.sum ∧ Entropy.mass sink * Entropy.prod old ≤
      Entropy.mass (sink+(old.sum-new.sum)) * Entropy.prod new := by
  have h (i : I) : 1*counts P v (t+1) i ≤ B*counts P v t i := by simpa using hyp i
  apply Entropy.concentrate (B^(k+1)*s) _ _ _ _ (Nat.le_refl _)
  induction parts with
  | nil => exact .nil
  | cons L parts ih =>
    have a := combine L _ _ _ _ (upperStep P v B 1 t h k)
    rw [Nat.one_mul] at a
    have c := ceiling P v B 1 t h L k
    rw [Nat.one_pow,Nat.one_mul] at c
    have le := Nat.le_trans c (Nat.mul_le_mul_left _ (cap L (by simp)))
    have u := Nat.mul_le_mul_left B le
    rw [Nat.pow_succ]
    exact .cons a (by rw [Nat.mul_comm (B^k),Nat.mul_assoc]; exact u)
      (ih (fun l t => cap l (by simp [t])))
end Lineage.Growth
