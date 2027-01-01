import ConantGasket.Order2

/-!
# `b ≡ 2 (mod 4)`: two or four colours, and the exceptional family

* `universal_four`: with four colours a fixed address of `16` digits is always a bubble
  (Theorem 6.8, Case 3).
* `never_white`: if `8 ∣ m` and `b ≡ 2 (mod 4)`, a fixed cell of the blank page contains no bubble at
  any scale (Theorem 8.2, last part, now for all such `b` and `m`).
-/

open Finset

namespace Conant

variable {A : Type*} [CommRing A]

/-- The `18` sums of order at most `2`. -/
@[ext] structure L (A : Type*) where
  (p00 p01 p02 p10 p11 p12 p20 p21 p22 r00 r01 r02 r10 r11 r12 r20 r21 r22 : A)
deriving DecidableEq

def low (v : St A) : L A :=
  ⟨v.p 0 0, v.p 0 1, v.p 0 2, v.p 1 0, v.p 1 1, v.p 1 2, v.p 2 0, v.p 2 1, v.p 2 2,
   v.r 0 0, v.r 0 1, v.r 0 2, v.r 1 0, v.r 1 1, v.r 1 2, v.r 2 0, v.r 2 1, v.r 2 2⟩

/-- The law of motion of the `18` sums, valid when `b³ = b²` in the ring.  `b2, b3` stand for the
binomials of `b`, `e2, e3, f2, f3` for those of the digits. -/
def L.child (b b2 b3 e e2 e3 f f2 f3 : A) (v : L A) : L A :=
  let t0 := fun r0 p0 p1 : A => r0 + e * p0 + (b - 1) * p1
  let t1 := fun r0 r1 p0 p1 p2 : A => e * r0 + b * r1 + e2 * p0 + (b2 + b * e - e) * p1 + (b ^ 2 - b) * p2
  let t2 := fun r0 r1 r2 p0 p1 p2 : A => e2 * r0 + (b2 + b * e) * r1 + b ^ 2 * r2 + e3 * p0
    + (b3 + b2 * e + b * e2 - e2) * p1 + (2 * b * b2 + b ^ 2 * e - (b2 + b * e)) * p2
  let u1 := fun p0 p1 : A => e * p0 + b * p1
  let u2 := fun p0 p1 p2 : A => e2 * p0 + (b2 + b * e) * p1 + b ^ 2 * p2
  let r1 := fun x0 x1 : A => f * x0 + b * x1
  let r2 := fun x0 x1 x2 : A => f2 * x0 + (b2 + b * f) * x1 + b ^ 2 * x2
  let q0 := fun y0 x0 x1 : A => y0 + f * x0 + (b - 1) * x1
  let q1 := fun y0 y1 x0 x1 x2 : A => f * y0 + b * y1 + f2 * x0 + (b2 + b * f - f) * x1 + (b ^ 2 - b) * x2
  let q2 := fun y0 y1 y2 x0 x1 x2 : A => f2 * y0 + (b2 + b * f) * y1 + b ^ 2 * y2 + f3 * x0
    + (b3 + b2 * f + b * f2 - f2) * x1 + (2 * b * b2 + b ^ 2 * f - (b2 + b * f)) * x2
  let t00 := t0 v.r00 v.p00 v.p10
  let t01 := t0 v.r01 v.p01 v.p11
  let t02 := t0 v.r02 v.p02 v.p12
  let t10 := t1 v.r00 v.r10 v.p00 v.p10 v.p20
  let t11 := t1 v.r01 v.r11 v.p01 v.p11 v.p21
  let t12 := t1 v.r02 v.r12 v.p02 v.p12 v.p22
  let t20 := t2 v.r00 v.r10 v.r20 v.p00 v.p10 v.p20
  let t21 := t2 v.r01 v.r11 v.r21 v.p01 v.p11 v.p21
  let t22 := t2 v.r02 v.r12 v.r22 v.p02 v.p12 v.p22
  let u10 := u1 v.p00 v.p10
  let u11 := u1 v.p01 v.p11
  let u12 := u1 v.p02 v.p12
  let u20 := u2 v.p00 v.p10 v.p20
  let u21 := u2 v.p01 v.p11 v.p21
  let u22 := u2 v.p02 v.p12 v.p22
  ⟨q0 v.p00 t00 t01, q1 v.p00 v.p01 t00 t01 t02, q2 v.p00 v.p01 v.p02 t00 t01 t02,
   q0 u10 t10 t11, q1 u10 u11 t10 t11 t12, q2 u10 u11 u12 t10 t11 t12,
   q0 u20 t20 t21, q1 u20 u21 t20 t21 t22, q2 u20 u21 u22 t20 t21 t22,
   t00, r1 t00 t01, r2 t00 t01 t02, t10, r1 t10 t11, r2 t10 t11 t12, t20, r1 t20 t21, r2 t20 t21 t22⟩

