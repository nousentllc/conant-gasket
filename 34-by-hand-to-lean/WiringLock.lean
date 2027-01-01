import Mathlib
open Finset
/-! # Companion, Theorem 3.2: if no axis hears itself, no cell is ever silent

The `D` fields live on the cells of a grid.  A cut across axis `j` reads `F j`, copies all fields to both
halves, and then adds `g j l * (X_j + e) F_j` to every field `l` (equation (2) of the companion). -/
namespace WiringLock
variable {D : ℕ} {A : Type*} [CommRing A]

abbrev Pos (D : ℕ) := Fin D → ℕ
/-- `D` fields of colours. -/
abbrev Board (D : ℕ) (A : Type*) := Fin D → Pos D → A

/-- The cell that `q` comes from when axis `j` was cut. -/
def half (j : Fin D) (q : Pos D) : Pos D := Function.update q j (q j / 2)

/-- Running sum of `f` along axis `j` over the cells before `q`. -/
def X (j : Fin D) (f : Pos D → A) (q : Pos D) : A := ∑ t ∈ range (q j), f (Function.update q j t)

/-- One cut across axis `j`, with wiring `g`. -/
def cut (g : Fin D → Fin D → ℕ) (j : Fin D) (b : Board D A) : Board D A := fun l q =>
  b l (half j q) + (g j l : A) * (X j (b j) (half j q) + ((q j % 2 : ℕ) : A) * b j (half j q))

/-- The half of the cell `q` with digit `e`. -/
def child (j : Fin D) (e : Bool) (q : Pos D) : Pos D := Function.update q j (2 * q j + e.toNat)

/-- The axis of the cut at time `t` if every level uses the order `o`. -/
def axis (hD : 0 < D) (o : Equiv.Perm (Fin D)) (t : ℕ) : Fin D := o ⟨t % D, Nat.mod_lt _ hD⟩

/-- All fields at time `t`. -/
def boards (hD : 0 < D) (g : Fin D → Fin D → ℕ) (o : Equiv.Perm (Fin D)) (b : Board D A) : ℕ → Board D A
  | 0 => b
  | t + 1 => cut g (axis hD o t) (boards hD g o b t)

/-- The cell with address `w`, from the cell `q` at time `t`. -/
def go (hD : 0 < D) (o : Equiv.Perm (Fin D)) : ℕ → List Bool → Pos D → Pos D
  | _, [], q => q
  | t, e :: w, q => go hD o (t + 1) w (child (axis hD o t) e q)

/-- The cell with address `w` in the cube is silent: every sheet that will ever be inserted in it or below it
has colour `0`.  The sheet inserted at time `t` has the colour of the field of its axis. -/
def Silent (hD : 0 < D) (g : Fin D → Fin D → ℕ) (o : Equiv.Perm (Fin D)) (b : Board D A) (w : List Bool) : Prop :=
  ∀ u : List Bool, boards hD g o b (w ++ u).length (axis hD o (w ++ u).length) (go hD o 0 (w ++ u) 0) = 0

/-- How many cuts after axis `j` the axis `a` is cut. -/
def after (o : Equiv.Perm (Fin D)) (j a : Fin D) : ℕ := ((o.symm a).val + D - (o.symm j).val) % D

/-- Axis `j` hears itself: `g j a₁`, `g a₁ a₂`, …, `g a_r j` are odd for some axes `a₁, …, a_r` (`r ≥ 0`) that are
cut in this order after one cut across `j` and before the next. -/
def Hears (g : Fin D → Fin D → ℕ) (o : Equiv.Perm (Fin D)) (j : Fin D) : Prop :=
  ∃ as : List (Fin D), List.IsChain (fun a c => Odd (g a c)) (j :: (as ++ [j])) ∧
    as.Pairwise (fun a c => after o j a < after o j c) ∧ ∀ a ∈ as, a ≠ j

/-! ### Modulo two -/

/-- Equal values on the cells `2r` and `2r+1` of axis `i`. -/
def Paired (i : Fin D) (f : Pos D → ZMod 2) : Prop :=
  ∀ q r, f (Function.update q i (2 * r)) = f (Function.update q i (2 * r + 1))

