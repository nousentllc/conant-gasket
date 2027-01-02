import FacetBoxes
/-! # Theorems 5.2 and 5.3: the shapes of the facets, and that every large one starts an infinite family

`page2 n` is the drawing after `n` levels, with colours modulo `2`: `v x y` is the left side and `h x y` the upper side of the cell in column `x`
and row `y`, and a side is drawn where its colour is not `0`.  A *region* consists of the cells that can be reached from one another without
crossing a drawn side. -/
set_option linter.all false
set_option maxRecDepth 100000
namespace Facets
open Blocks Conant Fate

/-! ### Regions -/

/-- Neighbours on the page with no line between them. -/
inductive Open (n : ℕ) : ℕ × ℕ → ℕ × ℕ → Prop
  | across {x y : ℕ} : x + 1 < 2 ^ n → y < 2 ^ n → (page2 n).v (x + 1) y = 0 → Open n (x, y) (x + 1, y)
  | down {x y : ℕ} : x < 2 ^ n → y + 1 < 2 ^ n → (page2 n).h x (y + 1) = 0 → Open n (x, y) (x, y + 1)

/-- The region of a cell. -/
def region (n : ℕ) (c : ℕ × ℕ) : Set (ℕ × ℕ) := {d | Relation.EqvGen (Open n) c d}
/-- The `w × h` rectangle of cells with first cell `(x,y)`. -/
def rect (x y w h : ℕ) : Set (ℕ × ℕ) := {d | (x ≤ d.1 ∧ d.1 < x + w) ∧ (y ≤ d.2 ∧ d.2 < y + h)}
/-- `(x,y,w,h)` is a facet of the drawing: a `w × h` rectangle of cells that is the region of each of its cells. -/
def Facet (n x y w h : ℕ) : Prop := 0 < w ∧ 0 < h ∧ x + w ≤ 2 ^ n ∧ y + h ≤ 2 ^ n ∧ ∀ c ∈ rect x y w h, region n c = rect x y w h

/-- A rectangle with no line inside and with all its sides drawn, or on the edge of the page. -/
structure Walled (n x y w h : ℕ) : Prop where
  w0 : 0 < w
  h0 : 0 < h
  right : x + w ≤ 2 ^ n
  low : y + h ≤ 2 ^ n
  inV : ∀ i < w, ∀ j < h, 0 < i → (page2 n).v (x + i) (y + j) = 0
  inH : ∀ i < w, ∀ j < h, 0 < j → (page2 n).h (x + i) (y + j) = 0
  left : ∀ j < h, (page2 n).v x (y + j) ≠ 0
  top : ∀ i < w, (page2 n).h (x + i) y ≠ 0
  rline : x + w = 2 ^ n ∨ ∀ j < h, (page2 n).v (x + w) (y + j) ≠ 0
  lline : y + h = 2 ^ n ∨ ∀ i < w, (page2 n).h (x + i) (y + h) ≠ 0

theorem Walled.stay {n x y w h : ℕ} (F : Walled n x y w h) {c d : ℕ × ℕ} (o : Open n c d) : c ∈ rect x y w h ↔ d ∈ rect x y w h := by
  cases o with
  | @across a b h1 h2 h3 =>
    simp only [rect, Set.mem_setOf_eq]
    constructor
    · rintro ⟨⟨a1, a2⟩, b1, b2⟩
      refine ⟨⟨by omega, ?_⟩, b1, b2⟩
      by_contra hc
      obtain e : a + 1 = x + w := by omega
      rcases F.rline with r | r
      · omega
      · have := r (b - y) (by omega)
        rw [← e, show y + (b - y) = b by omega] at this; exact this h3
    · rintro ⟨⟨a1, a2⟩, b1, b2⟩
      refine ⟨⟨?_, by omega⟩, b1, b2⟩
      by_contra hc
      obtain e : a + 1 = x := by omega
      have := F.left (b - y) (by omega)
      rw [← e, show y + (b - y) = b by omega] at this; exact this h3
  | @down a b h1 h2 h3 =>
    simp only [rect, Set.mem_setOf_eq]
    constructor
    · rintro ⟨⟨a1, a2⟩, b1, b2⟩
      refine ⟨⟨a1, a2⟩, by omega, ?_⟩
      by_contra hc
      obtain e : b + 1 = y + h := by omega
      rcases F.lline with r | r
      · omega
      · have := r (a - x) (by omega)
        rw [← e, show x + (a - x) = a by omega] at this; exact this h3
    · rintro ⟨⟨a1, a2⟩, b1, b2⟩
      refine ⟨⟨a1, a2⟩, ?_, by omega⟩
      by_contra hc
      obtain e : b + 1 = y := by omega
      have := F.top (a - x) (by omega)
      rw [← e, show x + (a - x) = a by omega] at this; exact this h3

theorem Walled.reach {n x y w h : ℕ} (F : Walled n x y w h) : ∀ i < w, ∀ j < h, Relation.EqvGen (Open n) (x, y) (x + i, y + j) := by
  have r := F.right; have l := F.low
  have A : ∀ i < w, Relation.EqvGen (Open n) (x, y) (x + i, y) := by
    intro i
    induction i with
    | zero => intro _; exact .refl _
    | succ i ih =>
      intro hi
      exact .trans _ _ _ (ih (by omega)) (.rel _ _ (.across (by omega) (by have := F.h0; omega) (F.inV (i + 1) hi 0 F.h0 (by omega))))
  intro i hi j
  induction j with
  | zero => intro _; exact A i hi
  | succ j ih =>
    intro hj
    exact .trans _ _ _ (ih (by omega)) (.rel _ _ (.down (by omega) (by omega) (F.inH i hi (j + 1) hj (by omega))))

