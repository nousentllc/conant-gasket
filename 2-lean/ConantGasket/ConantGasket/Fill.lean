import ConantGasket.Tally

/-!
# Persistence, forced bubbles, and filling

* `persistence`: if `m ∣ b` and the six sums of a cell vanish, it is a bubble (Theorem 3.1).
* `B1_bubble`, `B2_bubble`: the two big white squares of Conant's gasket (Theorem 3.2).
* `forced_bubble`: Theorem 6.7.
* `share_tendsto_one`: if `m` is squarefree and all its primes divide `b`, then in every cell of every
  doodle the bubbles fill the whole area in the limit (part of Theorem 6.8).
-/

open Finset

namespace Conant

variable {A : Type*} [CommRing A]

/-! ### Addresses -/

/-- Column reached from column `p` along a list of digit pairs. -/
def goX (b : ℕ) (p : ℕ) (ds : List (ℕ × ℕ)) : ℕ := ds.foldl (fun x d => b * x + d.1) p
/-- Row reached from row `q` along a list of digit pairs. -/
def goY (b : ℕ) (q : ℕ) (ds : List (ℕ × ℕ)) : ℕ := ds.foldl (fun y d => b * y + d.2) q

/-- All digits are smaller than `b`. -/
def Digits (b : ℕ) (ds : List (ℕ × ℕ)) : Prop := ∀ d ∈ ds, d.1 < b ∧ d.2 < b

theorem inside_go {b : ℕ} (ds : List (ℕ × ℕ)) (hd : Digits b ds) (p q : ℕ) :
    Inside b ds.length p q (goX b p ds) (goY b q ds) := by
  induction ds generalizing p q with
  | nil => exact inside_zero b p q
  | cons d ds ih =>
    have h1 := (inside_zero b p q).child (hd d (by simp)).1 (hd d (by simp)).2
    have h2 := ih (fun x hx => hd x (by simp [hx])) (b * p + d.1) (b * q + d.2)
    have := h1.trans h2
    rw [List.length_cons, Nat.add_comm ds.length 1]; exact this

/-- The tally carried along an address. -/
def Tally.go (b : ℕ) (ds : List (ℕ × ℕ)) (t : Tally A) : Tally A :=
  ds.foldl (fun t d => t.child (tri A b) d.1 d.2 (tri A d.1) (tri A d.2)) t

theorem tally_go {b : ℕ} (h0 : (b : A) = 0) (ds : List (ℕ × ℕ)) (hd : Digits b ds) (s : Pic A)
    (p q : ℕ) :
    tally (levels b s ds.length) (goX b p ds) (goY b q ds) = (tally s p q).go b ds := by
  induction ds generalizing s p q with
  | nil => rfl
  | cons d ds ih =>
    have h := ih (fun x hx => hd x (by simp [hx])) (step b s) (b * p + d.1) (b * q + d.2)
    rw [tally_step h0 (hd d (by simp)).1 (hd d (by simp)).2] at h
    rw [List.length_cons, Nat.add_comm, levels_add]
    exact h

/-! ### Persistence -/

/-- The zero tally. -/
def Tally.zero (A : Type*) [CommRing A] : Tally A := ⟨0, 0, 0, 0, 0, 0⟩

theorem quiet_of_tally {b : ℕ} (hb : 0 < b) (h0 : (b : A) = 0) {s : Pic A} {p q : ℕ}
    (h : tally s p q = Tally.zero A) : Quiet b s p q := by
  refine quiet_of_invariant (fun s p q => tally s p q = Tally.zero A) ?_ ?_ hb h
  · intro s p q h
    simp only [tally, Tally.zero, Tally.mk.injEq] at h
    obtain ⟨h1, h2, h3, -⟩ := h
    exact ⟨h1, fun e _ => by simp [T, h1, h2, h3]⟩
  · intro s p q e f he hf h
    rw [tally_step h0 he hf, h]
    ext <;> simp [Tally.child, Tally.zero]