theorem paired_half (j : Fin D) (f : Pos D → ZMod 2) : Paired j fun q => f (half j q) := by
  intro q r
  simp only [half, Function.update_idem, Function.update_self]
  rw [show 2 * r / 2 = r by omega, show (2 * r + 1) / 2 = r by omega]

theorem paired_half_ne {i j : Fin D} (ne : j ≠ i) {f : Pos D → ZMod 2} (h : Paired i f) :
    Paired i fun q => f (half j q) := by
  intro q r
  simp only [half, Function.update_of_ne ne]
  rw [Function.update_comm ne.symm, Function.update_comm ne.symm]
  exact h _ _

theorem paired_X {i j : Fin D} (ne : j ≠ i) {f : Pos D → ZMod 2} (h : Paired i f) : Paired i (X j f) := by
  intro q r
  simp only [X, Function.update_of_ne ne]
  refine Finset.sum_congr rfl fun t _ => ?_
  rw [Function.update_comm ne.symm, Function.update_comm ne.symm]
  exact h _ _

theorem even_cast {n : ℕ} (h : ¬ Odd n) : (n : ZMod 2) = 0 := by
  rw [ZMod.natCast_eq_zero_iff]; exact even_iff_two_dvd.1 (Nat.not_odd_iff_even.1 h)

/-- A cut across `i` itself leaves every field paired that it does not feed. -/
theorem cut_self (g : Fin D → Fin D → ℕ) (i l : Fin D) (b : Board D (ZMod 2)) (h : ¬ Odd (g i l)) :
    Paired i (cut g i b l) := by
  have e : cut g i b l = fun q => b l (half i q) := by
    funext q; rw [cut, even_cast h, zero_mul, add_zero]
  rw [e]; exact paired_half i (b l)

/-- A cut across another axis can only spoil a field that it feeds from a spoiled one. -/
theorem cut_other (g : Fin D → Fin D → ℕ) {i j : Fin D} (ne : j ≠ i) (l : Fin D) (b : Board D (ZMod 2))
    (hl : Paired i (b l)) (h : Odd (g j l) → Paired i (b j)) : Paired i (cut g j b l) := by
  intro q r
  by_cases o : Odd (g j l)
  · have hj := h o
    have a := paired_half_ne ne hl q r
    have c := paired_half_ne ne (paired_X ne hj) q r
    have d := paired_half_ne ne hj q r
    simp only at a c d
    simp only [cut, a, c, d, Function.update_of_ne ne]
  · simp only [cut, even_cast o, zero_mul, add_zero]
    exact paired_half_ne ne hl q r

/-- The running sum of a paired field. -/
theorem X_paired (j : Fin D) (f : Pos D → ZMod 2) (h : Paired j f) (q : Pos D) :
    X j f q = ((q j % 2 : ℕ) : ZMod 2) * f q := by
  have two : ∀ x : ZMod 2, x + x = 0 := by decide
  have key : ∀ k, ∑ t ∈ range k, f (Function.update q j t) = ((k % 2 : ℕ) : ZMod 2) * f (Function.update q j k) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Finset.sum_range_succ, ih]
      rcases Nat.mod_two_eq_zero_or_one k with c | c
      · rw [c, show (k + 1) % 2 = 1 by omega]
        have := h q (k / 2)
        rw [show 2 * (k / 2) = k by omega] at this
        simp [this]
      · rw [c, show (k + 1) % 2 = 0 by omega]; simp [two]
  rw [X, key, Function.update_eq_self]

section Order
variable (hD : 0 < D) (o : Equiv.Perm (Fin D))

theorem symm_axis (t : ℕ) : (o.symm (axis hD o t)).val = t % D := by simp [axis]