theorem Walled.facet {n x y w h : ℕ} (F : Walled n x y w h) : Facet n x y w h := by
  refine ⟨F.w0, F.h0, F.right, F.low, fun c hc => Set.ext fun d => ⟨fun hd => ?_, fun hd => ?_⟩⟩
  · have : ∀ a b, Relation.EqvGen (Open n) a b → (a ∈ rect x y w h ↔ b ∈ rect x y w h) := by
      intro a b e
      induction e with
      | rel a b h => exact F.stay h
      | refl a => exact Iff.rfl
      | symm a b _ ih => exact ih.symm
      | trans a b c _ _ i1 i2 => exact i1.trans i2
    exact (this c d hd).1 hc
  · obtain ⟨c1, c2⟩ := c; obtain ⟨d1, d2⟩ := d
    simp only [rect, Set.mem_setOf_eq] at hc hd
    have a := F.reach (c1 - x) (by omega) (c2 - y) (by omega)
    have b := F.reach (d1 - x) (by omega) (d2 - y) (by omega)
    rw [show x + (c1 - x) = c1 by omega, show y + (c2 - y) = c2 by omega] at a
    rw [show x + (d1 - x) = d1 by omega, show y + (d2 - y) = d2 by omega] at b
    exact .trans _ _ _ (.symm _ _ a) b

