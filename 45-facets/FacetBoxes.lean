import FacetSides
/-! # Every cell lies in a box of one of the kinds -/
set_option linter.all false
set_option maxRecDepth 100000
namespace Facets
open Blocks Conant

theorem bits_all : ((List.range 256).all fun s => (Nat.beq (kid 0 0 s % 2) (s % 2) && Nat.beq (kid 0 1 s % 2) (s % 2)) &&
    (Nat.beq (kid 0 0 s / 2 % 2) (s / 2 % 2) && Nat.beq (kid 1 0 s / 2 % 2) (s / 2 % 2))) = true := by decide +kernel
theorem bit_v {s f : ℕ} (hs : s < 256) (hf : f < 2) : kid 0 f s % 2 = s % 2 := by
  have h := List.all_eq_true.1 bits_all s (List.mem_range.2 hs)
  simp only [Bool.and_eq_true, Nat.beq_eq] at h
  interval_cases f; exacts [h.1.1, h.1.2]
theorem bit_h {s e : ℕ} (hs : s < 256) (he : e < 2) : kid e 0 s / 2 % 2 = s / 2 % 2 := by
  have h := List.all_eq_true.1 bits_all s (List.mem_range.2 hs)
  simp only [Bool.and_eq_true, Nat.beq_eq] at h
  interval_cases e; exacts [h.2.1, h.2.2]

def Kind.W (k : Kind) (K : ℕ) : ℕ := size k.LW k.cW K
def Kind.H (k : Kind) (K : ℕ) : ℕ := size k.LH k.cH (K + k.d)

/-- The cells from `(x,y)` on, `k.W K` across and `k.H K` down, have the states of the kind `k`, and the lines at the right and the lower end
are drawn or are the edge of the page. -/
structure Box (n : ℕ) (k : Kind) (K x y : ℕ) : Prop where
  three : 3 ≤ K
  right : x + k.W K ≤ 2 ^ n
  low : y + k.H K ≤ 2 ^ n
  cells : ∀ i < k.W K, ∀ j < k.H K, state n (x + i) (y + j) = tab k (cls k.LW (k.W K) i) (cls k.LH (k.H K) j)
  rline : x + k.W K = 2 ^ n ∨ ∀ j < k.H K, state n (x + k.W K) (y + j) % 2 = 1
  lline : y + k.H K = 2 ^ n ∨ ∀ i < k.W K, state n (x + i) (y + k.H K) / 2 % 2 = 1

/-- The exponent of a new facet. -/
def expo (k q : Kind) (K : ℕ) : ℕ := if k.LW || k.LH then (if q.LW then K + 1 else K + k.d + 1) else 3