/-- **Persistence (Theorem 3.1), for every `b` and every `m ∣ b`.**  If the six sums of a cell are
`0`, no line strictly inside it is ever drawn, at any later level. -/
theorem persistence {b : ℕ} (hb : 2 ≤ b) (h0 : (b : A) = 0) {s : Pic A} {p q : ℕ}
    (h : tally s p q = Tally.zero A) : Bubble b s p q :=
  (bubble_iff_quiet hb s p q).2 (quiet_of_tally (by omega) h0 h)

theorem tally_blank : tally (blank A) 0 0 = ⟨1, 1, 0, 0, 0, 0⟩ := by
  simp [tally, blank, Pic.P, Pic.R, X, Y]

theorem bubble_go {b : ℕ} (hb : 2 ≤ b) (h0 : (b : A) = 0) (ds : List (ℕ × ℕ)) (hd : Digits b ds)
    (s : Pic A) (p q : ℕ) (h : (tally s p q).go b ds = Tally.zero A) :
    Bubble b (levels b s ds.length) (goX b p ds) (goY b q ds) :=
  persistence hb h0 (by rw [tally_go h0 ds hd, h])

/-- **`B₁ = [5/8, 6/8] × [3/8, 4/8]`** of Conant's gasket is never entered. -/
theorem B1_bubble : Bubble 2 (levels 2 (blank (ZMod 2)) 3) 5 3 :=
  bubble_go le_rfl (by decide) [(1, 0), (0, 1), (1, 1)] (by simp [Digits]) _ 0 0
    (by rw [tally_blank]; decide)

/-- **`B₂ = [6/8, 7/8] × [7/8, 1]`** of Conant's gasket is never entered. -/
theorem B2_bubble : Bubble 2 (levels 2 (blank (ZMod 2)) 3) 6 7 :=
  bubble_go le_rfl (by decide) [(1, 1), (1, 1), (0, 1)] (by simp [Digits]) _ 0 0
    (by rw [tally_blank]; decide)

/-! ### Forced bubbles -/

/-- **Theorem 6.7.**  Let `b ≥ 3`, `b = 0` and `b (b-1) / 2 = 0` in the ring of colours.  In every cell
of every doodle the descendant with digits `(0,1), (2,1), (0,0)` is a bubble. -/
theorem forced_bubble {b : ℕ} (hb : 3 ≤ b) (h0 : (b : A) = 0) (hc : tri A b = 0) (s : Pic A)
    (p q : ℕ) :
    Bubble b (levels b s 3) (goX b p [(0, 1), (2, 1), (0, 0)]) (goY b q [(0, 1), (2, 1), (0, 0)]) := by
  refine bubble_go (ds := [(0, 1), (2, 1), (0, 0)]) (by omega) h0
    (by simp [Digits]; omega) s p q ?_
  have t0 : tri A 0 = 0 := by simp [tri]
  have t1 : tri A 1 = 0 := by simp [tri]
  have t2 : tri A 2 = 1 := by simp [tri]
  ext <;> simp [Tally.go, Tally.child, Tally.zero, hc, t0, t1, t2] <;> ring

/-! ### An address that always works, one prime at a time -/