theorem after_axis (m t : ℕ) (ht : t < D) : after o (axis hD o m) (axis hD o (m + t)) = t := by
  have hm := Nat.mod_lt m hD
  rw [after, symm_axis, symm_axis, Nat.add_mod m t D, Nat.mod_eq_of_lt ht]
  by_cases h : m % D + t < D
  · rw [Nat.mod_eq_of_lt h, show m % D + t + D - m % D = t + D by omega, Nat.add_mod_right, Nat.mod_eq_of_lt ht]
  · have w : (m % D + t) % D = m % D + t - D := by
      rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]
    rw [w, show m % D + t - D + D - m % D = t by omega, Nat.mod_eq_of_lt ht]

theorem axis_again (m : ℕ) : axis hD o (m + D) = axis hD o m := by simp [axis]

theorem axis_ne (m t : ℕ) (h0 : 0 < t) (ht : t < D) : axis hD o (m + t) ≠ axis hD o m := by
  intro h
  have a := after_axis hD o m t ht
  have b := after_axis hD o m 0 hD
  rw [h] at a; rw [Nat.add_zero] at b; omega

/-- Each axis is cut once in every `D` cuts in a row. -/
theorem axis_onto (m : ℕ) (l : Fin D) : ∃ t < D, axis hD o (m + t) = l := by
  have hinj : Function.Injective fun t : Fin D => axis hD o (m + t.val) := by
    intro s t h
    have a := after_axis hD o m s.val s.isLt
    have b := after_axis hD o m t.val t.isLt
    simp only at h; rw [h] at a; exact Fin.ext (a.symm.trans b)
  obtain ⟨t, ht⟩ := (Finite.injective_iff_surjective.1 hinj) l
  exact ⟨t.val, t.isLt, ht⟩

/-- A field that is spoiled along `axis m` has been reached by a chain. -/
theorem chain_of_spoiled (g : Fin D → Fin D → ℕ) (b : Board D (ZMod 2)) (m t : ℕ) (ht : t < D) :
    ∀ l, ¬ Paired (axis hD o m) (boards hD g o b (m + t + 1) l) →
      ∃ as : List (Fin D), List.IsChain (fun a c => Odd (g a c)) (axis hD o m :: (as ++ [l])) ∧
        as.Pairwise (fun a c => after o (axis hD o m) a < after o (axis hD o m) c) ∧
        ∀ a ∈ as, a ≠ axis hD o m ∧ after o (axis hD o m) a ≤ t := by
  induction t with
  | zero =>
    intro l h
    have : Odd (g (axis hD o m) l) := by
      by_contra c; exact h (cut_self g _ l _ c)
    exact ⟨[], by simpa using this, List.Pairwise.nil, by simp⟩
  | succ t ih =>
    intro l h
    have ne := axis_ne hD o m (t + 1) (by omega) ht
    by_cases hl : Paired (axis hD o m) (boards hD g o b (m + t + 1) l)
    · have : Odd (g (axis hD o (m + (t + 1))) l) ∧
          ¬ Paired (axis hD o m) (boards hD g o b (m + t + 1) (axis hD o (m + (t + 1)))) := by
        by_contra c
        push Not at c
        exact h (cut_other g ne l _ hl c)
      obtain ⟨as, c1, c2, c3⟩ := ih (by omega) _ this.2
      refine ⟨as ++ [axis hD o (m + (t + 1))], ?_, ?_, ?_⟩
      · rw [List.append_assoc, ← List.cons_append] 
        rw [← List.cons_append] at c1
        rw [List.singleton_append, List.isChain_append_cons_cons]
        exact ⟨c1, this.1, List.isChain_singleton _⟩
      · rw [List.pairwise_append]
        refine ⟨c2, List.pairwise_singleton _ _, fun a ha c hc => ?_⟩
        rw [List.mem_singleton] at hc
        rw [hc, after_axis hD o m (t + 1) ht]
        have := (c3 a ha).2; omega
      · intro a ha
        rcases List.mem_append.1 ha with ha | ha
        · exact ⟨(c3 a ha).1, by have := (c3 a ha).2; omega⟩
        · rw [List.mem_singleton] at ha
          rw [ha]; exact ⟨ne, (after_axis hD o m (t + 1) ht).le⟩
    · obtain ⟨as, c1, c2, c3⟩ := ih (by omega) l hl
      exact ⟨as, c1, c2, fun a ha => ⟨(c3 a ha).1, by have := (c3 a ha).2; omega⟩⟩