/-- Two facets with a common cell are the same. -/
theorem Facet.unique {n x y w h x' y' w' h' : ℕ} (F : Facet n x y w h) (F' : Facet n x' y' w' h') {c : ℕ × ℕ}
    (hc : c ∈ rect x y w h) (hc' : c ∈ rect x' y' w' h') : x = x' ∧ y = y' ∧ w = w' ∧ h = h' := by
  obtain ⟨w0, h0, -, -, e⟩ := F
  obtain ⟨w0', h0', -, -, e'⟩ := F'
  have E : rect x y w h = rect x' y' w' h' := (e c hc).symm.trans (e' c hc')
  have a := Set.ext_iff.1 E
  have a1 := (a (x, y)).1 ⟨⟨le_rfl, by show x < _; omega⟩, le_rfl, by show y < _; omega⟩
  have a2 := (a (x', y')).2 ⟨⟨le_rfl, by show x' < _; omega⟩, le_rfl, by show y' < _; omega⟩
  have a3 := (a (x + w - 1, y + h - 1)).1 ⟨⟨by show x ≤ x + w - 1; omega, by show x + w - 1 < _; omega⟩, by show y ≤ y + h - 1; omega, by show y + h - 1 < _; omega⟩
  have a4 := (a (x' + w' - 1, y' + h' - 1)).2 ⟨⟨by show x' ≤ x' + w' - 1; omega, by show x' + w' - 1 < _; omega⟩, by show y' ≤ y' + h' - 1; omega, by show y' + h' - 1 < _; omega⟩
  simp only [rect, Set.mem_setOf_eq] at a1 a2 a3 a4
  omega

/-! ### Boxes are facets -/

theorem class_lt {L : Bool} {c K i : ℕ} (hL : L = true → 3 ≤ K ∧ 1 ≤ c) (hi : i < size L c K) :
    cls L (size L c K) i < (bif L then 8 else c) ∧ (cls L (size L c K) i = 0 ↔ i = 0) := by
  cases L with
  | false => exact ⟨hi, Iff.rfl⟩
  | true =>
    obtain ⟨u, hu, e⟩ := pow_form (hL rfl).1
    simp only [size, cls, cond_true, e] at hi ⊢
    rw [cl_eq]; constructor <;> split_ifs <;> omega

theorem Box.walled {n q K x y : ℕ} (g : Good q) (B : Box n (kindAt q) K x y) : Walled n x y ((kindAt q).W K) ((kindAt q).H K) := by
  obtain ⟨o1, o2, -⟩ := rule_ok g
  obtain ⟨c1, c2, -, -⟩ := form o1
  have t := B.three
  have W0 : 0 < (kindAt q).W K := by
    unfold Kind.W size; cases (kindAt q).LW <;> simp only [cond_true, cond_false] <;> have := Nat.one_le_two_pow (n := K) <;> omega
  have H0 : 0 < (kindAt q).H K := by
    unfold Kind.H size; cases (kindAt q).LH <;> simp only [cond_true, cond_false] <;> have := Nat.one_le_two_pow (n := K + (kindAt q).d) <;> omega
  have r := B.right; have l := B.low
  have ins : ∀ {X Y}, X < 2 ^ n → Y < 2 ^ n → Inside 2 n 0 0 X Y := fun h1 h2 => inside_iff.2 ⟨h1, h2⟩
  have L : ∀ i < (kindAt q).W K, ∀ j < (kindAt q).H K, (state n (x + i) (y + j) % 2 = if i = 0 then 1 else 0) ∧ (state n (x + i) (y + j) / 2 % 2 = if j = 0 then 1 else 0) := by
    intro i hi j hj
    have a := class_lt (L := (kindAt q).LW) (K := K) (fun _ => ⟨t, c1⟩) hi
    have b := class_lt (L := (kindAt q).LH) (K := K + (kindAt q).d) (fun _ => ⟨by omega, c2⟩) hj
    have h1 := List.all_eq_true.1 (List.all_eq_true.1 o2 _ (List.mem_range.2 a.1)) _ (List.mem_range.2 b.1)
    simp only [Bool.and_eq_true, Nat.beq_eq] at h1
    have f : ∀ m : ℕ, (bif Nat.beq m 0 then 1 else 0 : ℕ) = if m = 0 then 1 else 0 := fun m => by cases m <;> rfl
    rw [B.cells i hi j hj]
    rw [f, f] at h1
    refine ⟨h1.1.trans (if_congr a.2 rfl rfl), h1.2.trans (if_congr b.2 rfl rfl)⟩
  refine ⟨W0, H0, r, l, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro i hi j hj h; rw [v_iff (ins (by omega) (by omega)), (L i hi j hj).1, if_neg (by omega)]
  · intro i hi j hj h; rw [h_iff (ins (by omega) (by omega)), (L i hi j hj).2, if_neg (by omega)]
  · intro j hj; rw [Ne, v_iff (ins (by omega) (by omega))]; have := (L 0 W0 j hj).1; rw [if_pos rfl, add_zero] at this; omega
  · intro i hi; rw [Ne, h_iff (ins (by omega) (by omega))]; have := (L i hi 0 H0).2; rw [if_pos rfl, add_zero] at this; omega
  · rcases B.rline with h | h
    · exact Or.inl h
    · by_cases e : x + (kindAt q).W K = 2 ^ n
      · exact Or.inl e
      · right; intro j hj; rw [Ne, v_iff (ins (by omega) (by omega)), h j hj]; omega
  · rcases B.lline with h | h
    · exact Or.inl h
    · by_cases e : y + (kindAt q).H K = 2 ^ n
      · exact Or.inl e
      · right; intro i hi; rw [Ne, h_iff (ins (by omega) (by omega)), h i hi]; omega

/-! ### Shapes -/

/-- McIlroy's numbers `1, 2, 3, 5, 9, …`. -/
def R : ℕ → ℕ
  | 0 => 1
  | k + 1 => 2 ^ k + 1

/-- The six classes: `R_k × R_k`, `R_k × R_{k+1}`, `R_k × 2R_k`, `R_{k+1} × 2R_k`, `2R_k × R_{k+2}`, `2R_k × R_{k+1}`. -/
def classSize (c : Fin 6) (k : ℕ) : ℕ × ℕ :=
  ![(R k, R k), (R k, R (k + 1)), (R k, 2 * R k), (R (k + 1), 2 * R k), (2 * R k, R (k + 2)), (2 * R k, R (k + 1))] c
/-- The shapes with a side of length `1` or `2`. -/
def Thin (w h : ℕ) : Prop := ∃ k, (w, h) = (1, R k) ∨ (w, h) = (1, 2 * R k) ∨ (w, h) = (2, R k) ∨ (w, h) = (R k, 1) ∨ (w, h) = (2 * R k, 1) ∨ (w, h) = (R k, 2) ∨
  (w, h) = (2, 4) ∨ (w, h) = (4, 2)

def isClass (c : Fin 6) (k w h : ℕ) : Bool := Nat.beq w (classSize c k).1 && Nat.beq h (classSize c k).2
/-- Two pairs of sides, the second in the class of the first with `k + 1`, for small numbers. -/
def sameClass (w h w' h' : ℕ) : Bool := (List.finRange 6).any fun c => (List.range 6).any fun k => isClass c k w h && isClass c (k + 1) w' h'
def thinB (w h : ℕ) : Bool := (List.range 7).any fun k => (Nat.beq w 1 && Nat.beq h (R k)) || ((Nat.beq w 1 && Nat.beq h (2 * R k)) || ((Nat.beq w 2 && Nat.beq h (R k)) ||
  ((Nat.beq w (R k) && Nat.beq h 1) || ((Nat.beq w (2 * R k) && Nat.beq h 1) || ((Nat.beq w (R k) && Nat.beq h 2) || ((Nat.beq w 2 && Nat.beq h 4) || (Nat.beq w 4 && Nat.beq h 2)))))))

/-- A piece that leaves out at most one place at each end. -/
def bigS (c : ℕ) (s : Slab) : Bool := match s with
  | .cross _ _ => true | .fix _ w => Nat.ble (2 * c) (w + 2) | _ => false
/-- A large new facet: in the same class with `k + 1`, or `4 × 5` after `3 × 3`. -/
def nextOK (k : Kind) (r : Slab × Slab × ℕ) : Bool := bigS k.cW r.1 && (bigS k.cH r.2.1 && (match kindAt r.2.2 with
  | q => bif k.LW then k.LH && (q.LW && (q.LH && (Nat.beq q.cW k.cW && Nat.beq q.cH k.cH))) else
    !k.LH && (sameClass k.cW k.cH (q.W 3) (q.H 3) || (Nat.beq k.cW 3 && (Nat.beq k.cH 3 && (Nat.beq (q.W 3) 4 && Nat.beq (q.H 3) 5))))))
/-- Both sides at least `3`, and the shape is right; or a thin shape. -/
def shapeOK (e : Kind × List (Slab × Slab × ℕ)) : Bool := match e.1 with
  | k => bif Nat.ble 3 (k.W 3) && Nat.ble 3 (k.H 3) then e.2.any (nextOK k)
    else bif k.LW || k.LH then (bif k.LW then !k.LH && (Nat.beq k.cH 1 || (Nat.beq k.cH 2 && Nat.beq k.cW 1)) else Nat.beq k.cW 1 || (Nat.beq k.cW 2 && Nat.beq k.cH 1))
    else thinB k.cW k.cH
theorem shapes_all : data.all shapeOK = true := by decide +kernel

theorem isClass_eq {c : Fin 6} {k w h : ℕ} (e : isClass c k w h = true) : (w, h) = classSize c k := by
  simp only [isClass, Bool.and_eq_true, Nat.beq_eq] at e; exact Prod.ext e.1 e.2
theorem sameClass_eq {w h w' h' : ℕ} (e : sameClass w h w' h' = true) : ∃ c k, (w, h) = classSize c k ∧ (w', h') = classSize c (k + 1) := by
  simp only [sameClass, List.any_eq_true, Bool.and_eq_true] at e
  obtain ⟨c, -, k, -, a, b⟩ := e; exact ⟨c, k, isClass_eq a, isClass_eq b⟩
theorem thinB_eq {w h : ℕ} (e : thinB w h = true) : Thin w h := by
  simp only [thinB, List.any_eq_true, Bool.and_eq_true, Bool.or_eq_true, Nat.beq_eq] at e
  obtain ⟨k, -, a⟩ := e; refine ⟨k, ?_⟩; simp only [Prod.mk.injEq]; exact a

theorem R_succ (k : ℕ) : R (k + 1) = 2 ^ k + 1 := rfl
/-- A kind with two long sides has one of the six shapes, for every exponent. -/
theorem class_long {a b d K : ℕ} (ha : a = 1 ∨ a = 2) (hb : b = 1 ∨ b = 2) (hd : d ≤ 1) (hK : 1 ≤ K) (h22 : ¬ (a = 2 ∧ b = 2)) :
    ∃ c k, (2 ^ K + a, 2 ^ (K + d) + b) = classSize c k ∧ (2 ^ (K + 1) + a, 2 ^ (K + 1 + d) + b) = classSize c (k + 1) := by
  obtain ⟨m, rfl⟩ : ∃ m, K = m + 1 := ⟨K - 1, by omega⟩
  have p1 : 2 ^ (m + 1) = 2 * 2 ^ m := pow_succ' 2 m
  have p2 : 2 ^ (m + 1 + 1) = 2 * 2 ^ (m + 1) := pow_succ' 2 (m + 1)
  have p3 : 2 ^ (m + 1 + 1 + 1) = 2 * 2 ^ (m + 1 + 1) := pow_succ' 2 (m + 1 + 1)
  have p4 : 2 ^ (m + 2) = 2 * 2 ^ (m + 1) := pow_succ' 2 (m + 1)
  have p5 : 2 ^ (m + 3) = 2 * 2 ^ (m + 2) := pow_succ' 2 (m + 2)
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> interval_cases d
  · exact ⟨0, m + 1 + 1, rfl, rfl⟩
  · exact ⟨1, m + 1 + 1, rfl, rfl⟩
  · refine ⟨3, m + 1, ?_, ?_⟩ <;> refine Prod.ext ?_ ?_ <;> (simp only [classSize, R_succ, add_zero]; show _ = _; simp) <;> omega
  · refine ⟨2, m + 1 + 1, ?_, ?_⟩ <;> refine Prod.ext ?_ ?_ <;> (simp only [classSize, R_succ, add_zero]; show _ = _; simp) <;> omega
  · refine ⟨5, m + 1, ?_, ?_⟩ <;> refine Prod.ext ?_ ?_ <;> (simp only [classSize, R_succ, add_zero]; show _ = _; simp) <;> omega
  · refine ⟨4, m + 1, ?_, ?_⟩ <;> refine Prod.ext ?_ ?_ <;> (simp only [classSize, R_succ, add_zero]; show _ = _; simp) <;> omega
  · exact absurd ⟨rfl, rfl⟩ h22
  · exact absurd ⟨rfl, rfl⟩ h22

theorem no22 : (data.all fun e => !(e.1.LW && (e.1.LH && (Nat.beq e.1.cW 2 && Nat.beq e.1.cH 2)))) = true := by decide +kernel

theorem shape_ok {q : ℕ} (g : Good q) : shapeOK (kindAt q, rulesAt q) = true ∧ ((kindAt q).LW = true → (kindAt q).LH = true → ¬ ((kindAt q).cW = 2 ∧ (kindAt q).cH = 2)) := by
  have e := kindAt_eq g.lt
  rw [e.1, e.2]
  refine ⟨List.all_eq_true.1 shapes_all _ (List.getElem_mem g.lt), fun h1 h2 h3 => ?_⟩
  have := List.all_eq_true.1 no22 _ (List.getElem_mem g.lt)
  simp [h1, h2, h3.1, h3.2] at this

theorem ge3 {L : Bool} {c K : ℕ} (hK : 3 ≤ K) : 3 ≤ size L c K ↔ 3 ≤ size L c 3 := by
  cases L
  · exact Iff.rfl
  · obtain ⟨u, hu, e⟩ := pow_form hK; simp only [size, cond_true, e]; omega

/-- The next facet of a kind with both sides at least `3`. -/
theorem Box.next {n q K x y : ℕ} (g : Good q) (B : Box n (kindAt q) K x y) (h1 : 3 ≤ (kindAt q).W K) (h2 : 3 ≤ (kindAt q).H K) :
    ∃ q' K' x' y', Good q' ∧ Box (n + 1) (kindAt q') K' x' y' ∧ rect x' y' ((kindAt q').W K') ((kindAt q').H K') ⊆ rect (2 * x) (2 * y) (2 * (kindAt q).W K) (2 * (kindAt q).H K) ∧
      2 * (kindAt q).W K - 2 ≤ (kindAt q').W K' ∧ 2 * (kindAt q).H K - 2 ≤ (kindAt q').H K' ∧
      ((∃ c k, ((kindAt q).W K, (kindAt q).H K) = classSize c k ∧ ((kindAt q').W K', (kindAt q').H K') = classSize c (k + 1)) ∨
        ((kindAt q).W K = 3 ∧ (kindAt q).H K = 3 ∧ (kindAt q').W K' = 4 ∧ (kindAt q').H K' = 5)) := by
  obtain ⟨s1, s2⟩ := shape_ok g
  obtain ⟨o1, -, o3⟩ := rule_ok g
  obtain ⟨c1, c2, c3, c4⟩ := form o1
  have t := B.three
  have a1 : 3 ≤ (kindAt q).W 3 := (ge3 t).1 h1
  have a2 : 3 ≤ (kindAt q).H 3 := by
    have : 3 ≤ size (kindAt q).LH (kindAt q).cH 3 := (ge3 (by omega)).1 h2
    exact (ge3 (by omega)).2 this
  simp only [shapeOK] at s1
  rw [show (Nat.ble 3 ((kindAt q).W 3) && Nat.ble 3 ((kindAt q).H 3)) = true by rw [Bool.and_eq_true, Nat.ble_eq, Nat.ble_eq]; exact ⟨a1, a2⟩, cond_true] at s1
  obtain ⟨r, hr, s3⟩ := List.any_eq_true.1 s1
  simp only [nextOK, Bool.and_eq_true] at s3
  obtain ⟨b1, b2, s4⟩ := s3
  have big : ∀ {L L' : Bool} {c c' d W : ℕ} {s : Slab}, fits L c s L' c' d = true → bigS c s = true → (L = false → W = c) → 3 ≤ W →
      spot s W 0 = true ∧ start s W 0 + width s W ≤ 2 * W ∧ 2 * W - 2 ≤ width s W := by
    intro L L' c c' d W s f b hW hW3
    cases s with
    | fix l w =>
      cases L
      · simp only [fits, Bool.not_false, Bool.true_and, Bool.and_eq_true, Nat.ble_eq] at f
        simp only [bigS, Nat.ble_eq] at b
        have := hW rfl; subst this
        exact ⟨by simp [spot], by simp only [start, width]; omega, by simp only [width]; omega⟩
      · simp [fits] at f
    | cross a b =>
      simp only [fits, Bool.and_eq_true, Nat.ble_eq] at f
      obtain ⟨-, -, -, f1, f2, -⟩ := f
      refine ⟨by simp [spot], ?_, ?_⟩ <;> simp only [start, width] <;> omega
    | _ => simp [bigS] at b
  have ro := o3 r hr
  have ro' := ro
  simp only [ruleOK, Bool.and_eq_true] at ro'
  obtain ⟨⟨fw, fh, fe, -⟩, -⟩ := ro'
  obtain ⟨p1, p2, p3⟩ := big fw b1 (W := (kindAt q).W K) (fun h => by simp [Kind.W, size, h]) h1
  obtain ⟨p4, p5, p6⟩ := big fh b2 (W := (kindAt q).H K) (fun h => by simp [Kind.H, size, h]) h2
  obtain ⟨g', B', w1, w2⟩ := B.step g ro o1 p1 p4
  refine ⟨r.2.2, _, _, _, g', B', ?_, by rw [w1]; exact p3, by rw [w2]; exact p6, ?_⟩
  · rw [w1, w2]; intro c hc; simp only [rect, Set.mem_setOf_eq] at hc ⊢; omega
  · cases hL : (kindAt q).LW with
    | true =>
      rw [hL, cond_true] at s4
      simp only [Bool.and_eq_true, Nat.beq_eq] at s4
      obtain ⟨e1, e2, e3, e4, e5⟩ := s4
      have ed : (kindAt r.2.2).d = (kindAt q).d := by simpa [expOK, hL, e1, e2, e3] using fe
      have eK : expo (kindAt q) (kindAt r.2.2) K = K + 1 := by simp [expo, hL, e2]
      obtain ⟨c, k, h3, h4⟩ := class_long (K := K) (a := (kindAt q).cW) (b := (kindAt q).cH) (d := (kindAt q).d) (by have := c3 hL; omega) (by have := c4 e1; omega) g.d1 (by omega) (s2 hL e1)
      left
      refine ⟨c, k, ?_, ?_⟩
      · rw [← h3]; simp [Kind.W, Kind.H, size, hL, e1]
      · rw [eK, ← h4]; simp [Kind.W, Kind.H, size, e2, e3, e4, e5, ed]
    | false =>
      rw [hL, cond_false] at s4
      simp only [Bool.and_eq_true, Nat.beq_eq, Bool.or_eq_true, Bool.not_eq_true'] at s4
      obtain ⟨e1, e2⟩ := s4
      have eK : expo (kindAt q) (kindAt r.2.2) K = 3 := by simp [expo, hL, e1]
      have eW : (kindAt q).W K = (kindAt q).cW := by simp [Kind.W, size, hL]
      have eH : (kindAt q).H K = (kindAt q).cH := by simp [Kind.H, size, e1]
      rw [eK, eW, eH]
      rcases e2 with h | h
      · exact Or.inl (sameClass_eq h)
      · exact Or.inr h

/-- The shape of a box. -/
theorem Box.shape {n q K x y : ℕ} (g : Good q) (B : Box n (kindAt q) K x y) :
    (3 ≤ (kindAt q).W K ∧ 3 ≤ (kindAt q).H K ∧ ∃ c k, ((kindAt q).W K, (kindAt q).H K) = classSize c k) ∨
      (¬ (3 ≤ (kindAt q).W K ∧ 3 ≤ (kindAt q).H K) ∧ Thin ((kindAt q).W K) ((kindAt q).H K)) := by
  by_cases h : 3 ≤ (kindAt q).W K ∧ 3 ≤ (kindAt q).H K
  · left
    obtain ⟨_, _, _, _, -, -, -, -, -, h3⟩ := B.next g h.1 h.2
    refine ⟨h.1, h.2, ?_⟩
    rcases h3 with ⟨c, k, h3, -⟩ | ⟨h3, h4, -⟩
    · exact ⟨c, k, h3⟩
    · exact ⟨0, 2, by rw [h3, h4]; rfl⟩
  · right; refine ⟨h, ?_⟩
    obtain ⟨s1, -⟩ := shape_ok g
    have t := B.three
    have h' : ¬ (3 ≤ (kindAt q).W 3 ∧ 3 ≤ (kindAt q).H 3) := by
      rintro ⟨a, b⟩
      have b' : 3 ≤ size (kindAt q).LH (kindAt q).cH 3 := (ge3 (by omega)).1 b
      exact h ⟨(ge3 t).2 a, (ge3 (by omega)).2 b'⟩
    simp only [shapeOK] at s1
    rw [show (Nat.ble 3 ((kindAt q).W 3) && Nat.ble 3 ((kindAt q).H 3)) = false by rw [Bool.eq_false_iff, Ne, Bool.and_eq_true, Nat.ble_eq, Nat.ble_eq]; exact h', cond_false] at s1
    obtain ⟨m, rfl⟩ : ∃ m, K = m + 1 := ⟨K - 1, by omega⟩
    have p2 : 2 ^ (m + 1) = 2 * 2 ^ m := pow_succ' 2 m
    obtain ⟨o1, -, -⟩ := rule_ok g
    obtain ⟨c1, c2, c3, c4⟩ := form o1
    have d0 := g.d0
    have two : ∀ c, 1 ≤ c → c ≤ 2 → 2 ^ (m + 1) + c = R (m + 1 + 1) ∨ 2 ^ (m + 1) + c = 2 * R (m + 1) := fun c h1 h2 => by
      simp only [R_succ]; omega
    cases hW : (kindAt q).LW <;> cases hH : (kindAt q).LH <;>
      simp only [hW, hH, Bool.or_true, Bool.or_false, Bool.true_or, Bool.false_or, cond_true, cond_false, Bool.not_true, Bool.not_false, Bool.true_and, Bool.false_and, Bool.or_eq_true, Bool.and_eq_true, Nat.beq_eq, Bool.false_eq_true] at s1 d0 c3 c4
    · have := thinB_eq s1
      simpa [Kind.W, Kind.H, size, hW, hH] using this
    · have d := d0 (by simp)
      simp only [Kind.W, Kind.H, size, hW, hH, cond_true, cond_false, d, add_zero]
      rcases s1 with e | ⟨e, e'⟩
      · rw [e]; rcases two _ c2 (c4 trivial) with h | h
        · exact ⟨m + 1 + 1, Or.inl (by rw [h])⟩
        · exact ⟨m + 1, Or.inr (Or.inl (by rw [h]))⟩
      · rw [e, e']; exact ⟨m + 1 + 1, Or.inr (Or.inr (Or.inl rfl))⟩
    · have d := d0 (by simp)
      simp only [Kind.W, Kind.H, size, hW, hH, cond_true, cond_false]
      rcases s1 with e | ⟨e, e'⟩
      · rw [e]; rcases two _ c1 (c3 trivial) with h | h
        · exact ⟨m + 1 + 1, Or.inr (Or.inr (Or.inr (Or.inl (by rw [h]))))⟩
        · exact ⟨m + 1, Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by rw [h])))))⟩
      · rw [e, e']; exact ⟨m + 1 + 1, Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))⟩

/-! ### The theorems -/

/-- A facet is one of the boxes. -/
theorem Facet.box {n x y w h : ℕ} (F : Facet n x y w h) : ∃ q K, Good q ∧ Box n (kindAt q) K x y ∧ w = (kindAt q).W K ∧ h = (kindAt q).H K := by
  obtain ⟨w0, h0, r, l, -⟩ := id F
  obtain ⟨q, K, x', y', g, B, hx, hy⟩ := boxes n x y (by omega) (by omega)
  obtain ⟨rfl, rfl, e3, e4⟩ := F.unique (B.walled g).facet (c := (x, y)) ⟨⟨le_rfl, by show x < _; omega⟩, le_rfl, by show y < _; omega⟩ ⟨hx, hy⟩
  exact ⟨q, K, g, B, e3, e4⟩

/-- **The regions are rectangles.**  Every cell of the page lies in a facet. -/
theorem regions_are_facets {n X Y : ℕ} (hX : X < 2 ^ n) (hY : Y < 2 ^ n) :
    ∃ x y w h, Facet n x y w h ∧ region n (X, Y) = rect x y w h ∧ (X, Y) ∈ rect x y w h := by
  obtain ⟨q, K, x, y, g, B, hx, hy⟩ := boxes n X Y hX hY
  have F := (B.walled g).facet
  exact ⟨_, _, _, _, F, F.2.2.2.2 _ ⟨hx, hy⟩, hx, hy⟩

/-- **Theorem 5.2.**  A facet with both sides at least `3` has one of the six shapes, and every other facet has one of the thin shapes. -/
theorem shapes {n x y w h : ℕ} (F : Facet n x y w h) :
    (3 ≤ w ∧ 3 ≤ h ∧ ∃ c k, (w, h) = classSize c k) ∨ (¬ (3 ≤ w ∧ 3 ≤ h) ∧ Thin w h) := by
  obtain ⟨q, K, g, B, rfl, rfl⟩ := F.box; exact B.shape g

/-- `G` is the large facet that follows `F` one level later. -/
def Follows (x y w h x' y' w' h' : ℕ) : Prop := rect x' y' w' h' ⊆ rect (2 * x) (2 * y) (2 * w) (2 * h) ∧ 2 * w - 2 ≤ w' ∧ 2 * h - 2 ≤ h'

/-- **Theorem 5.3.**  After a facet with both sides at least `3` exactly one facet of the next level inside its double has size at least
`(2w-2) × (2h-2)`.  It is in the same class with `k + 1` for `k`, except that it may be `4 × 5` after `3 × 3`. -/
theorem families {n x y w h : ℕ} (F : Facet n x y w h) (hw : 3 ≤ w) (hh : 3 ≤ h) :
    ∃ x' y' w' h', (Facet (n + 1) x' y' w' h' ∧ Follows x y w h x' y' w' h') ∧
      (∀ a b u v, Facet (n + 1) a b u v → Follows x y w h a b u v → a = x' ∧ b = y' ∧ u = w' ∧ v = h') ∧
      ((∃ c k, (w, h) = classSize c k ∧ (w', h') = classSize c (k + 1)) ∨ (w = 3 ∧ h = 3 ∧ w' = 4 ∧ h' = 5)) := by
  obtain ⟨q, K, g, B, rfl, rfl⟩ := F.box
  obtain ⟨q', K', x', y', g', B', h1, h2, h3, h4⟩ := B.next g hw hh
  have mid : ∀ {a b u v}, 0 < u → 0 < v → Follows x y ((kindAt q).W K) ((kindAt q).H K) a b u v →
      (2 * x + (kindAt q).W K, 2 * y + (kindAt q).H K) ∈ rect a b u v := by
    rintro a b u v hu hv ⟨s, s1, s2⟩
    have a1 := s (show (a, b) ∈ rect a b u v from ⟨⟨le_rfl, by show a < _; omega⟩, le_rfl, by show b < _; omega⟩)
    have a2 := s (show (a + u - 1, b + v - 1) ∈ rect a b u v from ⟨⟨by show a ≤ a + u - 1; omega, by show a + u - 1 < _; omega⟩, by show b ≤ b + v - 1; omega, by show b + v - 1 < _; omega⟩)
    simp only [rect, Set.mem_setOf_eq] at a1 a2 ⊢; omega
  have F' := (B'.walled g').facet
  exact ⟨x', y', _, _, ⟨F', h1, h2, h3⟩, fun a b u v G s => G.unique F' (mid G.1 G.2.1 s) (mid F'.1 F'.2.1 ⟨h1, h2, h3⟩), h4⟩

/-- **So every such facet starts an infinite family**: a sequence with one facet on every later level, each following the one before. -/
theorem endless {n x y w h : ℕ} (F : Facet n x y w h) (hw : 3 ≤ w) (hh : 3 ≤ h) :
    ∃ f : ℕ → ℕ × ℕ × ℕ × ℕ, f 0 = (x, y, w, h) ∧ ∀ j, Facet (n + j) (f j).1 (f j).2.1 (f j).2.2.1 (f j).2.2.2 ∧
      Follows (f j).1 (f j).2.1 (f j).2.2.1 (f j).2.2.2 (f (j + 1)).1 (f (j + 1)).2.1 (f (j + 1)).2.2.1 (f (j + 1)).2.2.2 ∧
      (f j).2.2.1 < (f (j + 1)).2.2.1 ∧ (f j).2.2.2 < (f (j + 1)).2.2.2 := by
  classical
  have S : ∀ (j : ℕ) (a : ℕ × ℕ × ℕ × ℕ), ∃ b : ℕ × ℕ × ℕ × ℕ, Facet (n + j) a.1 a.2.1 a.2.2.1 a.2.2.2 → 3 ≤ a.2.2.1 → 3 ≤ a.2.2.2 →
      Facet (n + (j + 1)) b.1 b.2.1 b.2.2.1 b.2.2.2 ∧ Follows a.1 a.2.1 a.2.2.1 a.2.2.2 b.1 b.2.1 b.2.2.1 b.2.2.2 := by
    intro j a
    by_cases c : Facet (n + j) a.1 a.2.1 a.2.2.1 a.2.2.2 ∧ 3 ≤ a.2.2.1 ∧ 3 ≤ a.2.2.2
    · obtain ⟨x', y', w', h', e, -⟩ := families c.1 c.2.1 c.2.2
      exact ⟨(x', y', w', h'), fun _ _ _ => e⟩
    · exact ⟨a, fun h1 h2 h3 => absurd ⟨h1, h2, h3⟩ c⟩
  choose s hs using S
  let f : ℕ → ℕ × ℕ × ℕ × ℕ := fun j => Nat.rec (x, y, w, h) s j
  have I : ∀ j, Facet (n + j) (f j).1 (f j).2.1 (f j).2.2.1 (f j).2.2.2 ∧ 3 ≤ (f j).2.2.1 ∧ 3 ≤ (f j).2.2.2 := by
    intro j
    induction j with
    | zero => exact ⟨F, hw, hh⟩
    | succ j ih =>
      obtain ⟨a, b, c, d⟩ := hs j (f j) ih.1 ih.2.1 ih.2.2
      have := ih.2
      refine ⟨a, ?_, ?_⟩
      · change 3 ≤ (s j (f j)).2.2.1; omega
      · change 3 ≤ (s j (f j)).2.2.2; omega
  refine ⟨f, rfl, fun j => ⟨(I j).1, ?_⟩⟩
  obtain ⟨a, b, c, d⟩ := hs j (f j) (I j).1 (I j).2.1 (I j).2.2
  have := (I j).2
  refine ⟨⟨b, c, d⟩, ?_, ?_⟩
  · change _ < (s j (f j)).2.2.1; omega
  · change _ < (s j (f j)).2.2.2; omega
/-- The sides of a rectangle, read off the states. -/
def walledB (n x y w h : ℕ) : Bool := Nat.blt 0 w && (Nat.blt 0 h && (Nat.blt (x + w) (2 ^ n) && (Nat.blt (y + h) (2 ^ n) &&
  ((List.range w).all (fun i => (List.range h).all fun j => Nat.beq (state n (x + i) (y + j) % 2) (bif Nat.beq i 0 then 1 else 0) &&
      Nat.beq (state n (x + i) (y + j) / 2 % 2) (bif Nat.beq j 0 then 1 else 0)) &&
   ((List.range h).all (fun j => Nat.beq (state n (x + w) (y + j) % 2) 1) && (List.range w).all fun i => Nat.beq (state n (x + i) (y + h) / 2 % 2) 1)))))
theorem facet_of {n x y w h : ℕ} (e : walledB n x y w h = true) : Facet n x y w h := by
  simp only [walledB, Bool.and_eq_true, Nat.blt_eq, List.all_eq_true, List.mem_range, Nat.beq_eq] at e
  obtain ⟨e1, e2, e3, e4, e5, e6, e7⟩ := e
  have ins : ∀ {X Y}, X < 2 ^ n → Y < 2 ^ n → Inside 2 n 0 0 X Y := fun h1 h2 => inside_iff.2 ⟨h1, h2⟩
  have f : ∀ m : ℕ, (bif Nat.beq m 0 then 1 else 0 : ℕ) = if m = 0 then 1 else 0 := fun m => by cases m <;> rfl
  simp only [f] at e5
  refine Walled.facet ⟨e1, e2, e3.le, e4.le, ?_, ?_, ?_, ?_, Or.inr ?_, Or.inr ?_⟩
  · intro i hi j hj h; rw [v_iff (ins (by omega) (by omega)), (e5 i hi j hj).1, if_neg (by omega)]
  · intro i hi j hj h; rw [h_iff (ins (by omega) (by omega)), (e5 i hi j hj).2, if_neg (by omega)]
  · intro j hj; rw [Ne, v_iff (ins (by omega) (by omega))]; have := (e5 0 e1 j hj).1; rw [if_pos rfl, add_zero] at this; omega
  · intro i hi; rw [Ne, h_iff (ins (by omega) (by omega))]; have := (e5 i hi 0 e2).2; rw [if_pos rfl, add_zero] at this; omega
  · intro j hj; rw [Ne, v_iff (ins (by omega) (by omega)), e6 j hj]; omega
  · intro i hi; rw [Ne, h_iff (ins (by omega) (by omega)), e7 i hi]; omega
/-- **The class missing from McIlroy's list occurs**: a `4 × 3` facet after five levels and a `6 × 5` facet after six.  The places are those in his
own coordinates, which count from the corner where the rays start, as ours do. -/
theorem sixth_class : Facet 5 2 25 4 3 ∧ Facet 6 5 51 6 5 := ⟨facet_of (by decide +kernel), facet_of (by decide +kernel)⟩
end Facets