/-- For one prime `ℓ ∣ b` some address is a bubble in every cell of every doodle. -/
theorem exists_address_prime {b ℓ : ℕ} (hb : 2 ≤ b) (hℓ : ℓ.Prime) (hd : ℓ ∣ b) :
    ∃ ds : List (ℕ × ℕ), Digits b ds ∧ ∀ (s : Pic (ZMod ℓ)) p q,
      Bubble b (levels b s ds.length) (goX b p ds) (goY b q ds) := by
  have h0 : (b : ZMod ℓ) = 0 := (ZMod.natCast_eq_zero_iff _ _).2 hd
  have two : (2 : ZMod ℓ) * tri (ZMod ℓ) b = 0 := by
    have : 2 * (b * (b - 1) / 2) = b * (b - 1) := Nat.mul_div_cancel' (Nat.even_mul_pred_self b).two_dvd
    have := congrArg (Nat.cast : ℕ → ZMod ℓ) this
    push_cast at this; rw [h0, zero_mul] at this
    simpa [tri] using this
  by_cases hc : tri (ZMod ℓ) b = 0
  · have hb3 : 3 ≤ b := by
      by_contra h
      obtain rfl : b = 2 := by omega
      have : ℓ ∣ 1 := by
        rw [← ZMod.natCast_eq_zero_iff]; simpa [tri] using hc
      exact hℓ.one_lt.ne' (Nat.dvd_one.1 this)
    exact ⟨[(0, 1), (2, 1), (0, 0)], by simp [Digits]; omega, fun s p q => forced_bubble hb3 h0 hc s p q⟩
  · have hℓ2 : ℓ = 2 := by
      have := Fact.mk hℓ
      have h2 : (2 : ZMod ℓ) = 0 := (mul_eq_zero.1 two).resolve_right hc
      have : ℓ ∣ 2 := by rw [← ZMod.natCast_eq_zero_iff]; exact_mod_cast h2
      exact (Nat.prime_dvd_prime_iff_eq hℓ Nat.prime_two).1 this
    subst hℓ2
    have hc1 : tri (ZMod 2) b = 1 := by
      generalize tri (ZMod 2) b = c at hc
      revert c; decide
    refine ⟨[(0,0),(0,1),(0,0),(1,1),(0,1),(0,1),(1,1)], by simp [Digits]; omega, fun s p q => ?_⟩
    refine bubble_go hb h0 _ (by simp [Digits]; omega) s p q ?_
    have key : ∀ P R XP YP YR XYP : ZMod 2,
        List.foldl (fun (t : Tally (ZMod 2)) (d : ℕ × ℕ) =>
          t.child 1 d.1 d.2 (tri (ZMod 2) d.1) (tri (ZMod 2) d.2)) ⟨P, R, XP, YP, YR, XYP⟩
          [(0,0),(0,1),(0,0),(1,1),(0,1),(0,1),(1,1)] = Tally.zero (ZMod 2) := by decide
    rw [Tally.go, hc1]; exact key _ _ _ _ _ _

/-! ### Squarefree numbers of colours -/

/-- A cell inside a bubble is a bubble. -/
theorem Bubble.inside {b n p q x y : ℕ} (hb : 2 ≤ b) {s : Pic A} (h : Bubble b s p q)
    (hin : Inside b n p q x y) : Bubble b (levels b s n) x y := by
  rw [bubble_iff_quiet hb] at h ⊢; exact h.inside hin

theorem goX_append (b p : ℕ) (d₁ d₂ : List (ℕ × ℕ)) : goX b p (d₁ ++ d₂) = goX b (goX b p d₁) d₂ :=
  List.foldl_append ..
theorem goY_append (b q : ℕ) (d₁ d₂ : List (ℕ × ℕ)) : goY b q (d₁ ++ d₂) = goY b (goY b q d₁) d₂ :=
  List.foldl_append ..

theorem Digits.append {b : ℕ} {d₁ d₂ : List (ℕ × ℕ)} (h₁ : Digits b d₁) (h₂ : Digits b d₂) :
    Digits b (d₁ ++ d₂) := by
  intro d hd; rcases List.mem_append.1 hd with h | h
  exacts [h₁ d h, h₂ d h]

/-- For squarefree `m`, a cell is a bubble as soon as it is one modulo every prime of `m`. -/
theorem bubble_of_primes {b m : ℕ} (hm : Squarefree m) {s : Pic (ZMod m)} {p q : ℕ}
    (h : ∀ ℓ (_ : ℓ.Prime) (hd : ℓ ∣ m), Bubble b (s.map (ZMod.castHom hd (ZMod ℓ))) p q) :
    Bubble b s p q := by
  have hm0 : m ≠ 0 := hm.ne_zero
  have := NeZero.mk hm0
  have sep : ∀ a : ZMod m, (∀ ℓ (_ : ℓ.Prime) (hd : ℓ ∣ m), ZMod.castHom hd (ZMod ℓ) a = 0) → a = 0 := by
    intro a ha
    rw [← ZMod.natCast_zmod_val a, ZMod.natCast_eq_zero_iff]
    refine (Nat.prod_primeFactors_of_squarefree hm).symm.dvd.trans ?_
    refine Finset.prod_primes_dvd _ (fun ℓ hℓ => (Nat.prime_of_mem_primeFactors hℓ).prime) fun ℓ hℓ => ?_
    have h1 := ha ℓ (Nat.prime_of_mem_primeFactors hℓ) (Nat.dvd_of_mem_primeFactors hℓ)
    rwa [← ZMod.natCast_zmod_val a, map_natCast, ZMod.natCast_eq_zero_iff] at h1
  intro n x y hin
  refine ⟨fun hx => sep _ fun ℓ hp hd => ?_, fun hy => sep _ fun ℓ hp hd => ?_⟩
  · have := (h ℓ hp hd n x y hin).1 hx; rwa [levels_map] at this
  · have := (h ℓ hp hd n x y hin).2 hy; rwa [levels_map] at this

