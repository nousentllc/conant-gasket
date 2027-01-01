import ConantGasket.Eight

/-!
# Theorem 8.2: a bubble or never a bubble

Let every prime of `m` divide `b`.  From any doodle, almost every point of the page ends in a bubble or in a
cell that contains no bubble at any scale.  `dichotomy` gives one fixed address that leads from every cell to
a cell of one of the two kinds; `almost_all` draws the conclusion about area.
-/

open Finset

namespace Conant

/-- No cell inside `(p, q)`, at any scale, is a bubble. -/
def NoBubbleInside {A : Type*} [CommRing A] (b : ℕ) (s : Pic A) (p q : ℕ) : Prop :=
  ∀ n x y, Inside b n p q x y → ¬ Bubble b (levels b s n) x y

theorem noBubbleInside_inherited {A : Type*} [CommRing A] {b : ℕ} :
    Inherited b (NoBubbleInside b : Pic A → ℕ → ℕ → Prop) := by
  intro s p q e f he hf h n x y hin
  have := h (1 + n) x y (((inside_zero b p q).child he hf).trans hin)
  rwa [levels_add] at this

namespace Exc

variable {b k r : ℕ}

/-- `2 ^ k` colours to two. -/
def to2 (hk : 1 ≤ k) : ZMod (2 ^ k) →+* ZMod 2 :=
  ZMod.castHom (dvd_pow_self 2 (by omega)) (ZMod 2)

/-- `2 ^ k` colours to four. -/
def to4 (hk : 2 ≤ k) : ZMod (2 ^ k) →+* ZMod 4 :=
  ZMod.castHom (show 4 ∣ 2 ^ k from pow_dvd_pow 2 hk) (ZMod 4)

theorem two_pow_zero : ((2 : ℕ) : ZMod (2 ^ k)) ^ k = 0 := by
  rw [← Nat.cast_pow, ZMod.natCast_self]

/-- Up to sums of high order the state is `2 ^ i` times another one. -/
def Lev (k i : ℕ) (v : St (ZMod (2 ^ k))) : Prop :=
  ∃ u w, v = St.lin (2 ^ i) u w ∧ St.Low k w

/-- `z` is `2 ^ i` times an odd number, `i < r`, and will stay so. -/
def Locked (hk : 1 ≤ k) (r : ℕ) (v : St (ZMod (2 ^ k))) : Prop :=
  ∃ i < r, ∃ u w, v = St.lin (2 ^ i) u w ∧ St.Low k w ∧ low (u.map (to2 hk)) = settled

/-- `2 ^ r` times a state that is dead for four colours. -/
def Dead (hk : 2 ≤ k) (r : ℕ) (v : St (ZMod (2 ^ k))) : Prop :=
  ∃ u w, v = St.lin (2 ^ r) u w ∧ St.Low k w ∧ Good (low (u.map (to4 hk)))

variable (hb : b % 4 = 2)
include hb

theorem low2 (e f : ℕ) (v : St (ZMod 2)) : low (v.child b e f) = (low v).child 0 1 0
    (e : ZMod 2) ((e.choose 2 : ℕ) : ZMod 2) ((e.choose 3 : ℕ) : ZMod 2)
    (f : ZMod 2) ((f.choose 2 : ℕ) : ZMod 2) ((f.choose 3 : ℕ) : ZMod 2) := by
  obtain ⟨e1, e2, e3⟩ := binom_mod_two hb
  rw [low_child_eq (by rw [e1]; decide), e1, e2, e3]

theorem low_go2 (ds : List (ℕ × ℕ)) (v : St (ZMod 2)) : low (v.go b ds) = (low v).go 0 1 0 ds := by
  obtain ⟨e1, e2, e3⟩ := binom_mod_two hb
  rw [low_go (by rw [e1]; decide), e1, e2, e3]

theorem locked_child (hk : 1 ≤ k) (e f : ℕ) {v : St (ZMod (2 ^ k))} (h : Locked hk r v) :
    Locked hk r (v.child b e f) := by
  obtain ⟨i, hi, u, w, h, hw, hs⟩ := h
  refine ⟨i, hi, u.child b e f, w.child b e f, by rw [h, St.child_lin],
    hw.child (n := 2) (k := k) (by omega) two_pow_zero le_rfl e f, ?_⟩
  rw [← St.child_map, low2 hb, hs]; exact settled_child _ _ _ _ _ _