/-- If axis `axis m` does not hear itself, the field it reads is paired along it at the next cut. -/
theorem paired_again (g : Fin D → Fin D → ℕ) (b : Board D (ZMod 2)) (m : ℕ) (h : ¬ Hears g o (axis hD o m)) :
    Paired (axis hD o m) (boards hD g o b (m + D) (axis hD o m)) := by
  by_contra c
  obtain ⟨as, c1, c2, c3⟩ := chain_of_spoiled hD o g b m (D - 1) (by omega) (axis hD o m)
    (by rwa [show m + (D - 1) + 1 = m + D by omega])
  exact h ⟨as, c1, c2, fun a ha => (c3 a ha).1⟩

theorem go_snoc (w : List Bool) (e : Bool) : ∀ (t : ℕ) (q : Pos D),
    go hD o t (w ++ [e]) q = child (axis hD o (t + w.length)) e (go hD o t w q) := by
  induction w with
  | nil => intro t q; rfl
  | cons d w ih =>
    intro t q
    rw [List.cons_append, go, ih, go, List.length_cons, show t + 1 + w.length = t + (w.length + 1) by omega]

/-- An axis that has not been cut yet has position `0`. -/
theorem go_zero (j : Fin D) (w : List Bool) (h : ∀ t < w.length, axis hD o t ≠ j) : go hD o 0 w 0 j = 0 := by
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton w e ih =>
    rw [go_snoc, child, Function.update_of_ne]
    · exact ih fun t ht => h t (by simp; omega)
    · rw [Nat.zero_add]; exact (h w.length (by simp)).symm

theorem half_child (j : Fin D) (e : Bool) (q : Pos D) : half j (child j e q) = q := by
  unfold half child
  rw [Function.update_self, Function.update_idem]
  have : (2 * q j + e.toNat) / 2 = q j := by have := Bool.toNat_lt e; omega
  rw [this, Function.update_eq_self]

/-- Along an address the fields of the cell follow an invertible linear map. -/
theorem local_step (g : Fin D → Fin D → ℕ) (hg : ∀ j, ¬ Hears g o j) (b : Board D (ZMod 2)) (w : List Bool)
    (e : Bool) : ∃ c : ZMod 2, ∀ l, boards hD g o b (w ++ [e]).length l (go hD o 0 (w ++ [e]) 0)
      = boards hD g o b w.length l (go hD o 0 w 0)
        + (g (axis hD o w.length) l : ZMod 2) * (c * boards hD g o b w.length (axis hD o w.length) (go hD o 0 w 0)) := by
  set j := axis hD o w.length with hj
  set q := go hD o 0 w 0 with hq
  have hX : X j (boards hD g o b w.length j) q = ((q j % 2 : ℕ) : ZMod 2) * boards hD g o b w.length j q := by
    rcases Nat.lt_or_ge w.length D with h | h
    · have z : q j = 0 := go_zero hD o j w fun t ht hc => by
        have a := axis_ne hD o t (w.length - t) (by omega) (by omega)
        rw [show t + (w.length - t) = w.length by omega] at a
        exact a hc.symm
      simp [X, z]
    · obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le' h
      have e1 : axis hD o m = j := by rw [hj, hm, axis_again]
      have := paired_again hD o g b m (hg _)
      rw [e1, ← hm] at this
      exact X_paired j _ this q
  refine ⟨((q j % 2 : ℕ) : ZMod 2) + ((e.toNat : ℕ) : ZMod 2), fun l => ?_⟩
  rw [go_snoc, Nat.zero_add, ← hj, ← hq, List.length_append, List.length_singleton]
  change cut g j (boards hD g o b w.length) l (child j e q) = _
  rw [cut, half_child, hX]
  have : child j e q j % 2 = e.toNat := by
    unfold child; rw [Function.update_self]; have := Bool.toNat_lt e; omega
  rw [this]; ring