/-- An address that ends in a bubble whatever cell of whatever doodle it starts from. -/
def Universal (b : ℕ) (A : Type*) [CommRing A] (ds : List (ℕ × ℕ)) : Prop :=
  Digits b ds ∧ ∀ (s : Pic A) p q, Bubble b (levels b s ds.length) (goX b p ds) (goY b q ds)

/-- If `m` is squarefree and all its primes divide `b`, a universal address exists. -/
theorem exists_universal {b m : ℕ} (hb : 2 ≤ b) (hm : Squarefree m) (hd : ∀ ℓ, ℓ.Prime → ℓ ∣ m → ℓ ∣ b) :
    ∃ ds, Universal b (ZMod m) ds := by
  have key : ∀ S : Finset ℕ, (∀ ℓ ∈ S, ℓ.Prime ∧ ℓ ∣ m) → ∃ ds, Digits b ds ∧
      ∀ (s : Pic (ZMod m)) p q, ∀ ℓ ∈ S, ∀ h : ℓ ∣ m,
        Bubble b ((levels b s ds.length).map (ZMod.castHom h (ZMod ℓ))) (goX b p ds) (goY b q ds) := by
    intro S
    induction S using Finset.induction_on with
    | empty => exact fun _ => ⟨[], by simp [Digits], by simp⟩
    | insert ℓ S _ ih =>
      intro hS
      obtain ⟨ds, h1, h2⟩ := ih fun k hk => hS k (Finset.mem_insert_of_mem hk)
      obtain ⟨hℓ, hℓm⟩ := hS ℓ (Finset.mem_insert_self _ _)
      obtain ⟨ds', h1', h2'⟩ := exists_address_prime hb hℓ (hd ℓ hℓ hℓm)
      refine ⟨ds ++ ds', h1.append h1', fun s p q k hk h => ?_⟩
      rw [List.length_append, levels_add, goX_append, goY_append, ← levels_map]
      rcases Finset.mem_insert.1 hk with rfl | hk
      · exact h2' _ _ _
      · exact (h2 s p q k hk h).inside hb (inside_go ds' h1' _ _)
  obtain ⟨ds, h1, h2⟩ := key m.primeFactors fun ℓ hℓ =>
    ⟨Nat.prime_of_mem_primeFactors hℓ, Nat.dvd_of_mem_primeFactors hℓ⟩
  refine ⟨ds, h1, fun s p q => bubble_of_primes hm fun ℓ hℓ hℓm => ?_⟩
  exact h2 s p q ℓ (Nat.mem_primeFactors.2 ⟨hℓ, hℓm, hm.ne_zero⟩) hℓm

/-! ### Area -/

open Classical in
/-- The cells `n` levels inside `(p, q)` without the property `Q`, by their position in the block. -/
noncomputable def bad (b : ℕ) (Q : Pic A → ℕ → ℕ → Prop) (s : Pic A) (p q n : ℕ) : Finset (ℕ × ℕ) :=
  (range (b ^ n) ×ˢ range (b ^ n)).filter fun z =>
    ¬ Q (levels b s n) (b ^ n * p + z.1) (b ^ n * q + z.2)

/-- The cells `n` levels inside `(p, q)` that are not bubbles. -/
noncomputable def crossedCells (b : ℕ) (s : Pic A) (p q n : ℕ) : Finset (ℕ × ℕ) :=
  bad b (Bubble b) s p q n

/-- The share of the area of the cell `(p, q)` that is covered by bubbles after `n` levels. -/
noncomputable def whiteShare (b : ℕ) (s : Pic A) (p q n : ℕ) : ℝ :=
  1 - (crossedCells b s p q n).card / ((b : ℝ) ^ n) ^ 2

