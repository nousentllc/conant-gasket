import Std

/-!
# Binary control on cyclic coordinates

A directed addition copies the source by XOR into the target. A relation R
can permit other transitions as well. Only its reflexivity, transitivity,
and the two specified families of additions are used.
-/

namespace Gasket

abbrev Vec (n : Nat) := Fin n → Bool

def gate {n : Nat} (i j : Fin n) (x : Vec n) : Vec n :=
  fun k => if k = j then x k ^^ x i else x k

variable {n : Nat}

/-- Away from the diagonal, a directed addition is its own inverse. -/
theorem gate_twice (i j : Fin n) (h : i ≠ j) (x : Vec n) :
    gate i j (gate i j x) = x := by
  funext k
  by_cases hk : k = j
  · subst k
    simp [gate, h]
  · simp [gate, hk]

/-- A four-step commutator realizes a directed addition along a path
of length two, provided all three vertices are distinct. -/
theorem gate_commutator (i j k : Fin n) (hij : i ≠ j) (hjk : j ≠ k) (hik : i ≠ k)
    (x : Vec n) :
    gate j k (gate i j (gate j k (gate i j x))) = gate i k x := by
  funext p
  by_cases hpk : p = k
  · subst p
    simp [gate, hij, hjk, hik, Ne.symm hjk]
    <;> cases x i <;> cases x j <;> cases x k <;> rfl
  · by_cases hpj : p = j
    · subst p
      simp [gate, hij, hjk, hik]
    · simp [gate, hpk, hpj]

/-- An empty path on the diagonal, an available addition elsewhere.
The distinction avoids assuming a destructive self-addition. -/
private def Linked (R : Vec n → Vec n → Prop) (i j : Fin n) : Prop :=
  i = j ∨ ∀ x, R x (gate i j x)

private theorem linked_trans {R : Vec n → Vec n → Prop}
    (htrans : ∀ x y z, R x y → R y z → R x z)
    {i j k : Fin n} (a : Linked R i j) (b : Linked R j k) : Linked R i k := by
  by_cases hij : i = j
  · subst j
    exact b
  by_cases hjk : j = k
  · subst k
    exact a
  by_cases hik : i = k
  · exact Or.inl hik
  have f := Or.resolve_left a hij
  have g := Or.resolve_left b hjk
  right
  intro x
  rw [← gate_commutator i j k hij hjk hik x]
  exact htrans _ _ _ (f x)
    (htrans _ _ _ (g _) (htrans _ _ _ (f _) (g _)))

/-- Walk d positions clockwise, allowing wraparound. -/
private def walk (i : Fin n) (d : Nat) : Fin n :=
  ⟨(i.val + d) % n, Nat.mod_lt _ (by have := i.isLt; omega)⟩

private def Stride (R : Vec n → Vec n → Prop) (d : Nat) : Prop :=
  ∀ i : Fin n, Linked R i (walk i d)

private theorem stride_add {R : Vec n → Vec n → Prop}
    (htrans : ∀ x y z, R x y → R y z → R x z)
    {a b : Nat} (f : Stride R a) (g : Stride R b) : Stride R (a+b) := by
  intro i
  have hw : walk (walk i a) b = walk i (a+b) := by
    apply Fin.ext
    change ((i.val + a) % n + b) % n = (i.val + (a+b)) % n
    rw [Nat.mod_add_mod, Nat.add_assoc]
  rw [← hw]
  exact linked_trans htrans (f i) (g _)

private theorem stride_mul {R : Vec n → Vec n → Prop}
    (htrans : ∀ x y z, R x y → R y z → R x z)
    {d : Nat} (f : Stride R d) (m : Nat) : Stride R (m*d) := by
  induction m with
  | zero =>
      intro i
      left
      apply Fin.ext
      simp [walk, Nat.mod_eq_of_lt i.isLt]
  | succ m ih =>
      rw [Nat.succ_mul]
      exact stride_add htrans ih f

private theorem all_gates {R : Vec n → Vec n → Prop}
    (htrans : ∀ x y z, R x y → R y z → R x z)
    (s : Stride R (n+1)) (i j : Fin n) (hij : i ≠ j) (x : Vec n) :
    R x (gate i j x) := by
  have unit : Stride R 1 := by
    intro a
    have hw : walk a 1 = walk a (n+1) := by
      apply Fin.ext
      change (a.val + 1) % n = (a.val + (n+1)) % n
      rw [show a.val + (n+1) = n + (a.val+1) by omega, Nat.add_mod_left]
    rw [hw]
    exact s _
  have l := stride_mul htrans unit (n - i.val + j.val) i
  have hw : walk i ((n - i.val + j.val) * 1) = j := by
    apply Fin.ext
    change (i.val + ((n - i.val + j.val) * 1)) % n = j.val
    have := i.isLt
    rw [show i.val + ((n - i.val + j.val) * 1) = n + j.val by omega,
        Nat.add_mod_left, Nat.mod_eq_of_lt j.isLt]
  rw [hw] at l
  exact (Or.resolve_left l hij) x

private def fill (x : Vec n) (m : Nat) : Vec n :=
  fun i => if i.val < m then true else x i