theorem low_child_eq {b : ℕ} (h : (b : A) ^ 3 - b ^ 2 = 0) (e f : ℕ) (v : St A) :
    low (v.child b e f) = (low v).child (b : A) ((b.choose 2 : ℕ) : A) ((b.choose 3 : ℕ) : A)
      (e : A) ((e.choose 2 : ℕ) : A) ((e.choose 3 : ℕ) : A)
      (f : A) ((f.choose 2 : ℕ) : A) ((f.choose 3 : ℕ) : A) := by
  ext <;> simp only [low, L.child, St.cr0, St.cr1, St.cr2, St.cp0, St.cp1, St.cp2, St.t0, St.t1,
    St.t2, St.u0, St.u1, St.u2, h, zero_mul, add_zero]

/-! ### Linear algebra of the `18` sums -/

namespace L

/-- `x • u + w`. -/
def lin (x : A) (u w : L A) : L A :=
  ⟨x * u.p00 + w.p00, x * u.p01 + w.p01, x * u.p02 + w.p02, x * u.p10 + w.p10, x * u.p11 + w.p11,
   x * u.p12 + w.p12, x * u.p20 + w.p20, x * u.p21 + w.p21, x * u.p22 + w.p22,
   x * u.r00 + w.r00, x * u.r01 + w.r01, x * u.r02 + w.r02, x * u.r10 + w.r10, x * u.r11 + w.r11,
   x * u.r12 + w.r12, x * u.r20 + w.r20, x * u.r21 + w.r21, x * u.r22 + w.r22⟩

theorem child_lin (b b2 b3 e e2 e3 f f2 f3 x : A) (u w : L A) :
    (lin x u w).child b b2 b3 e e2 e3 f f2 f3
      = lin x (u.child b b2 b3 e e2 e3 f f2 f3) (w.child b b2 b3 e e2 e3 f f2 f3) := by
  ext <;> simp only [lin, child] <;> ring

/-- The `18` sums carried along an address. -/
def go (b b2 b3 : A) (ds : List (ℕ × ℕ)) (v : L A) : L A :=
  ds.foldl (fun v d => v.child b b2 b3 (d.1 : A) ((d.1.choose 2 : ℕ) : A) ((d.1.choose 3 : ℕ) : A)
    (d.2 : A) ((d.2.choose 2 : ℕ) : A) ((d.2.choose 3 : ℕ) : A)) v

theorem go_lin (b b2 b3 x : A) (ds : List (ℕ × ℕ)) (u w : L A) :
    (lin x u w).go b b2 b3 ds = lin x (u.go b b2 b3 ds) (w.go b b2 b3 ds) := by
  induction ds generalizing u w with
  | nil => rfl
  | cons d ds ih => simp only [go, List.foldl_cons, child_lin]; exact ih _ _

/-- The unit vectors. -/
def basis : List (L A) :=
  [⟨1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0⟩, ⟨0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0⟩,
   ⟨0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0⟩, ⟨0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0⟩,
   ⟨0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0⟩, ⟨0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0⟩,
   ⟨0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0⟩, ⟨0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0⟩,
   ⟨0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0⟩, ⟨0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0⟩,
   ⟨0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0⟩, ⟨0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0⟩,
   ⟨0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0⟩, ⟨0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0⟩,
   ⟨0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0⟩, ⟨0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0⟩,
   ⟨0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0⟩, ⟨0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1⟩]