theorem inside_block {b n p q i j : ℕ} (hi : i < b ^ n) (hj : j < b ^ n) :
    Inside b n p q (b ^ n * p + i) (b ^ n * q + j) := by
  have h : 0 < b ^ n := by omega
  constructor
  · rw [Nat.mul_add_div h, Nat.div_eq_of_lt hi, Nat.add_zero]
  · rw [Nat.mul_add_div h, Nat.div_eq_of_lt hj, Nat.add_zero]

theorem Inside.eq_block {b n p q x y : ℕ} (hb : 0 < b) (h : Inside b n p q x y) :
    ∃ i < b ^ n, ∃ j < b ^ n, x = b ^ n * p + i ∧ y = b ^ n * q + j := by
  obtain ⟨rfl, rfl⟩ := h
  exact ⟨x % b ^ n, Nat.mod_lt _ (pow_pos hb n), y % b ^ n, Nat.mod_lt _ (pow_pos hb n),
    (Nat.div_add_mod _ _).symm, (Nat.div_add_mod _ _).symm⟩

/-- `Q` passes from a cell to its children. -/
def Inherited (b : ℕ) (Q : Pic A → ℕ → ℕ → Prop) : Prop :=
  ∀ s p q e f, e < b → f < b → Q s p q → Q (step b s) (b * p + e) (b * q + f)

theorem Inherited.inside {b : ℕ} (hb : 0 < b) {Q : Pic A → ℕ → ℕ → Prop} (h : Inherited b Q)
    {s : Pic A} {p q : ℕ} (h0 : Q s p q) : ∀ n x y, Inside b n p q x y → Q (levels b s n) x y := by
  intro n
  induction n with
  | zero => rintro x y ⟨rfl, rfl⟩; simpa using h0
  | succ n ih =>
    intro x y hin
    rw [levels_succ, ← digits_eq b x, ← digits_eq b y]
    exact h _ _ _ _ _ (Nat.mod_lt _ hb) (Nat.mod_lt _ hb) (ih _ _ hin.parent)

theorem inherited_bubble {b : ℕ} (hb : 2 ≤ b) : Inherited b (Bubble b : Pic A → ℕ → ℕ → Prop) :=
  fun _ p q _ _ he hf h => h.inside hb (n := 1) ((inside_zero b p q).child he hf)

/-- `ds` leads from every cell of every doodle to a cell with `Q`. -/
def Reaches (b : ℕ) (Q : Pic A → ℕ → ℕ → Prop) (ds : List (ℕ × ℕ)) : Prop :=
  Digits b ds ∧ ∀ (s : Pic A) p q, Q (levels b s ds.length) (goX b p ds) (goY b q ds)