theorem form {k : Kind} (h : formOK k = true) : 1 ≤ k.cW ∧ 1 ≤ k.cH ∧ (k.LW = true → k.cW ≤ 2) ∧ (k.LH = true → k.cH ≤ 2) := by
  simp only [formOK, Bool.and_eq_true, Nat.ble_eq, Bool.or_eq_true, Bool.not_eq_true'] at h
  refine ⟨h.1, h.2.1, fun e => ?_, fun e => ?_⟩
  · rcases h.2.2.1 with a | a; · simp [e] at a
    exact a
  · rcases h.2.2.2 with a | a; · simp [e] at a
    exact a

theorem expo_W {k q : Kind} {K : ℕ} (h : expOK k q = true) (e : q.LW = true) : expo k q K = if k.LW then K + 1 else 3 + 0 := by
  simp only [expOK, e, Bool.true_and, Bool.not_true, Bool.false_or] at h
  cases h1 : k.LW <;> cases h2 : k.LH <;> simp_all [expo]
theorem expo_H {k q : Kind} {K : ℕ} (h : expOK k q = true) (e : q.LH = true) (hk : k.LW = false ∨ k.LH = false → k.LW = true ∨ k.LH = true → k.d = 0) :
    expo k q K + q.d = if k.LH then K + k.d + 1 else 3 + q.d := by
  cases h1 : k.LW <;> cases h2 : k.LH <;> cases h3 : q.LW <;> simp_all [expo, expOK] <;> omega
theorem expo_d {k q : Kind} (h : expOK k q = true) (hk : (k.LW && k.LH) = true → k.d ≤ 1) : q.d ≤ 1 ∧ ((q.LW && q.LH) = false → q.d = 0) := by
  cases h1 : k.LW <;> cases h2 : k.LH <;> cases h3 : q.LW <;> cases h4 : q.LH <;> simp_all [expOK]

/-- What the finite check says about a kind, with the bound on `d` that is passed on. -/
structure Good (q : ℕ) : Prop where
  lt : q < data.length
  d1 : (kindAt q).d ≤ 1
  d0 : ((kindAt q).LW && (kindAt q).LH) = false → (kindAt q).d = 0

theorem kind_ok {q : ℕ} (h : q < data.length) : kindOK (data[q]) = true := List.all_eq_true.1 all_ok _ (List.getElem_mem h)
theorem kindAt_eq {q : ℕ} (h : q < data.length) : kindAt q = (data[q]).1 ∧ rulesAt q = (data[q]).2 := by
  simp [kindAt, rulesAt, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem h]

theorem kid_state (n x y : ℕ) : state (n + 1) x y = kid (x % 2) (y % 2) (state n (x / 2) (y / 2)) := rfl

/-- **One level.**  A piece across and a piece down of the double of a box make a box. -/
theorem Box.step {n q K x y : ℕ} (g : Good q) (B : Box n (kindAt q) K x y) {r : Slab × Slab × ℕ} (hr : ruleOK (kindAt q) r = true)
    (hform : formOK (kindAt q) = true) {p p' : ℕ} (hp : spot r.1 ((kindAt q).W K) p = true) (hp' : spot r.2.1 ((kindAt q).H K) p' = true) :
    Good r.2.2 ∧ Box (n + 1) (kindAt r.2.2) (expo (kindAt q) (kindAt r.2.2) K) (2 * x + start r.1 ((kindAt q).W K) p) (2 * y + start r.2.1 ((kindAt q).H K) p') ∧
      (kindAt r.2.2).W (expo (kindAt q) (kindAt r.2.2) K) = width r.1 ((kindAt q).W K) ∧
      (kindAt r.2.2).H (expo (kindAt q) (kindAt r.2.2) K) = width r.2.1 ((kindAt q).H K) := by
  obtain ⟨s, t, m⟩ := r
  simp only at hp hp' hr ⊢
  simp only [ruleOK, Bool.and_eq_true, Nat.blt_eq, List.all_eq_true, Nat.beq_eq] at hr
  obtain ⟨⟨fw, fh, fe, fm⟩, hcells, hright, hlow⟩ := hr
  simp only [Bool.or_eq_true, Bool.and_eq_true, List.all_eq_true, Nat.beq_eq] at hright hlow
  obtain ⟨c1, c2, c3, c4⟩ := form hform
  have gd := expo_d fe (fun _ => g.d1)
  generalize hk : kindAt q = k at *
  generalize hq' : kindAt m = q' at *
  have hdk : k.LW = false ∨ k.LH = false → k.LW = true ∨ k.LH = true → k.d = 0 := fun h _ => by
    have := g.d0; rw [hk] at this; apply this; rcases h with h | h <;> simp [h]
  have LW : k.LW = true → k.cW ≤ 2 ∧ 3 ≤ K := fun h => ⟨c3 h, B.three⟩
  have LH : k.LH = true → k.cH ≤ 2 ∧ 3 ≤ K + k.d := fun h => ⟨c4 h, by have := B.three; omega⟩
  have w1 : width s (k.W K) = q'.W (expo k q' K) := width_eq fw c1 (fun h => expo_W fe h) (fun _ => by omega)
  have w2 : width t (k.H K) = q'.H (expo k q' K) := width_eq fh c2 (fun h => by
    have := expo_H (K := K) fe h hdk; rw [this]) (fun _ => gd.1)
  have B3 := B.three; have Br := B.right; have Bl := B.low
  have hpw : 2 ^ (n + 1) = 2 * 2 ^ n := by ring
  -- the pieces stay inside the double
  have hS : start s (k.W K) p + width s (k.W K) ≤ 2 * k.W K := by
    cases ho : outer k.cW s with
    | true => exact (outer_end fw c1 LW hp ho).le
    | false => rcases hright with h | h
               · rw [ho] at h; cases h
               · exact (ends_mem fw c1 LW hp ho h.1).2.2.le
  have hT : start t (k.H K) p' + width t (k.H K) ≤ 2 * k.H K := by
    cases ho : outer k.cH t with
    | true => exact (outer_end fh c2 LH hp' ho).le
    | false => rcases hlow with h | h
               · rw [ho] at h; cases h
               · exact (ends_mem fh c2 LH hp' ho h.1).2.2.le
  have parent : ∀ X < 2 * k.W K, ∀ Y < 2 * k.H K, state (n + 1) (2 * x + X) (2 * y + Y) =
      kid (X % 2) (Y % 2) (tab k (cls k.LW (k.W K) (X / 2)) (cls k.LH (k.H K) (Y / 2))) := fun X hX Y hY => by
    rw [kid_state, show (2 * x + X) % 2 = X % 2 by omega, show (2 * y + Y) % 2 = Y % 2 by omega, show (2 * x + X) / 2 = x + X / 2 by omega,
      show (2 * y + Y) / 2 = y + Y / 2 by omega, B.cells _ (by omega) _ (by omega)]
  refine ⟨⟨fm, by rw [hq']; exact gd.1, by rw [hq']; exact gd.2⟩, ⟨?_, ?_, ?_, ?_, ?_, ?_⟩, w1.symm, w2.symm⟩
  · unfold expo; split_ifs <;> omega
  · rw [← w1]; omega
  · rw [← w2]; omega
  · intro i hi j hj
    rw [← w1] at hi ⊢; rw [← w2] at hj ⊢
    rw [add_assoc, add_assoc, parent _ (by omega) _ (by omega)]
    exact hcells _ (trip_mem fw c1 LW hp hi) _ (trip_mem fh c2 LH hp' hj)
  · rw [← w1, ← w2, add_assoc]
    cases ho : outer k.cW s with
    | true =>
      have e := outer_end fw c1 LW hp ho
      change start s (k.W K) p + width s (k.W K) = 2 * k.W K at e
      rw [e]
      rcases B.rline with h | h
      · left; omega
      · right; intro j hj
        rw [kid_state, show (2 * x + 2 * k.W K) % 2 = 0 by omega, show (2 * x + 2 * k.W K) / 2 = x + k.W K by omega, bit_v (state_lt _ _ _) (Nat.mod_lt _ two_pos),
          show (2 * y + start t (k.H K) p' + j) / 2 = y + (start t (k.H K) p' + j) / 2 by omega]
        exact h _ (by omega)
    | false =>
      right; intro j hj
      rcases hright with h | h
      · rw [ho] at h; cases h
      · obtain ⟨e1, e2, e3⟩ := ends_mem fw c1 LW hp ho h.1
        change (start s (k.W K) p + width s (k.W K)) % 2 = 1 at e2
        change start s (k.W K) p + width s (k.W K) < 2 * k.W K at e3
        rw [add_assoc, parent _ e3 _ (by omega), e2]
        exact h.2 _ e1 _ (trip_mem fh c2 LH hp' hj)
  · rw [← w1, ← w2, add_assoc]
    cases ho : outer k.cH t with
    | true =>
      have e := outer_end fh c2 LH hp' ho
      change start t (k.H K) p' + width t (k.H K) = 2 * k.H K at e
      rw [e]
      rcases B.lline with h | h
      · left; omega
      · right; intro i hi
        rw [kid_state, show (2 * y + 2 * k.H K) % 2 = 0 by omega, show (2 * y + 2 * k.H K) / 2 = y + k.H K by omega, bit_h (state_lt _ _ _) (Nat.mod_lt _ two_pos),
          show (2 * x + start s (k.W K) p + i) / 2 = x + (start s (k.W K) p + i) / 2 by omega]
        exact h _ (by omega)
    | false =>
      right; intro i hi
      rcases hlow with h | h
      · rw [ho] at h; cases h
      · obtain ⟨e1, e2, e3⟩ := ends_mem fh c2 LH hp' ho h.1
        change (start t (k.H K) p' + width t (k.H K)) % 2 = 1 at e2
        change start t (k.H K) p' + width t (k.H K) < 2 * k.H K at e3
        rw [add_assoc, parent _ (by omega) _ e3, e2]
        exact h.2 _ e1 _ (trip_mem fw c1 LW hp hi)

/-- The double of a box is filled by boxes. -/
theorem Box.fill {n q K x y : ℕ} (g : Good q) (B : Box n (kindAt q) K x y) {X Y : ℕ} (hX : X < 2 * (kindAt q).W K) (hY : Y < 2 * (kindAt q).H K) :
    ∃ r ∈ rulesAt q, ∃ p p', spot r.1 ((kindAt q).W K) p = true ∧ spot r.2.1 ((kindAt q).H K) p' = true ∧
      (start r.1 ((kindAt q).W K) p ≤ X ∧ X < start r.1 ((kindAt q).W K) p + width r.1 ((kindAt q).W K)) ∧
      (start r.2.1 ((kindAt q).H K) p' ≤ Y ∧ Y < start r.2.1 ((kindAt q).H K) p' + width r.2.1 ((kindAt q).H K)) := by
  have ok := kind_ok g.lt
  rw [kindOK, ← (kindAt_eq g.lt).1, ← (kindAt_eq g.lt).2] at ok
  simp only [Bool.and_eq_true] at ok
  obtain ⟨o1, -, o3, o4⟩ := ok
  obtain ⟨c1, c2, c3, c4⟩ := form o1
  obtain ⟨Z, hZ, z⟩ := hit_rep (L := (kindAt q).LW) (K := K) c1 (fun h => ⟨c3 h, B.three⟩) hX
  obtain ⟨Z', hZ', z'⟩ := hit_rep (L := (kindAt q).LH) (K := K + (kindAt q).d) c2 (fun h => ⟨c4 h, by have := B.three; omega⟩) hY
  have h1 := List.all_eq_true.1 o4 Z (List.mem_range.2 hZ)
  have h2 := List.all_eq_true.1 h1 Z' (List.mem_range.2 hZ')
  obtain ⟨r, hr, h3⟩ := List.any_eq_true.1 h2
  obtain ⟨hr, h4⟩ := List.mem_filter.1 hr
  have ro := List.all_eq_true.1 o3 r hr
  simp only [ruleOK, Bool.and_eq_true] at ro
  obtain ⟨⟨fw, fh, -⟩, -⟩ := ro
  have two : ∀ (L : Bool) (c K : ℕ), 3 ≤ K → 2 ≤ size L c K ∨ L = false := fun L c K h => by
    cases L
    · exact Or.inr rfl
    · obtain ⟨u, hu, e⟩ := pow_form h; left; simp only [size, cond_true]; omega
  obtain ⟨p, p1, p2⟩ := hit_spot fw (z _ _ _ _ fw h4) (two _ _ _ B.three)
  obtain ⟨p', p3, p4⟩ := hit_spot fh (z' _ _ _ _ fh h3) (two _ _ _ (by have := B.three; omega))
  exact ⟨r, hr, p, p', p1, p3, p2, p4⟩

theorem root_ok : (!(kindAt 0).LW && !(kindAt 0).LH && Nat.beq (kindAt 0).cW 1 && Nat.beq (kindAt 0).cH 1 && Nat.beq (kindAt 0).d 0 && Nat.beq (tab (kindAt 0) 0 0) 71 && Nat.blt 0 data.length) = true := by
  decide +kernel
theorem root : Good 0 ∧ Box 0 (kindAt 0) 3 0 0 := by
  have h := root_ok
  simp only [Bool.and_eq_true, Bool.not_eq_true', Nat.beq_eq, Nat.blt_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩ := h
  have w : (kindAt 0).W 3 = 1 := by simp [Kind.W, size, h1, h3]
  have w' : (kindAt 0).H 3 = 1 := by simp [Kind.H, size, h2, h4]
  refine ⟨⟨h7, by omega, fun _ => h5⟩, ⟨le_rfl, by simp [w], by simp [w'], ?_, Or.inl (by simp [w]), Or.inl (by simp [w'])⟩⟩
  intro i hi j hj
  rw [w] at hi; rw [w'] at hj
  obtain rfl : i = 0 := by omega
  obtain rfl : j = 0 := by omega
  rw [h1, h2]; simp [cls, state, h6]

theorem rule_ok {q : ℕ} (g : Good q) : formOK (kindAt q) = true ∧ linesOK (kindAt q) = true ∧ ∀ r ∈ rulesAt q, ruleOK (kindAt q) r = true := by
  have ok := kind_ok g.lt
  rw [kindOK, ← (kindAt_eq g.lt).1, ← (kindAt_eq g.lt).2] at ok
  simp only [Bool.and_eq_true] at ok
  exact ⟨ok.1, ok.2.1, List.all_eq_true.1 ok.2.2.1⟩

/-- **Every cell of every page lies in a box.** -/
theorem boxes : ∀ n X Y, X < 2 ^ n → Y < 2 ^ n → ∃ q K x y, Good q ∧ Box n (kindAt q) K x y ∧
    (x ≤ X ∧ X < x + (kindAt q).W K) ∧ (y ≤ Y ∧ Y < y + (kindAt q).H K) := by
  intro n
  induction n with
  | zero =>
    intro X Y hX hY
    obtain rfl : X = 0 := by simpa using hX
    obtain rfl : Y = 0 := by simpa using hY
    have h := root_ok
    simp only [Bool.and_eq_true, Bool.not_eq_true', Nat.beq_eq, Nat.blt_eq] at h
    refine ⟨0, 3, 0, 0, root.1, root.2, ⟨le_rfl, ?_⟩, ⟨le_rfl, ?_⟩⟩
    · simp [Kind.W, size, h.1.1.1.1.1.1, h.1.1.1.1.2]
    · simp [Kind.H, size, h.1.1.1.1.1.2, h.1.1.1.2]
  | succ n ih =>
    intro X Y hX hY
    rw [pow_succ'] at hX hY
    obtain ⟨q, K, x, y, g, B, hx, hy⟩ := ih (X / 2) (Y / 2) (by omega) (by omega)
    obtain ⟨r, hr, p, p', h1, h2, h3, h4⟩ := B.fill g (X := X - 2 * x) (Y := Y - 2 * y) (by omega) (by omega)
    obtain ⟨g', B', w1, w2⟩ := B.step g ((rule_ok g).2.2 r hr) (rule_ok g).1 h1 h2
    exact ⟨r.2.2, _, _, _, g', B', ⟨by omega, by rw [w1]; omega⟩, ⟨by omega, by rw [w2]; omega⟩⟩
end Facets
