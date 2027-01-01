import Init

/- Finite count versions. No analytic entropy theorem is asserted here. -/
namespace Memory

abbrev Pop (α : Type) := α → Int
abbrev Test (α β : Type) := α → β → Int
def mass {α : Type} (xs : List α) (p : Pop α) : Int :=
  (xs.map p).sum
def law {α β : Type} (xs : List α) (K : Test α β) (p : Pop α) (y : β) : Int :=
  mass xs (fun x => p x * K x y)
def pos (a : Int) := if 0 ≤ a then a else 0
def neg (a : Int) := if 0 ≤ a then 0 else -a

variable {α β γ : Type}

theorem subLaw (xs : List α) (K : Test α β) (p q : Pop α) (y : β) :
    law xs K (fun x => p x - q x) y = law xs K p y - law xs K q y := by
  induction xs with
  | nil => simp [law,mass]
  | cons x xs ih =>
    simp only [law,mass,List.map_cons,List.sum_cons,Int.sub_mul] at ih ⊢
    omega

theorem blind (xs : List α) (K : Test α β) (p q : Pop α) :
    (∀ y, law xs K p y = law xs K q y) ↔
    ∀ y, law xs K (fun x => p x - q x) y = 0 := by
  simp only [subLaw]
  constructor <;> intro h y <;> specialize h y <;> omega

theorem split (a : Int) :
    pos a - neg a = a ∧ 0 ≤ pos a ∧ 0 ≤ neg a ∧ (pos a = 0 ∨ neg a = 0) := by
  unfold pos neg
  by_cases h : 0 ≤ a <;> simp [h] <;> omega

theorem equalSize (xs : List α) (w : Pop α) (h : mass xs w = 0) :
    mass xs (fun x => pos (w x)) = mass xs (fun x => neg (w x)) := by
  have aux : ∀ l : List α, mass l (fun x => pos (w x)) -
      mass l (fun x => neg (w x)) = mass l w := by
    intro l
    induction l with
    | nil => simp [mass]
    | cons x l ih =>
      have a := (split (w x)).1
      simp only [mass,List.map_cons,List.sum_cons] at ih ⊢
      omega
  have eq := aux xs
  omega

theorem massLaw (xs : List α) (K : Test α β) (w : Pop α)
    (y : β) (unit : ∀ x, K x y = 1) : law xs K w y = mass xs w := by
  simp [law,unit]

-- y₀ can be the empty word. A nonzero entry on the list makes both
-- equal-size parts nonempty by nonnegativity and disjointness.
theorem hiddenBit (xs : List α) (K : Test α β) (w : Pop α)
    (y₀ : β) (unit : ∀ x, K x y₀ = 1) (h : ∀ y, law xs K w y = 0) :
    ∃ p q : Pop α, mass xs p = mass xs q ∧
      (∀ y, law xs K p y = law xs K q y) ∧
      ∀ x, p x - q x = w x ∧ 0 ≤ p x ∧ 0 ≤ q x ∧ (p x = 0 ∨ q x = 0) := by
  have hm := h y₀
  rw [massLaw xs K w y₀ unit] at hm
  refine ⟨fun x => pos (w x),fun x => neg (w x),equalSize xs w hm,?_,fun x => split (w x)⟩
  apply (blind xs K _ _).mpr
  have eq : (fun x => pos (w x) - neg (w x)) = w := funext (fun x => (split (w x)).1)
  rw [eq]
  exact h

theorem postprocess (ys : List β) (R : Test β γ) (p q : Pop β)
    (h : ∀ y, p y = q y) (z : γ) : law ys R p z = law ys R q z := by
  rw [funext h]

def mix (a b h o : Int) := a*h + b*o

theorem mixLaw (a b h o u v : Int) :
    mix a b h o - mix a b u v = mix a b (h-u) (o-v) := by
  simp only [mix,Int.mul_sub]
  omega

theorem twoLabels (a b c d h o : Int) (det : a*d - b*c ≠ 0)
    (p : mix a b h o = 0) (q : mix c d h o = 0) : h = 0 ∧ o = 0 := by
  unfold mix at p q
  have e : (a*d-b*c)*h = 0 := by
    have r : (a*d-b*c)*h = d*(a*h+b*o) - b*(c*h+d*o) := by grind
    rw [r, p, q]; simp
  have f : (a*d-b*c)*o = 0 := by
    have r : (a*d-b*c)*o = a*(c*h+d*o) - c*(a*h+b*o) := by grind
    rw [r, p, q]; simp
  exact ⟨(Int.mul_eq_zero.mp e).resolve_left det, (Int.mul_eq_zero.mp f).resolve_left det⟩

end Memory