theorem bad_step {b : ℕ} (hb : 2 ≤ b) {Q : Pic A → ℕ → ℕ → Prop} (hQ : Inherited b Q)
    {ds : List (ℕ × ℕ)} (hu : Reaches b Q ds) (s : Pic A) (p q n : ℕ) :
    (bad b Q s p q (n + ds.length)).card
      ≤ ((b ^ ds.length) ^ 2 - 1) * (bad b Q s p q n).card := by
  classical
  set L := ds.length with hL
  have hbL : 0 < b ^ L := pow_pos (by omega) L
  have dec : ∀ p i u, b ^ (n + L) * p + (b ^ L * i + u) = b ^ L * (b ^ n * p + i) + u := by
    intro p i u; rw [pow_add]; ring
  refine Finset.card_le_mul_card_image_of_maps_to (f := fun z => (z.1 / b ^ L, z.2 / b ^ L)) ?_ _ ?_
  · rintro ⟨i, j⟩ hz
    simp only [bad, Finset.mem_filter, Finset.mem_product, Finset.mem_range] at hz ⊢
    obtain ⟨⟨hi, hj⟩, hB⟩ := hz
    have hi' : i / b ^ L < b ^ n := by
      rw [Nat.div_lt_iff_lt_mul hbL, ← pow_add]; exact hi
    have hj' : j / b ^ L < b ^ n := by
      rw [Nat.div_lt_iff_lt_mul hbL, ← pow_add]; exact hj
    refine ⟨⟨hi', hj'⟩, fun hcon => hB ?_⟩
    have := hQ.inside (by omega) hcon L _ _
      (inside_block (b := b) (n := L) (Nat.mod_lt i hbL) (Nat.mod_lt j hbL))
    rwa [← levels_add, ← dec, ← dec, Nat.div_add_mod, Nat.div_add_mod] at this
  · rintro ⟨i, j⟩ hz
    obtain ⟨u, hu1, v, hv1, hx, hy⟩ := (inside_go ds hu.1 (b ^ n * p + i) (b ^ n * q + j)).eq_block
      (by omega)
    have hB := hu.2 (levels b s n) (b ^ n * p + i) (b ^ n * q + j)
    rw [← levels_add, hx, hy, ← dec, ← dec] at hB
    have hsub : (bad b Q s p q (n + L)).filter (fun z => (z.1 / b ^ L, z.2 / b ^ L) = (i, j))
        ⊆ ((range (b ^ L) ×ˢ range (b ^ L)).image
            fun w => (b ^ L * i + w.1, b ^ L * j + w.2)).erase (b ^ L * i + u, b ^ L * j + v) := by
      rintro ⟨x, y⟩ hxy
      simp only [Finset.mem_filter, Prod.mk.injEq] at hxy
      obtain ⟨hxy, rfl, rfl⟩ := hxy
      simp only [Finset.mem_erase, Finset.mem_image, Finset.mem_product, Finset.mem_range, Prod.exists]
      refine ⟨fun heq => ?_, x % b ^ L, y % b ^ L, ⟨Nat.mod_lt _ hbL, Nat.mod_lt _ hbL⟩, by
        rw [Nat.div_add_mod, Nat.div_add_mod]⟩
      simp only [bad, Finset.mem_filter] at hxy
      rw [Prod.mk.injEq] at heq
      apply hxy.2; rw [heq.1, heq.2]; exact hB
    refine (Finset.card_le_card hsub).trans ?_
    rw [Finset.card_erase_of_mem (Finset.mem_image.2 ⟨(u, v),
      Finset.mem_product.2 ⟨Finset.mem_range.2 hu1, Finset.mem_range.2 hv1⟩, rfl⟩)]
    refine Nat.sub_le_sub_right (Finset.card_image_le.trans ?_) 1
    rw [Finset.card_product, Finset.card_range, sq]