/-- The fields of a cell never vanish together modulo two. -/
theorem alive (g : Fin D → Fin D → ℕ) (hg : ∀ j, ¬ Hears g o j) (b : Board D (ZMod 2)) (h0 : ∃ l, b l 0 ≠ 0)
    (w : List Bool) : ∃ l, boards hD g o b w.length l (go hD o 0 w 0) ≠ 0 := by
  induction w using List.reverseRecOn with
  | nil => exact h0
  | append_singleton w e ih =>
    by_contra! h
    obtain ⟨c, hc⟩ := local_step hD o g hg b w e
    set j := axis hD o w.length
    have hjj : (g j j : ZMod 2) = 0 := even_cast fun ho => hg j ⟨[], by simpa using ho, List.Pairwise.nil, by simp⟩
    have z : boards hD g o b w.length j (go hD o 0 w 0) = 0 := by
      have := hc j
      rw [h j, hjj, zero_mul, add_zero] at this; exact this.symm
    obtain ⟨l, hl⟩ := ih
    have := hc l
    rw [h l, z, mul_zero, mul_zero, add_zero] at this
    exact hl this.symm
end Order

/-- Reduction modulo two commutes with the cuts. -/
theorem boards_map {B : Type*} [CommRing B] (φ : A →+* B) (hD : 0 < D) (g : Fin D → Fin D → ℕ)
    (o : Equiv.Perm (Fin D)) (b : Board D A) (t : ℕ) :
    boards hD g o (fun l q => φ (b l q)) t = fun l q => φ (boards hD g o b t l q) := by
  induction t with
  | zero => rfl
  | succ t ih => funext l q; simp [boards, ih, cut, X, map_sum]

/-- **Companion, Theorem 3.2.**  Let every level cut the axes in the same order `o`, let `m` be even, and let
the cube start with all fields equal to `1` in its one cell.  If no axis hears itself, no cell is ever silent. -/
theorem wiring_lock (hD : 0 < D) (g : Fin D → Fin D → ℕ) (o : Equiv.Perm (Fin D)) (hg : ∀ j, ¬ Hears g o j)
    {m : ℕ} (hm : Even m) (b : Board D (ZMod m)) (hb : ∀ l, b l 0 = 1) (w : List Bool) : ¬ Silent hD g o b w := by
  intro hs
  let φ := ZMod.castHom (even_iff_two_dvd.1 hm) (ZMod 2)
  let b' : Board D (ZMod 2) := fun l q => φ (b l q)
  have hs' : ∀ u : List Bool,
      boards hD g o b' (w ++ u).length (axis hD o (w ++ u).length) (go hD o 0 (w ++ u) 0) = 0 := by
    intro u
    have := congrArg φ (hs u)
    rw [map_zero] at this
    rw [show b' = fun l q => φ (b l q) from rfl, boards_map]; exact this
  -- during a silent round nothing changes
  have still : ∀ u : List Bool, ∀ l, boards hD g o b' (w ++ u).length l (go hD o 0 (w ++ u) 0)
      = boards hD g o b' w.length l (go hD o 0 w 0) := by
    intro u l
    induction u using List.reverseRecOn with
    | nil => rw [List.append_nil]
    | append_singleton u e ih =>
      obtain ⟨c, hc⟩ := local_step hD o g hg b' (w ++ u) e
      rw [← List.append_assoc, hc l, hs' u, mul_zero, mul_zero, add_zero, ih]
  obtain ⟨l, hl⟩ := alive hD o g hg b' ⟨⟨0, hD⟩, by simp [b', hb]⟩ w
  obtain ⟨t, ht, hl'⟩ := axis_onto hD o w.length l
  apply hl
  have h1 := hs' (List.replicate t false)
  have h2 := still (List.replicate t false) l
  rw [List.length_append, List.length_replicate, hl'] at h1
  rw [List.length_append, List.length_replicate] at h2
  rw [← h2]; exact h1
end WiringLock
#print axioms WiringLock.wiring_lock
