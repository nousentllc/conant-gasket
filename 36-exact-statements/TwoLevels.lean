import ConantGasket
open Finset
/-! # Lemma 8.1 with the count of levels, and Theorem 8.2 with the residues of `z` -/
set_option linter.all false
set_option linter.deprecated false
namespace Exact
open Conant hiding X
variable {A : Type*} [CommRing A] {b : ℕ} {s : Pic A} {p q : ℕ} {Q Q' : St A → Prop}

/-- `Q` holds at all cells at least `d` levels inside `(p,q)`. -/
def At (b : ℕ) (s : Pic A) (p q d : ℕ) (Q : St A → Prop) : Prop := ∀ n ≥ d, ∀ x y, Inside b n p q x y → Q (st (levels b s n) x y)

theorem At.mono {d : ℕ} (h : At b s p q d Q) (hQ : ∀ v, Q v → Q' v) : At b s p q d Q' := fun n hn x y hi => hQ _ (h n hn x y hi)
theorem At.and {d : ℕ} (h : At b s p q d Q) (h' : At b s p q d Q') : At b s p q d fun v => Q v ∧ Q' v :=
  fun n hn x y hi => ⟨h n hn x y hi, h' n hn x y hi⟩
theorem At.later {d : ℕ} (h : At b s p q d Q) : At b s p q (d + 1) Q := fun n hn x y hi => h n (by omega) x y hi
theorem At.child {d : ℕ} (h : At b s p q d Q) : At b s p q d fun v => ∀ e < b, ∀ f < b, Q (v.child b e f) := by
  intro n hn x y hin e he f hf
  have := h (n + 1) (by omega) _ _ (hin.child he hf)
  rwa [levels_succ, st_step he hf] at this
theorem At.down {d : ℕ} (hb : 0 < b) (h : At b s p q d Q) (hQ : ∀ v, Q v → ∀ e < b, ∀ f < b, Q' (v.child b e f)) :
    At b s p q (d + 1) Q' := by
  intro n hn x y hin
  obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  have := hQ _ (h n (by omega) _ _ hin.parent) _ (Nat.mod_lt x hb) _ (Nat.mod_lt y hb)
  rwa [← st_step (Nat.mod_lt x hb) (Nat.mod_lt y hb), digits_eq, digits_eq, ← levels_succ] at this

/-- **Lemma 8.1.**  Let `b - 1` be a unit.  In a bubble of any doodle `b² z = 0` at all cells at least two levels inside. -/
theorem lemma81 (hb : 2 ≤ b) (hu : IsUnit ((b : A) - 1)) (h : Bubble b s p q) : At b s p q 2 fun v => (b : A) ^ 2 * v.p 2 2 = 0 := by
  have hb0 : 0 < b := by omega
  have h01 : (0 : ℕ) < b ∧ 1 < b := ⟨by omega, by omega⟩
  have cancel : ∀ x : A, ((b : A) - 1) * x = 0 → x = 0 := fun x hx => (hu.mul_right_eq_zero).1 hx
  have H0 : At b s p q 0 fun v => v.p 0 0 = 0 ∧ v.r 0 0 + ((b : A) - 1) * v.p 1 0 = 0 := by
    intro n _ x y hin
    obtain ⟨h1, h2⟩ := (bubble_iff_quiet hb s p q).1 h n x y hin
    have := h2 0 hb0
    rw [T_st] at this
    exact ⟨h1, by simpa using this⟩
  have G0 : At b s p q 0 fun v => v.p 0 1 = 0 ∧ v.r 0 1 + ((b : A) - 1) * v.p 1 1 = 0 := by
    refine (H0.and H0.child).mono fun v ⟨⟨h1, h2⟩, hc⟩ => ?_
    have a := (hc 0 h01.1 0 h01.1).1
    have a' := (hc 1 h01.2 0 h01.1).1
    rw [St.cp0, St.u0, St.t0, St.t0, h1] at a a'
    push_cast at a a'
    have c := cancel _ (by linear_combination a : ((b : A) - 1) * (v.r 0 1 + (b - 1) * v.p 1 1) = 0)
    have c' := cancel _ (by linear_combination a' : ((b : A) - 1) * (v.r 0 1 + v.p 0 1 + (b - 1) * v.p 1 1) = 0)
    exact ⟨by linear_combination c' - c, c⟩
  have K0 : At b s p q 0 fun v => (b : A) * v.p 0 2 = 0 ∧ (b : A) * (v.r 0 2 + (b - 1) * v.p 1 2) = 0 := by
    refine ((H0.and G0).and G0.child).mono fun v ⟨⟨⟨h1, h2⟩, h4, h5⟩, hc⟩ => ?_
    have a := (hc 0 h01.1 0 h01.1).1
    have a' := (hc 1 h01.2 0 h01.1).1
    rw [St.cp1, St.u0, St.u0, St.t0, St.t0, St.t0, h1, h4, show Nat.choose 0 2 = 0 from rfl] at a a'
    push_cast at a a'
    have c := cancel _ (by linear_combination a - ((b.choose 2 : ℕ) : A) * h5 :
      ((b : A) - 1) * ((b : A) * (v.r 0 2 + (b - 1) * v.p 1 2)) = 0)
    have c' := cancel _ (by linear_combination a' - ((b.choose 2 : ℕ) : A) * h5 :
      ((b : A) - 1) * ((b : A) * (v.r 0 2 + v.p 0 2 + (b - 1) * v.p 1 2)) = 0)
    exact ⟨by linear_combination c' - c, c⟩
  -- one level inside
  have H1 : At b s p q 1 fun v => v.p 0 0 = 0 ∧ v.r 0 0 = 0 ∧ v.p 1 0 = 0 := by
    have a : At b s p q 1 fun v => v.r 0 0 = 0 := H0.down hb0 fun v ⟨h1, h2⟩ e _ f _ => by
      rw [St.cr0, St.t0, h1]; linear_combination h2
    exact (H0.later.and a).mono fun v ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, h3, cancel _ (by linear_combination h2 - h3)⟩
  have H2 : At b s p q 1 fun v => v.p 0 1 = 0 ∧ v.r 0 1 = 0 ∧ v.p 1 1 = 0 := by
    have a : At b s p q 1 fun v => v.r 0 1 = 0 := (H0.and G0).down hb0 fun v ⟨⟨h1, h2⟩, h4, h5⟩ e _ f _ => by
      rw [St.cr1, St.t0, St.t0, h1, h4]; linear_combination (b : A) * h5 + (f : A) * h2
    exact (G0.later.and a).mono fun v ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, h3, cancel _ (by linear_combination h2 - h3)⟩
  have H4 : At b s p q 1 fun v => (b : A) * v.p 0 2 = 0 ∧ (b : A) * v.p 1 2 = 0 := by
    have a : At b s p q 1 fun v => v.r 0 2 = 0 := ((H0.and G0).and K0).down hb0
      fun v ⟨⟨⟨h1, h2⟩, h4, h5⟩, h7, h8⟩ e _ f _ => by
        rw [St.cr2, St.t0, St.t0, St.t0, h1, h4]
        linear_combination (b : A) * h8 + (b : A) * e * h7 + ((f.choose 2 : ℕ) : A) * h2 + ((b.choose 2 : ℕ) + (b : A) * f) * h5
    exact (K0.later.and a).mono fun v ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, cancel _ (by linear_combination h2 - (b : A) * h3)⟩
  have H3 : At b s p q 1 fun v => (b : A) * (v.r 1 0 + (b - 1) * v.p 2 0) = 0 ∧ (b : A) * (v.r 1 1 + (b - 1) * v.p 2 1) = 0 := by
    refine ((H1.and H2).and H1.child).mono fun v ⟨⟨⟨h1, h2, h3⟩, h4, h5, h6⟩, hc⟩ => ?_
    have a := (hc 0 h01.1 0 h01.1).2.2
    have a' := (hc 0 h01.1 1 h01.2).2.2
    rw [St.cp0, St.u1, St.t1, St.t1, h1, h2, h3, h4, h5, h6] at a a'
    push_cast at a a'
    have c := cancel _ (by linear_combination a : ((b : A) - 1) * ((b : A) * (v.r 1 1 + (b - 1) * v.p 2 1)) = 0)
    exact ⟨by linear_combination a' - a, c⟩
  have H5 : At b s p q 1 fun v => (b : A) ^ 2 * (v.r 1 2 + (b - 1) * v.p 2 2) = 0 := by
    refine (((H1.and H2).and (H3.and H4)).and H2.child).mono
      fun v ⟨⟨⟨⟨h1, h2, h3⟩, h4, h5, h6⟩, ⟨h7, h8⟩, h9, h11⟩, hc⟩ => ?_
    have a := (hc 0 h01.1 0 h01.1).2.2
    rw [St.cp1, St.u1, St.u1, St.t1, St.t1, St.t1, h1, h2, h3, h4, h5, h6, show Nat.choose 0 2 = 0 from rfl] at a
    push_cast at a
    refine cancel _ ?_
    linear_combination a - ((b.choose 2 : ℕ) : A) * h8 - ((b : A) - 1) * (b.choose 2 : ℕ) * h11
  -- two levels inside
  have H6 : At b s p q 2 fun v => v.r 1 2 = 0 := by
    have a2 : At b s p q 1 fun v => v.r 0 2 = 0 := ((H0.and G0).and K0).down hb0
      fun v ⟨⟨⟨h1, h2⟩, h4, h5⟩, h7, h8⟩ e _ f _ => by
        rw [St.cr2, St.t0, St.t0, St.t0, h1, h4]
        linear_combination (b : A) * h8 + (b : A) * e * h7 + ((f.choose 2 : ℕ) : A) * h2 + ((b.choose 2 : ℕ) + (b : A) * f) * h5
    exact ((((H1.and H2).and (H3.and H4)).and a2).and H5).down hb0
      fun v ⟨⟨⟨⟨⟨h1, h2, h3⟩, h4, h5, h6⟩, ⟨h7, h8⟩, h9, h11⟩, h10⟩, h12⟩ e _ f _ => by
        rw [St.cr2, St.t1, St.t1, St.t1, h1, h2, h3, h4, h5, h6, h10]
        linear_combination ((f.choose 2 : ℕ) : A) * h7 + ((b.choose 2 : ℕ) + (b : A) * f) * h8
          + (b : A) * h12 + (b : A) * (e.choose 2 : ℕ) * h9 + (b : A) * ((b.choose 2 : ℕ) + (b : A) * e - e) * h11
  exact (H5.later.and H6).mono fun v ⟨h1, h2⟩ => cancel _ (by linear_combination h1 - (b : A) ^ 2 * h2)

/-! ### Theorem 8.2 with the residues of `z` -/

/-- `Q z` for `z = X²Y²P` at all cells inside `(p,q)`. -/
def ZIn (b : ℕ) (s : Pic A) (p q : ℕ) (Q : A → Prop) : Prop := ∀ n x y, Inside b n p q x y → Q ((st (levels b s n) x y).p 2 2)

theorem ZIn.inherited (Q : A → Prop) : Inherited b (fun (s : Pic A) p q => ZIn b s p q Q) := by
  intro s p q e f he hf h n x y hin
  have := h (1 + n) x y (((inside_zero b p q).child he hf).trans hin)
  rwa [levels_add] at this

/-- Case (i) for `m` colours, `2^k ∣ m`: a bubble, and `z ≡ 0 (mod 2^(k-2))` at all cells inside. -/
def CaseI (b k : ℕ) {m : ℕ} (hd : 2 ^ k ∣ m) (s : Pic (ZMod m)) (p q : ℕ) : Prop :=
  Bubble b s p q ∧ ZIn b s p q fun z => ZMod.castHom ((pow_dvd_pow 2 (Nat.sub_le k 2)).trans hd) (ZMod (2 ^ (k - 2))) z = 0

/-- Case (ii): no bubble inside at any scale, and for some `i < k - 2`, `z ≡ 2^i (mod 2^(i+1))` at all cells inside. -/
def CaseII (b k : ℕ) {m : ℕ} (hd : 2 ^ k ∣ m) (s : Pic (ZMod m)) (p q : ℕ) : Prop :=
  NoBubbleInside b s p q ∧ ∃ i, ∃ hi : i < k - 2, ZIn b s p q fun z =>
    ZMod.castHom ((pow_dvd_pow 2 (show i + 1 ≤ k by omega)).trans hd) (ZMod (2 ^ (i + 1))) z = 2 ^ i

theorem not_both {k m : ℕ} (hd : 2 ^ k ∣ m) (s : Pic (ZMod m)) (p q : ℕ) : ¬ (CaseI b k hd s p q ∧ CaseII b k hd s p q) :=
  fun ⟨h, h'⟩ => h'.1 0 p q (inside_zero b p q) h.1

theorem caseI_inherited (hb : 2 ≤ b) {k m : ℕ} (hd : 2 ^ k ∣ m) : Inherited b (CaseI b k hd) := fun s p q e f he hf h =>
  ⟨inherited_bubble hb s p q e f he hf h.1, ZIn.inherited _ s p q e f he hf h.2⟩

theorem caseII_inherited {k m : ℕ} (hd : 2 ^ k ∣ m) : Inherited b (CaseII b k hd) := by
  rintro s p q e f he hf ⟨h, i, hi, hz⟩
  exact ⟨noBubbleInside_inherited s p q e f he hf h, i, hi, ZIn.inherited _ s p q e f he hf hz⟩

section two
variable {k r : ℕ} (hb : b % 4 = 2)
include hb

theorem dead_z (hk : 2 ≤ k) {s : Pic (ZMod (2 ^ k))} {p q : ℕ} (h : Exc.Dead hk r (st s p q)) : ZIn b s p q fun z => ∃ y, z = 2 ^ r * y := by
  have hI : Inherited b (fun (s : Pic (ZMod (2 ^ k))) p q => Exc.Dead hk r (st s p q)) := by
    rintro s p q e f he hf ⟨u, w, h, hw, g⟩
    obtain ⟨e1, -, -⟩ := binom_mod_four hb
    refine ⟨u.child b e f, w.child b e f, by rw [st_step he hf, h, St.child_lin],
      hw.child (n := 2) (k := k) (by omega) Exc.two_pow_zero le_rfl e f, ?_⟩
    rw [← St.child_map, low_child_eq (by rw [e1]; decide), e1]
    exact g.child (by decide) _ _ _ _ _ _ _ _
  intro n x y hin
  obtain ⟨u, w, h, hw, -⟩ := hI.inside (by omega) h n x y hin
  refine ⟨u.p 2 2, ?_⟩
  rw [h]; change 2 ^ r * u.p 2 2 + w.p 2 2 = _
  rw [(hw 2 hk 2 hk).1, add_zero]

theorem locked_z (hk : 2 ≤ k) {s : Pic (ZMod (2 ^ k))} {p q : ℕ} (h : Exc.Locked (by omega : 1 ≤ k) r (st s p q)) :
    ∃ i < r, ZIn b s p q fun z => ∃ y, z = 2 ^ i * y ∧ Exc.to2 (by omega : 1 ≤ k) y = 1 := by
  obtain ⟨i, hi, h⟩ := h
  have hI : Inherited b (fun (s : Pic (ZMod (2 ^ k))) p q =>
      ∃ u w, st s p q = St.lin (2 ^ i) u w ∧ St.Low k w ∧ low (u.map (Exc.to2 (by omega : 1 ≤ k))) = settled) := by
    rintro s p q e f he hf ⟨u, w, h, hw, hs⟩
    refine ⟨u.child b e f, w.child b e f, by rw [st_step he hf, h, St.child_lin],
      hw.child (n := 2) (k := k) (by omega) Exc.two_pow_zero le_rfl e f, ?_⟩
    rw [← St.child_map, Exc.low2 hb, hs]; exact settled_child _ _ _ _ _ _
  refine ⟨i, hi, fun n x y hin => ?_⟩
  obtain ⟨u, w, h, hw, hs⟩ := hI.inside (by omega) h n x y hin
  refine ⟨u.p 2 2, ?_, congrArg L.p22 hs⟩
  rw [h]; change 2 ^ i * u.p 2 2 + w.p 2 2 = _
  rw [(hw 2 hk 2 hk).1, add_zero]
end two

theorem ZIn.map {B : Type*} [CommRing B] (φ : A →+* B) {Q : B → Prop} : ZIn b (s.map φ) p q Q ↔ ZIn b s p q fun z => Q (φ z) := by
  have e : ∀ n x y, (st (levels b (s.map φ) n) x y).p 2 2 = φ ((st (levels b s n) x y).p 2 2) := by
    intro n x y; rw [levels_map, st_map]; rfl
  exact forall₄_congr fun n x y _ => by rw [e]

/-- **Theorem 8.2.**  `b ≡ 2 (mod 4)`, every prime of `m` divides `b`, and `2^k`, `k ≥ 3`, is the power of `2` in `m`.  One fixed
address leads from every cell of every doodle to a cell of case (i) or of case (ii); `not_both` says that they exclude each other. -/
theorem theorem82 {k o : ℕ} (h4 : b % 4 = 2) (hk : 3 ≤ k) (ho : Odd o) (hd : ∀ ℓ, ℓ.Prime → ℓ ∣ 2 ^ k * o → ℓ ∣ b) :
    ∃ ds, Reaches b (fun (s : Pic (ZMod (2 ^ k * o))) p q =>
      CaseI b k (Nat.dvd_mul_right _ _) s p q ∨ CaseII b k (Nat.dvd_mul_right _ _) s p q) ds := by
  have hb : 2 ≤ b := by omega
  obtain ⟨r, rfl⟩ : ∃ r, k = r + 2 := ⟨k - 2, by omega⟩
  have hk2 : 2 ≤ r + 2 := by omega
  have ho0 : o ≠ 0 := fun h => by simp [h] at ho
  have hm : 2 ^ (r + 2) * o ≠ 0 := mul_ne_zero (by positivity) ho0
  have hc : (2 ^ (r + 2)).Coprime o := (Nat.coprime_two_left.2 ho).pow_left _
  have hd₁ := Exc.digits_path (k := r + 2) (r := r) h4
  have u₁ := fun (v : St (ZMod (2 ^ (r + 2)))) => Exc.path_final h4 (r := r) hk2 v
  obtain ⟨d₂, hd₂, u₂⟩ := exists_universal_all hb ho0 (fun ℓ h1 h2 => hd ℓ h1 (h2.mul_left _))
    (fun h => (Nat.not_even_iff_odd.2 ho) (even_iff_two_dvd.2 ((show 2 ∣ 8 by norm_num).trans h.1)))
  have := NeZero.mk hm
  have := NeZero.mk (pow_ne_zero (r + 2) two_ne_zero)
  let φ₁ := ZMod.castHom (Nat.dvd_mul_right (2 ^ (r + 2)) o) (ZMod (2 ^ (r + 2)))
  let φ₂ := ZMod.castHom (Nat.dvd_mul_left o (2 ^ (r + 2))) (ZMod o)
  have sep : ∀ a : ZMod (2 ^ (r + 2) * o), φ₁ a = 0 → φ₂ a = 0 → a = 0 := by
    intro a h1 h2
    rw [← ZMod.natCast_zmod_val a] at h1 h2 ⊢
    rw [map_natCast, ZMod.natCast_eq_zero_iff] at h1 h2
    exact (ZMod.natCast_eq_zero_iff _ _).2 (hc.mul_dvd_of_dvd_of_dvd h1 h2)
  -- reduce from `m` through `2^k`
  have red : ∀ j (h : 2 ^ j ∣ 2 ^ (r + 2)) (h' : 2 ^ j ∣ 2 ^ (r + 2) * o) a,
      ZMod.castHom h' (ZMod (2 ^ j)) a = ZMod.castHom h (ZMod (2 ^ j)) (φ₁ a) := by
    intro j h h' a
    exact (RingHom.congr_fun (RingHom.ext_zmod (ZMod.castHom h' (ZMod (2 ^ j))) ((ZMod.castHom h (ZMod (2 ^ j))).comp φ₁)) a)
  set d₁ := Exc.path (r + 2) r
  refine ⟨d₁ ++ d₂, hd₁.append hd₂, fun s p q => ?_⟩
  rw [List.length_append, levels_add, goX_append, goY_append]
  have h := u₁ (st (s.map φ₁) p q)
  rw [← st_go _ hd₁] at h
  rcases h with h | h
  · right
    refine (caseII_inherited _).inside (by omega) ?_ _ _ _ (inside_go d₂ hd₂ _ _)
    have h' := Exc.locked_never h4 _ rfl h
    obtain ⟨i, hi, hz⟩ := locked_z h4 hk2 h
    rw [levels_map] at h' hz
    refine ⟨fun n x y hin hB => h' n x y hin ?_, i, by omega, ?_⟩
    · have := hB.map φ₁; rwa [levels_map]
    · rw [ZIn.map] at hz
      intro n x y hin
      obtain ⟨y', hy, h2⟩ := hz n x y hin
      change ZMod.castHom _ _ _ = _
      rw [red (i + 1) (pow_dvd_pow 2 (by omega)), hy, map_mul, map_pow, map_ofNat]
      have v2 := ZMod.natCast_zmod_val y'
      rw [← v2] at h2 ⊢
      rw [map_natCast] at h2 ⊢
      have odd : Odd y'.val := by
        rw [← Nat.not_even_iff_odd, even_iff_two_dvd, ← ZMod.natCast_eq_zero_iff, h2]; decide
      obtain ⟨c, hc⟩ := odd
      rw [hc]
      have z : ((2 ^ (i + 1) : ℕ) : ZMod (2 ^ (i + 1))) = 0 := ZMod.natCast_self _
      push_cast at z ⊢
      linear_combination (c : ZMod (2 ^ (i + 1))) * z
  · left
    have hB := Exc.dead_bubble h4 hk2 rfl h
    have hz := dead_z h4 hk2 h
    rw [levels_map] at hB hz
    have I := inside_go (b := b) d₂ hd₂ (goX b p d₁) (goY b q d₁)
    constructor
    · have a₁ := hB.inside hb I
      rw [levels_map] at a₁
      have a₂ := u₂ ((levels b s d₁.length).map φ₂) (goX b p d₁) (goY b q d₁)
      rw [levels_map] at a₂
      intro n x y hin
      have b₁ := a₁ n x y hin
      have b₂ := a₂ n x y hin
      rw [levels_map] at b₁ b₂
      exact ⟨fun h => sep _ (b₁.1 h) (b₂.1 h), fun h => sep _ (b₁.2 h) (b₂.2 h)⟩
    · refine (ZIn.inherited _).inside (by omega) ?_ _ _ _ I
      rw [ZIn.map] at hz
      intro n x y hin
      obtain ⟨y', hy⟩ := hz n x y hin
      change ZMod.castHom _ _ _ = _
      rw [red (r + 2 - 2) (pow_dvd_pow 2 (by omega)), hy, map_mul, map_pow, map_ofNat]
      have z : ((2 ^ (r + 2 - 2) : ℕ) : ZMod (2 ^ (r + 2 - 2))) = 0 := ZMod.natCast_self _
      push_cast at z
      rw [show (2 : ZMod (2 ^ (r + 2 - 2))) ^ r = 0 from z, zero_mul]

/-- **Theorem 8.2, in terms of area**: the cells at level `n` that are of neither case cover a share of the page that tends to `0`. -/
theorem theorem82_area {k o : ℕ} (h4 : b % 4 = 2) (hk : 3 ≤ k) (ho : Odd o) (hd : ∀ ℓ, ℓ.Prime → ℓ ∣ 2 ^ k * o → ℓ ∣ b)
    (s : Pic (ZMod (2 ^ k * o))) (p q : ℕ) :
    Filter.Tendsto (fun n => ((bad b (fun s p q => CaseI b k (Nat.dvd_mul_right _ _) s p q ∨ CaseII b k (Nat.dvd_mul_right _ _) s p q)
      s p q n).card : ℝ) / ((b : ℝ) ^ n) ^ 2) Filter.atTop (nhds 0) := by
  have hb : 2 ≤ b := by omega
  have hI : Inherited b (fun (s : Pic (ZMod (2 ^ k * o))) p q =>
      CaseI b k (Nat.dvd_mul_right _ _) s p q ∨ CaseII b k (Nat.dvd_mul_right _ _) s p q) := by
    rintro s p q e f he hf (h | h)
    · exact Or.inl (caseI_inherited hb _ s p q e f he hf h)
    · exact Or.inr (caseII_inherited _ s p q e f he hf h)
  obtain ⟨ds, hu⟩ := theorem82 h4 hk ho hd
  have h0 : Digits b [(0, 0)] := by simp [Digits]; omega
  have hu' : Reaches b (fun (s : Pic (ZMod (2 ^ k * o))) p q =>
      CaseI b k (Nat.dvd_mul_right _ _) s p q ∨ CaseII b k (Nat.dvd_mul_right _ _) s p q) (ds ++ [(0, 0)]) := by
    refine ⟨hu.1.append h0, fun s p q => ?_⟩
    rw [List.length_append, levels_add, goX_append, goY_append]
    exact hI.inside (by omega) (hu.2 s p q) _ _ _ (inside_go _ h0 _ _)
  exact bad_tendsto hb hI hu' (by simp) s p q

/-- In a cell that contains no bubble at any scale, almost every point is in case (ii). -/
theorem only_caseII {k o : ℕ} (h4 : b % 4 = 2) (hk : 3 ≤ k) (ho : Odd o) (hd : ∀ ℓ, ℓ.Prime → ℓ ∣ 2 ^ k * o → ℓ ∣ b)
    {s : Pic (ZMod (2 ^ k * o))} {p q : ℕ} (h : NoBubbleInside b s p q) :
    Filter.Tendsto (fun n => ((bad b (CaseII b k (Nat.dvd_mul_right _ _)) s p q n).card : ℝ) / ((b : ℝ) ^ n) ^ 2) Filter.atTop (nhds 0) := by
  refine squeeze_zero (fun n => by positivity) (fun n => ?_) (theorem82_area h4 hk ho hd s p q)
  refine div_le_div_of_nonneg_right (Nat.cast_le.2 (Finset.card_le_card fun z hz => ?_)) (by positivity)
  simp only [bad, Finset.mem_filter, Finset.mem_product, Finset.mem_range] at hz ⊢
  refine ⟨hz.1, fun hc => ?_⟩
  have hb0 : 0 < b ^ n := pow_pos (by omega) n
  rcases hc with hc | hc
  · refine h n _ _ ⟨?_, ?_⟩ hc.1
    · rw [Nat.mul_add_div hb0, Nat.div_eq_of_lt hz.1.1, add_zero]
    · rw [Nat.mul_add_div hb0, Nat.div_eq_of_lt hz.1.2, add_zero]
  · exact hz.2 hc

/-- **Theorem 8.2, last claim.**  One cell of the blank page at level `4` contains no bubble, and almost all of it is in case (ii).
So case (ii) has area at least `b^(-8)`. -/
theorem blank_caseII {k o : ℕ} (h4 : b % 4 = 2) (hk : 3 ≤ k) (ho : Odd o) (hd : ∀ ℓ, ℓ.Prime → ℓ ∣ 2 ^ k * o → ℓ ∣ b) :
    let s := levels b (blank (ZMod (2 ^ k * o))) 4
    NoBubbleInside b s (goX b 0 dark) (goY b 0 dark) ∧
    Filter.Tendsto (fun n => ((bad b (CaseII b k (Nat.dvd_mul_right _ _)) s (goX b 0 dark) (goY b 0 dark) n).card : ℝ) / ((b : ℝ) ^ n) ^ 2)
      Filter.atTop (nhds 0) := by
  have h : NoBubbleInside b (levels b (blank (ZMod (2 ^ k * o))) 4) (goX b 0 dark) (goY b 0 dark) := by
    intro n x y hin
    rw [← levels_add]
    exact never_white h4 (((show (8 : ℕ) = 2 ^ 3 by norm_num) ▸ pow_dvd_pow 2 hk).trans (Nat.dvd_mul_right _ _)) n x y hin
  exact ⟨h, only_caseII h4 hk ho hd h⟩

/-- In **every** bubble `z ≡ 0 (mod 2^(k-2))` at all cells at least two levels inside. -/
theorem bubble_residue {k : ℕ} (h4 : b % 4 = 2) (hk : 2 ≤ k) {s : Pic (ZMod (2 ^ k))} {p q : ℕ} (h : Bubble b s p q) :
    At b s p q 2 fun v => ZMod.castHom (pow_dvd_pow 2 (Nat.sub_le k 2)) (ZMod (2 ^ (k - 2))) (v.p 2 2) = 0 := by
  have := NeZero.mk (pow_ne_zero k two_ne_zero)
  have hu : IsUnit ((b : ZMod (2 ^ k)) - 1) := by
    have h1 : ((b - 1 : ℕ) : ZMod (2 ^ k)) = (b : ZMod (2 ^ k)) - 1 := by rw [Nat.cast_sub (by omega), Nat.cast_one]
    rw [← h1, ZMod.isUnit_iff_coprime]
    exact Nat.Coprime.pow_right _ ((Nat.coprime_two_right).2 (Nat.odd_iff.2 (by omega)))
  refine (lemma81 (by omega) hu h).mono fun v hv => ?_
  obtain ⟨k, rfl⟩ : ∃ r, k = r + 2 := ⟨k - 2, by omega⟩
  generalize v.p 2 2 = y at hv ⊢
  rw [← ZMod.natCast_zmod_val y] at hv ⊢
  rw [map_natCast, ZMod.natCast_eq_zero_iff]
  obtain ⟨c, rfl⟩ : ∃ c, b = 2 * c := ⟨b / 2, by omega⟩
  have hv' : (((2 * c) ^ 2 * y.val : ℕ) : ZMod (2 ^ (k + 2))) = 0 := by push_cast at hv ⊢; exact hv
  rw [ZMod.natCast_eq_zero_iff] at hv'
  clear hv
  generalize y.val = y at hv' ⊢
  rw [show (2 * c) ^ 2 * y = 2 ^ 2 * (c ^ 2 * y) by ring, show 2 ^ (k + 2) = 2 ^ 2 * 2 ^ k by rw [pow_add]; ring] at hv'
  have := Nat.dvd_of_mul_dvd_mul_left (by norm_num) hv'
  exact (Nat.Coprime.pow_left _ (Nat.Coprime.pow_right _ (Nat.coprime_two_left.2 (Nat.odd_iff.2 (by omega))))).dvd_of_dvd_mul_left this
end Exact