theorem locked_go (hk : 1 ≤ k) (ds : List (ℕ × ℕ)) {v : St (ZMod (2 ^ k))} (h : Locked hk r v) :
    Locked hk r (v.go b ds) := by
  induction ds generalizing v with
  | nil => exact h
  | cons d ds ih => exact ih (locked_child hb hk d.1 d.2 h)

theorem dead_bubble (hk : 2 ≤ k) (hr : k = r + 2) {s : Pic (ZMod (2 ^ k))} {p q : ℕ}
    (h : Dead hk r (st s p q)) : Bubble b s p q := by
  have h2b : 2 ∣ b := by omega
  have four : ∀ y : ZMod (2 ^ k), to4 hk y = 0 → 2 ^ r * y = 0 := by
    intro y hy
    have := NeZero.mk (pow_ne_zero k two_ne_zero)
    rw [← ZMod.natCast_zmod_val y] at hy ⊢
    rw [map_natCast, ZMod.natCast_eq_zero_iff] at hy
    obtain ⟨c, hc⟩ := hy
    rw [hc]
    have : ((2 ^ r * (4 * c) : ℕ) : ZMod (2 ^ k)) = 0 := by
      rw [ZMod.natCast_eq_zero_iff, hr, pow_add]; exact ⟨c, by ring⟩
    push_cast at this ⊢; exact this
  obtain ⟨e1, -, -⟩ := binom_mod_four hb
  refine (bubble_iff_quiet (by omega) s p q).2
    (quiet_of_invariant (fun s p q => Dead hk r (st s p q)) ?_ ?_ (by omega) h)
  · rintro s p q ⟨u, w, h, hw, ⟨g1, -, g3, -, g5, -⟩, -⟩
    have h1 : (st s p q).p 0 0 = 0 := by
      rw [h]; change 2 ^ r * u.p 0 0 + w.p 0 0 = 0
      rw [four _ g1, (hw 0 (by omega) 0 (by omega)).1, add_zero]
    have h2 : (st s p q).p 1 0 = 0 := by
      rw [h]; change 2 ^ r * u.p 1 0 + w.p 1 0 = 0
      rw [four _ g3, (hw 1 (by omega) 0 (by omega)).1, add_zero]
    have h3 : (st s p q).r 0 0 = 0 := by
      rw [h]; change 2 ^ r * u.r 0 0 + w.r 0 0 = 0
      rw [four _ g5, (hw 0 (by omega) 0 (by omega)).2, add_zero]
    exact ⟨h1, fun e _ => by rw [T_st, h1, h2, h3]; ring⟩
  · rintro s p q e f he hf ⟨u, w, h, hw, g⟩
    refine ⟨u.child b e f, w.child b e f, by rw [st_step he hf, h, St.child_lin],
      hw.child (n := 2) (k := k) h2b two_pow_zero le_rfl e f, ?_⟩
    rw [← St.child_map, low_child_eq (by rw [e1]; decide), e1]
    exact g.child (by decide) _ _ _ _ _ _ _ _