/-- An inherited property that is reached from everywhere fills the page. -/
theorem bad_tendsto {b : ℕ} (hb : 2 ≤ b) {Q : Pic A → ℕ → ℕ → Prop} (hQ : Inherited b Q)
    {ds : List (ℕ × ℕ)} (hu : Reaches b Q ds) (h1 : 0 < ds.length) (s : Pic A) (p q : ℕ) :
    Filter.Tendsto (fun n => ((bad b Q s p q n).card : ℝ) / ((b : ℝ) ^ n) ^ 2) Filter.atTop (nhds 0) := by
  set L := ds.length with hL
  set B : ℝ := ((b : ℝ) ^ L) ^ 2 with hB
  have hb1 : (1 : ℝ) < b := by exact_mod_cast hb
  have hB1 : 1 < B := one_lt_pow₀ (one_lt_pow₀ hb1 (by omega)) (by norm_num)
  let a : ℕ → ℝ := fun n => (bad b Q s p q n).card / ((b : ℝ) ^ n) ^ 2
  have ha0 : ∀ n, 0 ≤ a n := fun n => by positivity
  have ha1 : ∀ n, a n ≤ 1 := by
    intro n
    have : (bad b Q s p q n).card ≤ b ^ n * b ^ n := by
      classical
      unfold bad
      exact (Finset.card_filter_le _ _).trans (by simp)
    have hpos : (0 : ℝ) < ((b : ℝ) ^ n) ^ 2 := by positivity
    rw [div_le_one hpos, sq]; exact_mod_cast this
  have hstep : ∀ n, a (n + L) ≤ (1 - B⁻¹) * a n := by
    intro n
    have h := bad_step hb hQ hu s p q n
    have h' : ((bad b Q s p q (n + L)).card : ℝ) ≤ (B - 1) * (bad b Q s p q n).card := by
      have hge : 1 ≤ (b ^ L) ^ 2 := Nat.one_le_pow _ _ (pow_pos (by omega) L)
      have := (Nat.cast_le (α := ℝ)).2 h
      rw [Nat.cast_mul, Nat.cast_sub hge] at this
      simpa [hB, hL] using this
    have hpos : (0 : ℝ) < ((b : ℝ) ^ n) ^ 2 := by positivity
    have e : ((b : ℝ) ^ (n + L)) ^ 2 = ((b : ℝ) ^ n) ^ 2 * B := by rw [pow_add, mul_pow]
    simp only [a]
    rw [e, div_le_iff₀ (by positivity)]
    calc ((bad b Q s p q (n + L)).card : ℝ) ≤ (B - 1) * (bad b Q s p q n).card := h'
      _ = _ := by field_simp
  have hr0 : 0 ≤ 1 - B⁻¹ := by
    have : B⁻¹ ≤ 1 := inv_le_one_of_one_le₀ hB1.le
    linarith
  have hr1 : 1 - B⁻¹ < 1 := by
    have : 0 < B⁻¹ := by positivity
    linarith
  have hk : ∀ k r, a (r + k * L) ≤ (1 - B⁻¹) ^ k := by
    intro k r
    induction k with
    | zero => simpa using ha1 r
    | succ k ih =>
      have : r + (k + 1) * L = r + k * L + L := by ring
      rw [this, pow_succ']
      exact (hstep _).trans (mul_le_mul_of_nonneg_left ih hr0)
  have lim : Filter.Tendsto a Filter.atTop (nhds 0) := by
    have hq : Filter.Tendsto (fun n => (1 - B⁻¹) ^ (n / L)) Filter.atTop (nhds 0) :=
      (tendsto_pow_atTop_nhds_zero_of_lt_one hr0 hr1).comp
        (Nat.tendsto_div_const_atTop (by omega))
    refine squeeze_zero ha0 (fun n => ?_) hq
    have := hk (n / L) (n % L)
    rwa [Nat.mul_comm, Nat.mod_add_div] at this
  exact lim

/-- **Bubbles fill the page.**  If a universal address exists, the bubbles cover the whole area of
every cell of every doodle in the limit. -/
theorem share_of_universal {b : ℕ} (hb : 2 ≤ b) {ds : List (ℕ × ℕ)} (hu : Universal b A ds)
    (h1 : 0 < ds.length) (s : Pic A) (p q : ℕ) :
    Filter.Tendsto (whiteShare b s p q) Filter.atTop (nhds 1) := by
  have := (bad_tendsto hb (inherited_bubble hb) hu h1 s p q).const_sub 1
  rw [sub_zero] at this
  exact this

/-- **Theorem 6.8 for squarefree `m`.**  If every prime of `m` divides `b`, bubbles fill the whole
area of every cell of every doodle. -/
theorem share_tendsto_one {b m : ℕ} (hb : 2 ≤ b) (hm : Squarefree m)
    (hd : ∀ ℓ, ℓ.Prime → ℓ ∣ m → ℓ ∣ b) (s : Pic (ZMod m)) (p q : ℕ) :
    Filter.Tendsto (whiteShare b s p q) Filter.atTop (nhds 1) := by
  obtain ⟨ds, hu⟩ := exists_universal hb hm hd
  -- one more digit makes the address nonempty
  have hu' : Universal b (ZMod m) (ds ++ [(0, 0)]) := by
    have h0 : Digits b [(0, 0)] := by simp [Digits]; omega
    refine ⟨hu.1.append h0, fun s p q => ?_⟩
    rw [List.length_append, levels_add, goX_append, goY_append]
    exact (hu.2 s p q).inside hb (inside_go _ h0 _ _)
  exact share_of_universal hb hu' (by simp) s p q

/-- **Conant's gasket**: the white blocks have total area `1`. -/
theorem conant_white_area :
    Filter.Tendsto (whiteShare 2 (blank (ZMod 2)) 0 0) Filter.atTop (nhds 1) :=
  share_tendsto_one le_rfl Nat.prime_two.squarefree (fun _ _ h => h) _ _ _

end Conant
