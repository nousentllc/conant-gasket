import Init
namespace Designs
variable {S : Type}
-- Left and right daughters. f and g are suffix event counts.
structure Fork (S : Type) where
  bit : S → Bool
  L : S → S
  R : S → S

def independent (T : Fork S) (f g : S → Int) (i : S) :=
  (f (T.L i)+f (T.R i)) * (g (T.L i)+g (T.R i))
def opposite (T : Fork S) (f g : S → Int) (i : S) :=
  f (T.L i)*g (T.R i) + f (T.R i)*g (T.L i)
def lift (T : Fork S) (f : S → Int) (i : S) := f (T.L i)+f (T.R i)
def score (T : Fork S) (l : List S) (w : S → Int) (b : Bool) (f : S → Int) :=
  (l.map fun i => if T.bit i == b then w i * f i else 0).sum

theorem split (T : Fork S) (l : List S) (w : S → Int) (b : Bool) (f g : S → Int) :
    score T l w b (independent T f g) = score T l w b (opposite T f g) +
    score T l w b (lift T (fun i => f i * g i)) := by
  induction l with
  | nil => simp [score]
  | cons i l ih =>
    simp only [score,List.map_cons,List.sum_cons] at *
    rw [ih]
    by_cases h : T.bit i == b
    · simp only [h, ↓reduceIte, independent,opposite,lift]
      grind
    · simp [h]

theorem pairTest (T : Fork S) (l : List S) (w : S → Int) (b : Bool) (f g : S → Int)
    (h : score T l w b (independent T f g) = 0) :
    score T l w b (opposite T f g) = 0 ↔
    score T l w b (lift T (fun i => f i * g i)) = 0 := by
  rw [split] at h
  omega
end Designs

namespace Designs
variable {S : Type}
def total (l : List S) (p : S → Int) := (l.map p).sum
def pay (l : List S) (p g : S → Int) := total l (fun i => p i * g i)
theorem range (l : List S) (p g : S → Int)
    (hp : ∀ i, 0 ≤ p i) (hg : ∀ i, 0 ≤ g i ∧ g i ≤ 3) :
    0 ≤ pay l p g ∧ pay l p g ≤ 3 * total l p := by
  induction l with
  | nil => simp [pay,total]
  | cons i l ih =>
    have lo := Int.mul_nonneg (hp i) (hg i).1
    have hi := Int.mul_le_mul_of_nonneg_left (hg i).2 (hp i)
    simp only [pay,total,List.map_cons,List.sum_cons] at *
    omega

theorem gap (l : List S) (p q g : S → Int) (s : S)
    (hp : ∀ i, 0 ≤ p i) (hq : ∀ i, 0 ≤ q i)
    (hg : ∀ i, 0 ≤ g i ∧ g i ≤ 3) (mass : total l p = total l q)
    (cert : 16*(p s - q s) = pay l p g - pay l q g) :
    -(3 * total l p) ≤ 16*(p s - q s) ∧ 16*(p s - q s) ≤ 3 * total l p := by
  have := range l p g hp hg
  have := range l q g hq hg
  omega
end Designs