/-- A locked cell contains no bubble (by Lemma 8.1). -/
theorem locked_never (hk : 1 ≤ k) (hr : k = r + 2) {s : Pic (ZMod (2 ^ k))} {p q : ℕ}
    (h : Locked hk r (st s p q)) : NoBubbleInside b s p q := by
  have hb0 : 0 < b := by omega
  have hinh : Inherited b (fun (s : Pic (ZMod (2 ^ k))) p q => Locked hk r (st s p q)) := by
    intro s p q e f he hf h; rw [st_step he hf]; exact locked_child hb hk e f h
  have := NeZero.mk (pow_ne_zero k two_ne_zero)
  have hu : IsUnit ((b : ZMod (2 ^ k)) - 1) := by
    have h1 : ((b - 1 : ℕ) : ZMod (2 ^ k)) = (b : ZMod (2 ^ k)) - 1 := by
      rw [Nat.cast_sub (by omega), Nat.cast_one]
    rw [← h1, ZMod.isUnit_iff_coprime]
    exact Nat.Coprime.pow_right _ ((Nat.coprime_two_right).2 (Nat.odd_iff.2 (by omega)))
  intro n x y hin hB
  obtain ⟨d, hd⟩ := bubble_z (by omega) hu hB
  have hi : Inside b d x y (b ^ d * x) (b ^ d * y) := by
    have : 0 < b ^ d := pow_pos hb0 d
    exact ⟨Nat.mul_div_cancel_left _ this, Nat.mul_div_cancel_left _ this⟩
  have hz : (b : ZMod (2 ^ k)) ^ 2 * (st (levels b (levels b s n) d) (b ^ d * x) (b ^ d * y)).p 2 2 = 0 :=
    hd d le_rfl _ _ hi
  have hl := hinh.inside hb0 h (n + d) _ _ (hin.trans hi)
  rw [levels_add] at hl
  obtain ⟨i, hir, u, w, he, hw, hs⟩ := hl
  rw [he] at hz
  change (b : ZMod (2 ^ k)) ^ 2 * (2 ^ i * u.p 2 2 + w.p 2 2) = 0 at hz
  rw [(hw 2 (by omega) 2 (by omega)).1, add_zero] at hz
  have h22 : to2 hk (u.p 2 2) = 1 := congrArg L.p22 hs
  generalize u.p 2 2 = y at hz h22
  rw [← ZMod.natCast_zmod_val y] at hz h22
  rw [map_natCast] at h22
  have hodd : ¬ 2 ∣ y.val := by
    intro h; rw [(ZMod.natCast_eq_zero_iff _ _).2 h] at h22; exact absurd h22 (by decide)
  obtain ⟨c, rfl⟩ : ∃ c, b = 2 * c := ⟨b / 2, by omega⟩
  have hc : ¬ 2 ∣ c := by omega
  have hz' : (((2 * c) ^ 2 * (2 ^ i * y.val) : ℕ) : ZMod (2 ^ k)) = 0 := by push_cast at hz ⊢; exact hz
  rw [ZMod.natCast_eq_zero_iff] at hz'
  have h3 : 2 ^ (i + 2) * 2 ∣ 2 ^ (i + 2) * (c ^ 2 * y.val) := by
    refine ((pow_dvd_pow 2 (show i + 3 ≤ k by omega)).trans hz').trans (dvd_of_eq ?_)
    rw [pow_add]; ring
  have h4 := Nat.dvd_of_mul_dvd_mul_left (by positivity) h3
  rcases Nat.prime_two.dvd_mul.1 h4 with h5 | h5
  · exact hc (Nat.prime_two.dvd_of_dvd_pow h5)
  · exact hodd h5

/-- One round: settle, then wait for the high orders. -/
def round (k : ℕ) : List (ℕ × ℕ) := Eight.settle ++ List.replicate k (0, 0)

theorem even2 (e : ℕ) {i j : ℕ} (h : j < 2 * i) : (kap b e i j : ZMod 2) = 0 := by
  have h1 := pow_dvd_kap (show 2 ∣ b by omega) e i j
  obtain ⟨y, hy⟩ := (pow_dvd_pow ((2 : ℕ) : ℤ) (show 1 ≤ 2 * i - j by omega)).trans h1
  rw [hy]; push_cast; rw [show (2 : ZMod 2) = 0 from rfl]; ring

theorem low_wait (m : ℕ) {v : St (ZMod 2)} (h : St.Low 2 v) :
    St.Low (2 + m) (v.go b (List.replicate m (0, 0))) := by
  induction m with
  | zero => exact h
  | succ m ih =>
    rw [List.replicate_succ', St.go_append]
    refine ih.child' (N' := 2 + (m + 1)) (fun e i j hi hj => even2 hb e (by omega))
      (fun e i j hi hj => ?_) 0 0
    rw [jap, ite_eq_right (by omega)]; push_cast
    rw [even2 hb e (by omega), even2 hb e (by omega), sub_zero]

omit hb in
theorem low_of_zero2 {v : St (ZMod 2)} (h : low v = Eight.zero2) : St.Low 2 v := by
  simp only [low, Eight.zero2, L.mk.injEq] at h
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18⟩ := h
  intro a ha c hc
  interval_cases a <;> interval_cases c
  exacts [⟨h1, h10⟩, ⟨h2, h11⟩, ⟨h3, h12⟩, ⟨h4, h13⟩, ⟨h5, h14⟩, ⟨h6, h15⟩, ⟨h7, h16⟩, ⟨h8, h17⟩,
    ⟨h9, h18⟩]

omit hb in
theorem even_div (hk : 1 ≤ k) (y : ZMod (2 ^ k)) (hy : to2 hk y = 0) : ∃ z, y = 2 * z := by
  have := NeZero.mk (pow_ne_zero k two_ne_zero)
  rw [← ZMod.natCast_zmod_val y, map_natCast, ZMod.natCast_eq_zero_iff] at hy
  obtain ⟨c, hc⟩ := hy
  exact ⟨c, by rw [← ZMod.natCast_zmod_val y, hc]; push_cast; ring⟩

theorem round_step (hk : 1 ≤ k) {i : ℕ} (hi : i < r) {v : St (ZMod (2 ^ k))} (h : Lev k i v) :
    Locked hk r (v.go b (round k)) ∨ Lev k (i + 1) (v.go b (round k)) := by
  obtain ⟨u, w, rfl, hw⟩ := h
  have h2b : 2 ∣ b := by omega
  have hw' := hw.go (n := 2) (k := k) h2b two_pow_zero le_rfl
  have hlow : low ((u.go b Eight.settle).map (to2 hk)) = (low (u.map (to2 hk))).go 0 1 0 Eight.settle := by
    rw [← St.go_map, low_go2 hb]
  rcases Eight.settle_all (low (u.map (to2 hk))) with h | h
  · right
    rw [h] at hlow
    have h3 := low_wait hb k (low_of_zero2 hlow)
    rw [St.go_map, ← St.go_append] at h3
    have h4 : St.Low k ((u.go b (round k)).map (to2 hk)) := fun a ha c hc =>
      h3 a (by omega) c (by omega)
    obtain ⟨u', c, hu, hc⟩ := h4.divide_hom _ 2 (even_div hk)
    refine ⟨u', St.lin (2 ^ i) c (w.go b (round k)), ?_, ?_⟩
    · rw [St.go_lin, hu]; ext a c' <;> simp only [St.lin] <;> ring
    · intro a ha c' hc'
      have h5 := hc a ha c' hc'
      have h6 := hw' (round k) a ha c' hc'
      simp [St.lin, h5.1, h5.2, h6.1, h6.2]
  · left
    rw [round, St.go_append]
    refine locked_go hb hk _ ⟨i, hi, u.go b Eight.settle, w.go b Eight.settle, St.go_lin _ _ _ _ _, hw' _, ?_⟩
    rw [hlow, h]

theorem rounds (hk : 1 ≤ k) (v : St (ZMod (2 ^ k))) : ∀ i ≤ r,
    Locked hk r (v.go b (List.replicate i (round k)).flatten) ∨
      Lev k i (v.go b (List.replicate i (round k)).flatten) := by
  intro i
  induction i with
  | zero =>
    intro _; right
    exact ⟨v, ⟨fun _ _ => 0, fun _ _ => 0⟩, by ext <;> simp [St.lin, St.go], fun _ _ _ _ => ⟨rfl, rfl⟩⟩
  | succ i ih =>
    intro hi
    rw [List.replicate_succ', List.flatten_append, List.flatten_singleton, St.go_append]
    rcases ih (by omega) with h | h
    · exact Or.inl (locked_go hb hk _ h)
    · exact round_step hb hk (by omega) h

/-- The address for `2 ^ (r+2)` colours. -/
def path (k r : ℕ) : List (ℕ × ℕ) := (List.replicate r (round k)).flatten ++ four

theorem path_final (hk : 2 ≤ k) (v : St (ZMod (2 ^ k))) :
    Locked (by omega : 1 ≤ k) r (v.go b (path k r)) ∨ Dead hk r (v.go b (path k r)) := by
  rw [path, St.go_append]
  rcases rounds hb (r := r) (by omega : 1 ≤ k) v r le_rfl with h | ⟨u, w, h, hw⟩
  · exact Or.inl (locked_go hb _ _ h)
  · right
    obtain ⟨e1, e2, e3⟩ := binom_mod_four hb
    refine ⟨u.go b four, w.go b four, by rw [h, St.go_lin],
      hw.go (n := 2) (k := k) (by omega) two_pow_zero le_rfl _, ?_⟩
    rw [← St.go_map, low_go (by rw [e1]; decide), e1, e3]
    exact L.check _ _ _ four Good (by decide) (fun x u w => Good.lin x) (four_check _ e2) _

theorem digits_path : Digits b (path k r) := by
  have small : ∀ d ∈ path k r, d.1 < 2 ∧ d.2 < 2 := by
    intro d hd
    rcases List.mem_append.1 hd with h | h
    · obtain ⟨l, hl, hdl⟩ := List.mem_flatten.1 h
      obtain ⟨-, rfl⟩ := List.mem_replicate.1 hl
      rcases List.mem_append.1 hdl with h | h
      · exact (by decide : ∀ d ∈ Eight.settle, d.1 < 2 ∧ d.2 < 2) d h
      · obtain ⟨-, rfl⟩ := List.mem_replicate.1 h; decide
    · exact (by decide : ∀ d ∈ four, d.1 < 2 ∧ d.2 < 2) d h
  exact fun d hd => ⟨by have := (small d hd).1; omega, by have := (small d hd).2; omega⟩

/-- The dichotomy for `2 ^ k` colours, `k ≥ 2`. -/
theorem reaches (hk : 2 ≤ k) : ∃ ds, Reaches b
    (fun (s : Pic (ZMod (2 ^ k))) p q => Bubble b s p q ∨ NoBubbleInside b s p q) ds := by
  obtain ⟨r, hr⟩ : ∃ r, k = r + 2 := ⟨k - 2, by omega⟩
  refine ⟨path k r, digits_path hb, fun s p q => ?_⟩
  have h := path_final hb (r := r) hk (st s p q)
  rw [← st_go _ (digits_path hb)] at h
  rcases h with h | h
  · exact Or.inr (locked_never hb _ hr h)
  · exact Or.inl (dead_bubble hb hk hr h)

end Exc

/-- **Theorem 8.2, dichotomy.**  Let every prime of `m` divide `b`.  A fixed address leads from every cell of
every doodle to a cell that is a bubble or contains no bubble at any scale. -/
theorem dichotomy {b m : ℕ} (hb : 2 ≤ b) (hm : m ≠ 0) (hd : ∀ ℓ, ℓ.Prime → ℓ ∣ m → ℓ ∣ b) :
    ∃ ds, Reaches b (fun (s : Pic (ZMod m)) p q => Bubble b s p q ∨ NoBubbleInside b s p q) ds := by
  by_cases hex : 8 ∣ m ∧ b % 4 = 2
  · obtain ⟨h8, h4⟩ := hex
    obtain ⟨k, o, ho, rfl⟩ := Nat.exists_eq_two_pow_mul_odd hm
    have hc : (2 ^ k).Coprime o := (Nat.coprime_two_left.2 ho).pow_left k
    have hk : 2 ≤ k := by
      by_contra hk
      have h1 : 8 ∣ 2 ^ k := (Nat.Coprime.dvd_of_dvd_mul_right
        (show (8 : ℕ).Coprime o from (Nat.coprime_two_left.2 ho).pow_left 3) h8)
      have := Nat.le_of_dvd (by positivity) h1
      interval_cases k <;> simp at this
    have ho0 : o ≠ 0 := fun h => hm (by simp [h])
    obtain ⟨d₁, hd₁, u₁⟩ := Exc.reaches h4 hk
    obtain ⟨d₂, hd₂, u₂⟩ := exists_universal_all hb ho0 (fun ℓ h1 h2 => hd ℓ h1 (h2.mul_left _))
      (fun h => (Nat.not_even_iff_odd.2 ho) (even_iff_two_dvd.2 ((show 2 ∣ 8 by norm_num).trans h.1)))
    have := NeZero.mk hm
    let φ₁ := ZMod.castHom (Nat.dvd_mul_right (2 ^ k) o) (ZMod (2 ^ k))
    let φ₂ := ZMod.castHom (Nat.dvd_mul_left o (2 ^ k)) (ZMod o)
    have sep : ∀ a : ZMod (2 ^ k * o), φ₁ a = 0 → φ₂ a = 0 → a = 0 := by
      intro a h1 h2
      rw [← ZMod.natCast_zmod_val a] at h1 h2 ⊢
      rw [map_natCast, ZMod.natCast_eq_zero_iff] at h1 h2
      exact (ZMod.natCast_eq_zero_iff _ _).2 (hc.mul_dvd_of_dvd_of_dvd h1 h2)
    refine ⟨d₁ ++ d₂, hd₁.append hd₂, fun s p q => ?_⟩
    rw [List.length_append, levels_add, goX_append, goY_append]
    rcases u₁ (s.map φ₁) p q with h | h
    · left
      have a₁ := h.inside hb (inside_go d₂ hd₂ _ _)
      rw [← levels_add, levels_map, levels_add] at a₁
      have a₂ := u₂ ((levels b s d₁.length).map φ₂) (goX b p d₁) (goY b q d₁)
      rw [levels_map] at a₂
      intro n x y hin
      have b₁ := a₁ n x y hin
      have b₂ := a₂ n x y hin
      rw [levels_map] at b₁ b₂
      exact ⟨fun h => sep _ (b₁.1 h) (b₂.1 h), fun h => sep _ (b₁.2 h) (b₂.2 h)⟩
    · right
      have h' := noBubbleInside_inherited.inside (by omega) h _ _ _ (inside_go d₂ hd₂ _ _)
      intro n x y hin hB
      refine h' n x y hin ?_
      have := hB.map φ₁
      rwa [← levels_add, ← levels_add, ← levels_map, levels_add, levels_add] at this
  · obtain ⟨ds, hu⟩ := exists_universal_all hb hm hd hex
    exact ⟨ds, hu.1, fun s p q => Or.inl (hu.2 s p q)⟩

/-- **Theorem 8.2, in terms of area.**  The cells at level `n` that neither are bubbles nor exclude bubbles
cover a share of the page that tends to `0`, in every cell of every doodle. -/
theorem almost_all {b m : ℕ} (hb : 2 ≤ b) (hm : m ≠ 0) (hd : ∀ ℓ, ℓ.Prime → ℓ ∣ m → ℓ ∣ b)
    (s : Pic (ZMod m)) (p q : ℕ) :
    Filter.Tendsto (fun n => ((bad b (fun s p q => Bubble b s p q ∨ NoBubbleInside b s p q) s p q n).card : ℝ)
      / ((b : ℝ) ^ n) ^ 2) Filter.atTop (nhds 0) := by
  have hI : Inherited b (fun (s : Pic (ZMod m)) p q => Bubble b s p q ∨ NoBubbleInside b s p q) := by
    rintro s p q e f he hf (h | h)
    · exact Or.inl (inherited_bubble hb s p q e f he hf h)
    · exact Or.inr (noBubbleInside_inherited s p q e f he hf h)
  obtain ⟨ds, hu⟩ := dichotomy hb hm hd
  have h0 : Digits b [(0, 0)] := by simp [Digits]; omega
  have hu' : Reaches b (fun (s : Pic (ZMod m)) p q => Bubble b s p q ∨ NoBubbleInside b s p q)
      (ds ++ [(0, 0)]) := by
    refine ⟨hu.1.append h0, fun s p q => ?_⟩
    rw [List.length_append, levels_add, goX_append, goY_append]
    exact hI.inside (by omega) (hu.2 s p q) _ _ _ (inside_go _ h0 _ _)
  exact bad_tendsto hb hI hu' (by simp) s p q

end Conant