def coords (v : L A) : List A :=
  [v.p00, v.p01, v.p02, v.p10, v.p11, v.p12, v.p20, v.p21, v.p22,
   v.r00, v.r01, v.r02, v.r10, v.r11, v.r12, v.r20, v.r21, v.r22]

theorem eq_foldr (v : L A) : v = (v.coords.zip basis).foldr (fun x w => lin x.1 x.2 w)
    ⟨0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0⟩ := by
  ext <;> simp [coords, basis, lin]

theorem go_zero (b b2 b3 : A) (ds : List (ℕ × ℕ)) : (⟨0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0⟩ : L A).go b b2 b3 ds = ⟨0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0⟩ := by
  induction ds with
  | nil => rfl
  | cons d ds ih =>
    have : ∀ e e2 e3 f f2 f3 : A, (⟨0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0⟩ : L A).child b b2 b3 e e2 e3 f f2 f3 = ⟨0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0⟩ := by
      intro e e2 e3 f f2 f3; ext <;> simp [child]
    rw [go, List.foldl_cons, ← go, this, ih]

/-- To check a linear condition after an address it is enough to check the unit vectors. -/
theorem check (b b2 b3 : A) (ds : List (ℕ × ℕ)) (Q : L A → Prop)
    (h0 : Q ⟨0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0⟩)
    (hQ : ∀ x u w, Q u → Q w → Q (lin x u w)) (hb : ∀ u ∈ (basis : List (L A)), Q (u.go b b2 b3 ds))
    (v : L A) : Q (v.go b b2 b3 ds) := by
  have hz := go_zero b b2 b3 ds
  have : ∀ l : List (A × L A), (∀ x ∈ l, Q (x.2.go b b2 b3 ds)) →
      Q ((l.foldr (fun x w => lin x.1 x.2 w) ⟨0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0⟩).go b b2 b3 ds) := by
    intro l
    induction l with
    | nil => intro _; rw [List.foldr_nil, hz]; exact h0
    | cons x l ih =>
      intro h
      rw [List.foldr_cons, go_lin]
      exact hQ _ _ _ (h x (by simp)) (ih fun y hy => h y (by simp [hy]))
  rw [eq_foldr v]
  exact this _ fun x hx => hb _ (List.of_mem_zip hx).2

end L

theorem low_go {b : ℕ} (h : (b : A) ^ 3 - b ^ 2 = 0) (ds : List (ℕ × ℕ)) (v : St A) :
    low (v.go b ds) = (low v).go (b : A) ((b.choose 2 : ℕ) : A) ((b.choose 3 : ℕ) : A) ds := by
  induction ds generalizing v with
  | nil => rfl
  | cons d ds ih => simp only [St.go, L.go, List.foldl_cons, ← low_child_eq h]; exact ih _

/-! ### Four colours -/

/-- The tally vanishes and all other sums except `X²Y²P` are even. -/
def Good (v : L A) : Prop :=
  (v.p00 = 0 ∧ v.p01 = 0 ∧ v.p10 = 0 ∧ v.p11 = 0 ∧ v.r00 = 0 ∧ v.r01 = 0) ∧
  (2 * v.p02 = 0 ∧ 2 * v.p12 = 0 ∧ 2 * v.p20 = 0 ∧ 2 * v.p21 = 0 ∧ 2 * v.r02 = 0 ∧ 2 * v.r10 = 0 ∧
    2 * v.r11 = 0 ∧ 2 * v.r12 = 0 ∧ 2 * v.r20 = 0 ∧ 2 * v.r21 = 0 ∧ 2 * v.r22 = 0)

instance (v : L (ZMod 4)) : Decidable (Good v) := by unfold Good; infer_instance