/-- Keep a true source bit fixed and fill the remaining positions one by one.
Each step admits a reverse step by the very same addition. -/
private theorem fill_step {R : Vec n → Vec n → Prop}
    (hrefl : ∀ x, R x x)
    (g : ∀ i j, i ≠ j → ∀ x, R x (gate i j x))
    (x : Vec n) (i : Fin n) (hi : x i = true) (m : Nat) :
    R (fill x m) (fill x (m+1)) ∧ R (fill x (m+1)) (fill x m) := by
  by_cases hm : m < n
  · let j : Fin n := ⟨m,hm⟩
    have hj : j.val = m := rfl
    by_cases h : x j = true
    · have same : fill x (m+1) = fill x m := by
        funext k
        by_cases he : k.val = m
        · have e : k = j := Fin.ext (he.trans hj.symm)
          subst k
          simp [fill,h]
        · have lt : k.val < m+1 ↔ k.val < m := by omega
          simp only [fill,lt]
      rw [same]
      exact ⟨hrefl _,hrefl _⟩
    · have hij : i ≠ j := by intro e; exact h (e ▸ hi)
      have keep : fill x m i = true := by simp [fill,hi]
      have diff : fill x (m+1) = gate i j (fill x m) := by
        funext k
        by_cases he : k = j
        · subst k
          rw [gate, ite_eq_left rfl, keep]
          simp [fill,hj,Bool.eq_false_iff.mpr h]
        · have hn : k.val ≠ m := fun e => he (Fin.ext (e.trans hj.symm))
          have lt : k.val < m+1 ↔ k.val < m := by omega
          rw [gate, ite_eq_right he]
          simp only [fill,lt]
      rw [diff]
      have back := g i j hij (gate i j (fill x m))
      rw [gate_twice i j hij] at back
      exact ⟨g i j hij _, back⟩
  · have same : fill x (m+1) = fill x m := by
      funext k
      have := k.isLt
      simp [fill, show k.val < m by omega, show k.val < m+1 by omega]
    rw [same]
    exact ⟨hrefl _,hrefl _⟩

private theorem via_ones {R : Vec n → Vec n → Prop}
    (hrefl : ∀ x, R x x)
    (htrans : ∀ x y z, R x y → R y z → R x z)
    (g : ∀ i j, i ≠ j → ∀ x, R x (gate i j x))
    (x : Vec n) (hx : x ≠ fun _ => false) :
    R x (fun _ => true) ∧ R (fun _ => true) x := by
  have nonempty : ∃ i, x i = true := by
    by_cases h : ∃ i, x i = true
    · exact h
    exfalso
    apply hx
    funext k
    exact Bool.eq_false_iff.mpr (fun ht => h ⟨k,ht⟩)
  obtain ⟨i,hi⟩ := nonempty
  have all (m : Nat) : R x (fill x m) ∧ R (fill x m) x := by
    induction m with
    | zero =>
        have empty : fill x 0 = x := by funext k; simp [fill]
        rw [empty]
        exact ⟨hrefl _,hrefl _⟩
    | succ m ih =>
        obtain ⟨f,b⟩ := fill_step hrefl g x i hi m
        exact ⟨htrans _ _ _ ih.1 f, htrans _ _ _ b ih.2⟩
  have last : fill x n = (fun _ => true) := by
    funext k
    simp [fill,k.isLt]
  rw [← last]
  exact all n

private theorem control_from_stride {R : Vec n → Vec n → Prop}
    (hrefl : ∀ x, R x x)
    (htrans : ∀ x y z, R x y → R y z → R x z)
    (s : Stride R (n+1)) (x y : Vec n)
    (hx : x ≠ fun _ => false) (hy : y ≠ fun _ => false) : R x y := by
  have g := all_gates htrans s
  exact htrans _ _ _ (via_ones hrefl htrans g x hx).1
    (via_ones hrefl htrans g y hy).2

/-- A cycle of odd length needs only the distance-two additions. -/
theorem control_odd (_hn : 3 ≤ n) (R : Vec n → Vec n → Prop)
    (hrefl : ∀ x, R x x)
    (htrans : ∀ x y z, R x y → R y z → R x z)
    (h₂ : ∀ (x : Vec n) (i j : Fin n),
      j.val = (i.val + 2) % n → R x (gate i j x))
    (hodd : n % 2 = 1) (x y : Vec n)
    (hx : x ≠ fun _ => false) (hy : y ≠ fun _ => false) : R x y := by
  have two : Stride R 2 := fun i => Or.inr (fun z => h₂ z i _ rfl)
  have s := stride_mul htrans two ((n+1)/2)
  rw [show (n+1)/2 * 2 = n+1 by omega] at s
  exact control_from_stride hrefl htrans s x y hx hy

/-- Control between arbitrary nonzero vectors in every dimension n ≥ 3.
For odd n use only stride two. For even n combine one stride three
with (n-2)/2 strides two, obtaining a net stride of one modulo n. -/
theorem control (hn : 3 ≤ n) (R : Vec n → Vec n → Prop)
    (hrefl : ∀ x, R x x)
    (htrans : ∀ x y z, R x y → R y z → R x z)
    (h₂ : ∀ (x : Vec n) (i j : Fin n),
      j.val = (i.val + 2) % n → R x (gate i j x))
    (h₃ : 4 ≤ n → ∀ (x : Vec n) (i j : Fin n),
      j.val = (i.val + 3) % n → R x (gate i j x))
    (x y : Vec n) (hx : x ≠ fun _ => false) (hy : y ≠ fun _ => false) :
    R x y := by
  by_cases hodd : n % 2 = 1
  · exact control_odd hn R hrefl htrans h₂ hodd x y hx hy
  have two : Stride R 2 := fun i => Or.inr (fun z => h₂ z i _ rfl)
  have three : Stride R 3 := fun i => Or.inr (fun z => h₃ (by omega) z i _ rfl)
  have s := stride_add htrans (stride_mul htrans two ((n-2)/2)) three
  rw [show (n-2)/2 * 2 + 3 = n+1 by omega] at s
  exact control_from_stride hrefl htrans s x y hx hy

end Gasket