theorem Good.lin (x : A) {u w : L A} (hu : Good u) (hw : Good w) : Good (L.lin x u w) := by
  obtain ⟨⟨a1, a2, a3, a4, a5, a6⟩, b1, b2, b3, b4, b5, b6, b7, b8, b9, b10, b11⟩ := hu
  obtain ⟨⟨c1, c2, c3, c4, c5, c6⟩, d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11⟩ := hw
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp only [L.lin]
  · linear_combination x * a1 + c1
  · linear_combination x * a2 + c2
  · linear_combination x * a3 + c3
  · linear_combination x * a4 + c4
  · linear_combination x * a5 + c5
  · linear_combination x * a6 + c6
  · linear_combination x * b1 + d1
  · linear_combination x * b2 + d2
  · linear_combination x * b3 + d3
  · linear_combination x * b4 + d4
  · linear_combination x * b5 + d5
  · linear_combination x * b6 + d6
  · linear_combination x * b7 + d7
  · linear_combination x * b8 + d8
  · linear_combination x * b9 + d9
  · linear_combination x * b10 + d10
  · linear_combination x * b11 + d11

theorem Good.child (h4 : (4 : A) = 0) (b2 b3 e e2 e3 f f2 f3 : A) {v : L A} (h : Good v) :
    Good (v.child 2 b2 b3 e e2 e3 f f2 f3) := by
  obtain ⟨⟨a1, a2, a3, a4, a5, a6⟩, c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11⟩ := h
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp only [L.child, a1, a2, a3, a4, a5, a6] <;> grind

/-- The address of `16` digits for four colours. -/
def four : List (ℕ × ℕ) :=
  [(0,0),(0,1),(0,0),(1,1),(0,1),(0,1),(1,1),(0,0),(0,0),(0,0),(0,1),(0,0),(1,1),(0,1),(0,1),(1,1)]

theorem four_check : ∀ b2 : ZMod 4, b2 = 1 ∨ b2 = 3 →
    ∀ u ∈ (L.basis : List (L (ZMod 4))), Good (u.go 2 b2 0 four) := by decide +kernel

theorem binom_mod_four {b : ℕ} (hb : b % 4 = 2) : ((b : ℕ) : ZMod 4) = 2 ∧
    (((b.choose 2 : ℕ) : ZMod 4) = 1 ∨ ((b.choose 2 : ℕ) : ZMod 4) = 3) ∧
    ((b.choose 3 : ℕ) : ZMod 4) = 0 := by
  obtain ⟨k, rfl⟩ : ∃ k, b = 4 * k + 2 := ⟨b / 4, by omega⟩
  have h4 : ((4 : ℕ) : ZMod 4) = 0 := by decide
  have c2 : (4 * k + 2).choose 2 = (2 * k + 1) * (4 * k + 1) := by
    rw [Nat.choose_two_right]
    rw [show (4 * k + 2) * (4 * k + 2 - 1) = 2 * ((2 * k + 1) * (4 * k + 1)) by
      rw [show 4 * k + 2 - 1 = 4 * k + 1 by omega]; ring]
    exact Nat.mul_div_cancel_left _ (by norm_num)
  have c3 : (4 * k + 2).choose 3 * 3 = (4 * k + 2).choose 2 * (4 * k) := by
    have := Nat.choose_succ_right_eq (4 * k + 2) 2
    simpa using this
  refine ⟨by push_cast; rw [show (4 : ZMod 4) = 0 from h4]; ring, ?_, ?_⟩
  · rw [c2]
    have : (((2 * k + 1) * (4 * k + 1) : ℕ) : ZMod 4) = 2 * (k : ZMod 4) + 1 := by
      push_cast; rw [show (4 : ZMod 4) = 0 from h4]; ring
    rw [this]
    generalize (k : ZMod 4) = x
    revert x; decide
  · have := congrArg (Nat.cast : ℕ → ZMod 4) c3
    push_cast at this
    rw [show (4 : ZMod 4) = 0 from h4, zero_mul, mul_zero] at this
    generalize (((4 * k + 2).choose 3 : ℕ) : ZMod 4) = x at this ⊢
    revert x; decide

/-- **Theorem 6.8, Case 3**: four colours, `b ≡ 2 (mod 4)`. -/
theorem universal_four {b : ℕ} (hb : b % 4 = 2) : Universal b (ZMod 4) four := by
  have hb2 : 2 ≤ b := by omega
  obtain ⟨e1, e2, e3⟩ := binom_mod_four hb
  have h3 : ((b : ℕ) : ZMod 4) ^ 3 - (b : ZMod 4) ^ 2 = 0 := by rw [e1]; decide
  have hd : Digits b four := by simp [Digits, four]; omega
  refine ⟨hd, fun s p q => ?_⟩
  refine (bubble_iff_quiet hb2 _ _ _).2 (quiet_of_invariant (fun s p q => Good (low (st s p q))) ?_ ?_
    (by omega) ?_)
  · rintro s p q ⟨⟨h1, h2, h3, h4, h5, h6⟩, -⟩
    refine ⟨h1, fun e _ => ?_⟩
    have h1' : (st s p q).p 0 0 = 0 := h1
    have h3' : (st s p q).p 1 0 = 0 := h3
    have h5' : (st s p q).r 0 0 = 0 := h5
    rw [T_st, h1', h3', h5']; ring
  · intro s p q e f he hf h
    rw [st_step he hf, low_child_eq h3, e1]
    exact h.child (by decide) _ _ _ _ _ _ _ _
  · rw [st_go four hd, low_go h3, e1, e3]
    exact L.check _ _ _ four Good (by decide) (fun x u w => Good.lin x) (four_check _ e2) _

/-! ### The exceptional family -/

theorem S_iter_hom {B : Type*} [CommRing B] (φ : A →+* B) (F : ℕ → A) (j q : ℕ) :
    S^[j] (fun k => φ (F k)) q = φ (S^[j] F q) := by
  induction j generalizing q with
  | zero => rfl
  | succ j ih => simp only [S_iter_succ, S, ih, map_sum]

theorem st_map {B : Type*} [CommRing B] (φ : A →+* B) (s : Pic A) (p q : ℕ) :
    st (s.map φ) p q = (st s p q).map φ := by
  have hP : ∀ l, (s.map φ).P l = fun k => φ (s.P l k) := by
    intro l; funext k; simp [Pic.P, Pic.map]
  have hR : ∀ l, (s.map φ).R l = fun k => φ (s.R l k) := by
    intro l; funext k; simp [Pic.R, Pic.map]
  ext a c
  · change S^[a] (fun l => S^[c] ((s.map φ).P l) q) p = φ _
    simp only [hP, S_iter_hom]; rfl
  · change S^[a] (fun l => S^[c] ((s.map φ).R l) q) p = φ _
    simp only [hR, S_iter_hom]; rfl

/-- Modulo `2`, all sums of order at most `2` vanish except `z = X²Y²P`. -/
def settled : L (ZMod 2) := ⟨0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0⟩

theorem settled_child : ∀ e e2 e3 f f2 f3 : ZMod 2,
    settled.child 0 1 0 e e2 e3 f f2 f3 = settled := by decide +kernel

theorem low_blank : low (st (blank A) 0 0) = ⟨1,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0⟩ := by
  ext <;> simp [low, st, S, S_iter_succ, blank, Pic.P, Pic.R]

/-- The address of the cell `[5/8, 11/16] × [3/8, 7/16]` for `b = 2`: the first quarter of `B₁`. -/
def dark : List (ℕ × ℕ) := [(1, 0), (0, 1), (1, 1), (0, 0)]

theorem dark_settled : (⟨1,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0⟩ : L (ZMod 2)).go 0 1 0 dark = settled := by
  decide +kernel

theorem binom_mod_two {b : ℕ} (hb : b % 4 = 2) : ((b : ℕ) : ZMod 2) = 0 ∧
    ((b.choose 2 : ℕ) : ZMod 2) = 1 ∧ ((b.choose 3 : ℕ) : ZMod 2) = 0 := by
  obtain ⟨h1, h2, h3⟩ := binom_mod_four hb
  let φ := ZMod.castHom (show 2 ∣ 4 by norm_num) (ZMod 2)
  refine ⟨?_, ?_, ?_⟩
  · rw [← map_natCast φ, h1]; decide
  · rw [← map_natCast φ]; rcases h2 with h2 | h2 <;> rw [h2] <;> decide
  · rw [← map_natCast φ, h3]; decide

/-- At every cell inside the dark cell of the blank page `z` is odd. -/
theorem z_odd {b : ℕ} (hb : b % 4 = 2) (n x y : ℕ)
    (hin : Inside b n (goX b 0 dark) (goY b 0 dark) x y) :
    low (st (levels b (blank (ZMod 2)) (4 + n)) x y) = settled := by
  obtain ⟨e1, e2, e3⟩ := binom_mod_two hb
  have h3 : ((b : ℕ) : ZMod 2) ^ 3 - (b : ZMod 2) ^ 2 = 0 := by rw [e1]; decide
  have hb0 : 0 < b := by omega
  induction n generalizing x y with
  | zero =>
    obtain ⟨rfl, rfl⟩ : x = goX b 0 dark ∧ y = goY b 0 dark := by
      obtain ⟨h1, h2⟩ := hin; simpa using And.intro h1 h2
    have hd : Digits b dark := by simp [Digits, dark]; omega
    have := st_go dark hd (blank (ZMod 2)) 0 0
    rw [show 4 + 0 = dark.length from rfl, this, low_go h3, low_blank, e1, e2, e3, dark_settled]
  | succ n ih =>
    have := ih _ _ hin.parent
    rw [← Nat.add_assoc, levels_succ, ← digits_eq b x, ← digits_eq b y,
      st_step (Nat.mod_lt _ hb0) (Nat.mod_lt _ hb0), low_child_eq h3, this, e1, e2, e3, settled_child]

/-- **Theorem 8.2, last part.**  Let `b ≡ 2 (mod 4)` and `8 ∣ m`.  From a blank page there is a cell
at level `4` that contains no bubble at any scale. -/
theorem never_white {b m : ℕ} (hb : b % 4 = 2) (hm : 8 ∣ m) (n x y : ℕ)
    (hin : Inside b n (goX b 0 dark) (goY b 0 dark) x y) :
    ¬ Bubble b (levels b (blank (ZMod m)) (4 + n)) x y := by
  intro hB
  have hb0 : 0 < b := by omega
  have h8 := hB.map (ZMod.castHom hm (ZMod 8))
  rw [← levels_map, blank_map] at h8
  have b8 : ((b : ℕ) : ZMod 8) = 2 ∨ ((b : ℕ) : ZMod 8) = 6 := by
    obtain ⟨k, rfl⟩ : ∃ k, b = 4 * k + 2 := ⟨b / 4, by omega⟩
    push_cast; generalize (k : ZMod 8) = x; revert x; decide
  have hu : IsUnit (((b : ℕ) : ZMod 8) - 1) := by
    rcases b8 with h | h <;> rw [h]
    · exact ⟨⟨1, 1, by decide, by decide⟩, by decide⟩
    · exact ⟨⟨5, 5, by decide, by decide⟩, by decide⟩
  obtain ⟨d, hd⟩ := bubble_z (by omega) hu h8
  have hi : Inside b d x y (b ^ d * x) (b ^ d * y) := by
    have : 0 < b ^ d := pow_pos hb0 d
    exact ⟨Nat.mul_div_cancel_left _ this, Nat.mul_div_cancel_left _ this⟩
  have hz := hd d le_rfl _ _ hi
  rw [← levels_add] at hz
  have hodd := z_odd hb (n + d) _ _ (hin.trans hi)
  rw [← Nat.add_assoc] at hodd
  let φ := ZMod.castHom (show 2 ∣ 8 by norm_num) (ZMod 2)
  rw [← blank_map φ, levels_map, st_map] at hodd
  have h1 : φ ((st (levels b (blank (ZMod 8)) (4 + n + d)) (b ^ d * x) (b ^ d * y)).p 2 2) = 1 :=
    congrArg L.p22 hodd
  generalize (st (levels b (blank (ZMod 8)) (4 + n + d)) (b ^ d * x) (b ^ d * y)).p 2 2 = z at hz h1
  have key : ∀ z : ZMod 8, 4 * z = 0 → φ z = 1 → False := by decide
  refine key z ?_ h1
  rcases b8 with h | h <;> rw [h] at hz
  · exact hz
  · rw [← hz]; congr 1

end Conant
