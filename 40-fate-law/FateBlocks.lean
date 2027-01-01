import FatePage
/-! # Corollary 9.2: the two kinds of white blocks of Conant's gasket -/
set_option linter.all false
set_option linter.deprecated false
set_option maxRecDepth 100000
namespace Fate
open Conant Finset Exact

/-- The blank page after `n` levels, with two and with eight colours. -/
def page2 (n : ℕ) : Pic (ZMod 2) := levels 2 (blank (ZMod 2)) n
def page8 (n : ℕ) : Pic (ZMod 8) := levels 2 (blank (ZMod 8)) n

/-- A white cell of Conant's gasket: never entered with two colours. -/
def White (n x y : ℕ) : Prop := Inside 2 n 0 0 x y ∧ Bubble 2 (page2 n) x y

/-- The deciding number `X²Y²P + XY²P + X²YP`. -/
def key (n x y : ℕ) : ℤ := (st (page n) x y).p 2 2 + (st (page n) x y).p 1 2 + (st (page n) x y).p 2 1

theorem st2 (n x y : ℕ) : st (page2 n) x y = (st (page n) x y).map (Int.castRingHom (ZMod 2)) := by
  rw [← st_map]; congr 1; rw [page, ← levels_map, blank_map]; rfl

theorem bubble_col (n x y : ℕ) : Bubble 2 (col 1 (page n)) x y ↔ Bubble 2 (page2 n) x y := by
  rw [col_page]
  have : ∀ m, m = 2 → (Bubble 2 (levels 2 (blank (ZMod m)) n) x y ↔ Bubble 2 (page2 n) x y) := by rintro _ rfl; rfl
  exact this _ (by norm_num)

theorem White.zero {n x y : ℕ} (h : White n x y) : g2 (st (page2 n) x y) = [0,0,0,0,0,0,0,0] :=
  g2_zero (has2 n x y h.1) (at_k0 h.2 0 le_rfl x y (inside_zero 2 x y))

theorem White.law {n x y : ℕ} (h : White n x y) : LawIn 1 (page n) x y := law_page (Or.inl rfl) h.1 ((bubble_col n x y).2 h.2)

theorem White.key_iff {n x y : ℕ} (h : White n x y) : (2 : ℤ) ∣ cz (page n) x y ↔ Even (key n x y) := by
  have z := h.zero
  rw [st2] at z
  simp only [g2, St.map, List.cons.injEq] at z
  obtain ⟨-, -, -, -, -, -, -, r1, -⟩ := z
  have r : ((((st (page n) x y).r 1 1 + (st (page n) x y).r 1 2 : ℤ)) : ZMod 2) = 0 := by push_cast; exact r1
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at r
  rw [even_iff_two_dvd, cz, c, key]
  push_cast at r; omega

/-! ### The kind of a white cell -/

theorem all_eight {n x y : ℕ} (h : AllWhite 3 (page n) x y) : Filter.Tendsto (whiteShare 2 (page8 n) x y) Filter.atTop (nhds 1) := by
  rw [AllWhite, col_page] at h
  have : ∀ m, m = 8 → Filter.Tendsto (whiteShare 2 (levels 2 (blank (ZMod m)) n) x y) Filter.atTop (nhds 1) →
      Filter.Tendsto (whiteShare 2 (page8 n) x y) Filter.atTop (nhds 1) := by rintro _ rfl h; exact h
  exact this _ (by norm_num) h
theorem no_eight {n x y : ℕ} (h : NoWhite 3 (page n) x y) : NoBubbleInside 2 (page8 n) x y := by
  rw [NoWhite, col_page] at h
  have : ∀ m, m = 8 → NoBubbleInside 2 (levels 2 (blank (ZMod m)) n) x y → NoBubbleInside 2 (page8 n) x y := by rintro _ rfl h; exact h
  exact this _ (by norm_num) h

/-- **Corollary 9.2, even**: with eight colours almost every point of the cell is in a bubble. -/
theorem even_kind {n x y : ℕ} (h : White n x y) (he : Even (key n x y)) : Filter.Tendsto (whiteShare 2 (page8 n) x y) Filter.atTop (nhds 1) :=
  all_eight (h.law.allWhite (k := 3) le_rfl le_rfl (by simpa using h.key_iff.2 he))
/-- **Corollary 9.2, odd**: with eight colours the cell contains no bubble. -/
theorem odd_kind {n x y : ℕ} (h : White n x y) (ho : ¬ Even (key n x y)) : NoBubbleInside 2 (page8 n) x y :=
  no_eight (h.law.noWhite (k := 3) (by norm_num) le_rfl (by simpa using fun h' => ho (h.key_iff.1 h')))

/-! ### Neighbours -/
section neighbours

def hIn {R : Type} [CommSemiring R] (o : ℕ) (l : List R) : List R := sL 0 o l ++ sT 1 o (l.take 6)
def hX {R : Type} [CommSemiring R] (o : ℕ) (l : List R) : List R := sL 1 o (l.take 9) ++ sT 0 o (l.drop 9)
def vIn {R : Type} [CommSemiring R] (o : ℕ) (l : List R) : List R := sU o 0 l ++ sT o 1 (l.take 6)
def vX {R : Type} [CommSemiring R] (o : ℕ) (l : List R) : List R := sU o 1 (l.take 10) ++ sT o 0 (l.drop 10)

theorem hIn_cast (o : ℕ) (ho : o < 2) (n : ℕ) : hIn o ((dec 2 9 n).map (Nat.cast : ℕ → ZMod 2)) = (hIn o (dec 2 9 n)).map Nat.cast := by
  rw [hIn, hIn, List.map_append, ← List.map_take, sL_cast n 0 (by norm_num) o ho, show (dec 2 9 n).take 6 = dec 2 6 n from rfl, sT_cast _ 1 (by norm_num) o ho]
theorem hX_cast (o : ℕ) (ho : o < 2) (n : ℕ) : hX o ((dec 2 15 n).map (Nat.cast : ℕ → ZMod 2)) = (hX o (dec 2 15 n)).map Nat.cast := by
  rw [hX, hX, List.map_append, ← List.map_take, ← List.map_drop, show (dec 2 15 n).take 9 = dec 2 9 n from rfl,
    show (dec 2 15 n).drop 9 = dec 2 6 (n / 2 / 2 / 2 / 2 / 2 / 2 / 2 / 2 / 2) from rfl, sL_cast n 1 (by norm_num) o ho, sT_cast _ 0 (by norm_num) o ho]
theorem vIn_cast (o : ℕ) (ho : o < 2) (n : ℕ) : vIn o ((dec 2 10 n).map (Nat.cast : ℕ → ZMod 2)) = (vIn o (dec 2 10 n)).map Nat.cast := by
  rw [vIn, vIn, List.map_append, ← List.map_take, sU_cast n o ho 0 (by norm_num), show (dec 2 10 n).take 6 = dec 2 6 n from rfl, sT_cast _ o ho 1 (by norm_num)]
theorem vX_cast (o : ℕ) (ho : o < 2) (n : ℕ) : vX o ((dec 2 16 n).map (Nat.cast : ℕ → ZMod 2)) = (vX o (dec 2 16 n)).map Nat.cast := by
  rw [vX, vX, List.map_append, ← List.map_take, ← List.map_drop, show (dec 2 16 n).take 10 = dec 2 10 n from rfl,
    show (dec 2 16 n).drop 10 = dec 2 6 (n / 2 / 2 / 2 / 2 / 2 / 2 / 2 / 2 / 2 / 2) from rfl, sU_cast n o ho 1 (by norm_num), sT_cast _ o ho 0 (by norm_num)]

theorem closedL : (TL.all fun n => TL.mem (enc 2 (sL 0 0 (dec 2 9 n))) && (TL.mem (enc 2 (sL 0 1 (dec 2 9 n)))
    && (TL.mem (enc 2 (sL 1 0 (dec 2 9 n))) && TL.mem (enc 2 (sL 1 1 (dec 2 9 n)))))) = true := by decide +kernel
theorem closedU : (TU.all fun n => TU.mem (enc 2 (sU 0 0 (dec 2 10 n))) && (TU.mem (enc 2 (sU 0 1 (dec 2 10 n)))
    && (TU.mem (enc 2 (sU 1 0 (dec 2 10 n))) && TU.mem (enc 2 (sU 1 1 (dec 2 10 n)))))) = true := by decide +kernel
theorem rootL : TL.mem 17 = true := by decide +kernel
theorem rootU : TU.mem 17 = true := by decide +kernel
theorem hIn_ok (o : ℕ) (ho : o < 2) : (TL.all fun n => TH.mem (enc 2 (hIn o (dec 2 9 n)))) = true := by interval_cases o <;> decide +kernel
theorem hX_ok (o : ℕ) (ho : o < 2) : (TH.all fun n => TH.mem (enc 2 (hX o (dec 2 15 n)))) = true := by interval_cases o <;> decide +kernel
theorem vIn_ok (o : ℕ) (ho : o < 2) : (TU.all fun n => TV.mem (enc 2 (vIn o (dec 2 10 n)))) = true := by interval_cases o <;> decide +kernel
theorem vX_ok (o : ℕ) (ho : o < 2) : (TV.all fun n => TV.mem (enc 2 (vX o (dec 2 16 n)))) = true := by interval_cases o <;> decide +kernel

theorem hasL : ∀ n x y, Inside 2 n 0 0 x y → Has TL 2 9 (gL (st (page2 n) x y)) := by
  refine page_has ⟨17, rootL, ?_⟩ fun v h e he f hf => by
    rw [gL_child v e he f hf]
    exact Has.steps (by norm_num) (fun n e he f hf => sL_cast n e he f hf) (fun n e he f hf => by interval_cases e <;> interval_cases f <;> rfl) closedL h e he f hf
  have h := L.mk.inj (root (ZMod 2)); simp only [gL, h]; decide
theorem hasU : ∀ n x y, Inside 2 n 0 0 x y → Has TU 2 10 (gU (st (page2 n) x y)) := by
  refine page_has ⟨17, rootU, ?_⟩ fun v h e he f hf => by
    rw [gU_child v e he f hf]
    exact Has.steps (by norm_num) (fun n e he f hf => sU_cast n e he f hf) (fun n e he f hf => by interval_cases e <;> interval_cases f <;> rfl) closedU h e he f hf
  have h := L.mk.inj (root (ZMod 2)); simp only [gU, h]; decide

theorem part (n p q : ℕ) {e f : ℕ} (he : e < 2) (hf : f < 2) : st (page2 (n + 1)) (2 * p + e) (2 * q + f) = (st (page2 n) p q).child 2 e f := by
  rw [page2, levels_succ, st_step he hf]; rfl

/-- **The list of neighbours side by side is closed.** -/
theorem hasH : ∀ n x y, Inside 2 n 0 0 x y → Inside 2 n 0 0 (x + 1) y → Has TH 2 15 (gL (st (page2 n) x y) ++ gT (st (page2 n) (x + 1) y)) := by
  intro n
  induction n with
  | zero => intro x y h1 h2; simp [Inside] at h1 h2
  | succ n ih =>
    intro x y h1 h2
    have hf : y % 2 < 2 := Nat.mod_lt y (by norm_num)
    obtain ⟨p, rfl | rfl⟩ : ∃ p, x = 2 * p + 0 ∨ x = 2 * p + 1 := ⟨x / 2, by omega⟩
    · have hp := h1.parent
      rw [show (2 * p + 0) / 2 = p by omega] at hp
      have := (hasL n p (y / 2) hp).step (F := hIn (y % 2)) (t' := TH) (k' := 15) (by norm_num) (hIn_cast _ hf)
        (fun n => by interval_cases y % 2 <;> rfl) (hIn_ok _ hf)
      rw [hIn, show (gL (st (page2 n) p (y / 2))).take 6 = gT (st (page2 n) p (y / 2)) from rfl, ← gL_child _ 0 (by norm_num) _ hf,
        ← gT_child _ 1 (by norm_num) _ hf, ← part n p (y / 2) (by norm_num) hf, ← part n p (y / 2) (by norm_num) hf, digits_eq] at this
      exact this
    · have hp := h1.parent
      have hp' := h2.parent
      rw [show (2 * p + 1) / 2 = p by omega] at hp
      rw [show (2 * p + 1 + 1) / 2 = p + 1 by omega] at hp'
      have := (ih p (y / 2) hp hp').step (F := hX (y % 2)) (t' := TH) (k' := 15) (by norm_num) (hX_cast _ hf)
        (fun n => by interval_cases y % 2 <;> rfl) (hX_ok _ hf)
      rw [hX, show (gL (st (page2 n) p (y / 2)) ++ gT (st (page2 n) (p + 1) (y / 2))).take 9 = gL (st (page2 n) p (y / 2)) from rfl,
        show (gL (st (page2 n) p (y / 2)) ++ gT (st (page2 n) (p + 1) (y / 2))).drop 9 = gT (st (page2 n) (p + 1) (y / 2)) from rfl,
        ← gL_child _ 1 (by norm_num) _ hf, ← gT_child _ 0 (by norm_num) _ hf, ← part n p (y / 2) (by norm_num) hf,
        ← part n (p + 1) (y / 2) (by norm_num) hf, digits_eq] at this
      exact this

/-- **The list of neighbours one above the other is closed.** -/
theorem hasV : ∀ n x y, Inside 2 n 0 0 x y → Inside 2 n 0 0 x (y + 1) → Has TV 2 16 (gU (st (page2 n) x y) ++ gT (st (page2 n) x (y + 1))) := by
  intro n
  induction n with
  | zero => intro x y h1 h2; simp [Inside] at h1 h2
  | succ n ih =>
    intro x y h1 h2
    have he : x % 2 < 2 := Nat.mod_lt x (by norm_num)
    obtain ⟨q, rfl | rfl⟩ : ∃ q, y = 2 * q + 0 ∨ y = 2 * q + 1 := ⟨y / 2, by omega⟩
    · have hp := h1.parent
      rw [show (2 * q + 0) / 2 = q by omega] at hp
      have := (hasU n (x / 2) q hp).step (F := vIn (x % 2)) (t' := TV) (k' := 16) (by norm_num) (vIn_cast _ he)
        (fun n => by interval_cases x % 2 <;> rfl) (vIn_ok _ he)
      rw [vIn, show (gU (st (page2 n) (x / 2) q)).take 6 = gT (st (page2 n) (x / 2) q) from rfl, ← gU_child _ _ he 0 (by norm_num),
        ← gT_child _ _ he 1 (by norm_num), ← part n (x / 2) q he (by norm_num), ← part n (x / 2) q he (by norm_num), digits_eq] at this
      exact this
    · have hp := h1.parent
      have hp' := h2.parent
      rw [show (2 * q + 1) / 2 = q by omega] at hp
      rw [show (2 * q + 1 + 1) / 2 = q + 1 by omega] at hp'
      have := (ih (x / 2) q hp hp').step (F := vX (x % 2)) (t' := TV) (k' := 16) (by norm_num) (vX_cast _ he)
        (fun n => by interval_cases x % 2 <;> rfl) (vX_ok _ he)
      rw [vX, show (gU (st (page2 n) (x / 2) q) ++ gT (st (page2 n) (x / 2) (q + 1))).take 10 = gU (st (page2 n) (x / 2) q) from rfl,
        show (gU (st (page2 n) (x / 2) q) ++ gT (st (page2 n) (x / 2) (q + 1))).drop 10 = gT (st (page2 n) (x / 2) (q + 1)) from rfl,
        ← gU_child _ _ he 1 (by norm_num), ← gT_child _ _ he 0 (by norm_num), ← part n (x / 2) q he (by norm_num),
        ← part n (x / 2) (q + 1) he (by norm_num), digits_eq] at this
      exact this

theorem okH : (TH.all fun n => match dec 2 15 n with
    | [a0, a1, a2, a3, a4, a5, p02, p12, _, b0, b1, b2, b3, b4, b5] => bif Nat.beq (a0 + a1 + a2 + a3 + a4 + a5 + b0 + b1 + b2 + b3 + b4 + b5) 0
        then Nat.beq ((p02 + p12) % 2) 0 else true
    | _ => false) = true := by decide +kernel
theorem okV : (TV.all fun n => match dec 2 16 n with
    | [a0, a1, a2, a3, a4, a5, p20, p21, _, _, b0, b1, b2, b3, b4, b5] => bif Nat.beq (a0 + a1 + a2 + a3 + a4 + a5 + b0 + b1 + b2 + b3 + b4 + b5) 0
        then Nat.beq ((p20 + p21) % 2) 0 else true
    | _ => false) = true := by decide +kernel

theorem dig {a : ℕ} (h : (0 : ZMod 2) = ((a % 2 : ℕ) : ZMod 2)) : a % 2 = 0 := by
  rw [ZMod.natCast_mod] at h
  exact Nat.mod_eq_zero_of_dvd ((ZMod.natCast_eq_zero_iff _ _).1 h.symm)

theorem White.p02 {n x y : ℕ} (h : White n x y) (h' : White n (x + 1) y) : (st (page2 n) x y).p 0 2 + (st (page2 n) x y).p 1 2 = 0 := by
  obtain ⟨m, hm, e⟩ := hasH n x y h.1 h'.1
  have z := h.zero; have z' := h'.zero
  have t := T.of_all okH hm
  simp only [g2, gL, gT, dec, List.map_cons, List.cons_append, List.nil_append, List.cons.injEq] at z z' e t
  obtain ⟨a0, a1, a2, a3, a4, a5, -⟩ := z
  obtain ⟨b0, b1, b2, b3, b4, b5, -⟩ := z'
  obtain ⟨e0, e1, e2, e3, e4, e5, e6, e7, e8, e9, e10, e11, e12, e13, e14, -⟩ := e
  rw [a0] at e0; rw [a1] at e1; rw [a2] at e2; rw [a3] at e3; rw [a4] at e4; rw [a5] at e5
  rw [b0] at e9; rw [b1] at e10; rw [b2] at e11; rw [b3] at e12; rw [b4] at e13; rw [b5] at e14
  rw [dig e0, dig e1, dig e2, dig e3, dig e4, dig e5, dig e9, dig e10, dig e11, dig e12, dig e13, dig e14] at t
  have t' := Nat.eq_of_beq_eq_true (show Nat.beq _ 0 = true from t)
  rw [e6, e7, ← Nat.cast_add, ZMod.natCast_eq_zero_iff]
  exact Nat.dvd_of_mod_eq_zero t'

theorem White.p20 {n x y : ℕ} (h : White n x y) (h' : White n x (y + 1)) : (st (page2 n) x y).p 2 0 + (st (page2 n) x y).p 2 1 = 0 := by
  obtain ⟨m, hm, e⟩ := hasV n x y h.1 h'.1
  have z := h.zero; have z' := h'.zero
  have t := T.of_all okV hm
  simp only [g2, gU, gT, dec, List.map_cons, List.cons_append, List.nil_append, List.cons.injEq] at z z' e t
  obtain ⟨a0, a1, a2, a3, a4, a5, -⟩ := z
  obtain ⟨b0, b1, b2, b3, b4, b5, -⟩ := z'
  obtain ⟨e0, e1, e2, e3, e4, e5, e6, e7, e8, e8', e9, e10, e11, e12, e13, e14, -⟩ := e
  rw [a0] at e0; rw [a1] at e1; rw [a2] at e2; rw [a3] at e3; rw [a4] at e4; rw [a5] at e5
  rw [b0] at e9; rw [b1] at e10; rw [b2] at e11; rw [b3] at e12; rw [b4] at e13; rw [b5] at e14
  rw [dig e0, dig e1, dig e2, dig e3, dig e4, dig e5, dig e9, dig e10, dig e11, dig e12, dig e13, dig e14] at t
  have t' := Nat.eq_of_beq_eq_true (show Nat.beq _ 0 = true from t)
  rw [e6, e7, ← Nat.cast_add, ZMod.natCast_eq_zero_iff]
  exact Nat.dvd_of_mod_eq_zero t'

/-- Two cells of one level with a common side. -/
def Touch (x y x' y' : ℕ) : Prop := (x' = x + 1 ∧ y' = y) ∨ (x' = x ∧ y' = y + 1)

theorem S_next {A : Type*} [CommRing A] (F : ℕ → A) (a p : ℕ) : S^[a + 1] F (p + 1) = S^[a + 1] F p + S^[a] F p := by
  rw [Function.iterate_succ_apply', S, S, Finset.sum_range_succ]

theorem right (s : Pic ℤ) (x y a i : ℕ) : (st s (x + 1) y).p (a + 1) i = (st s x y).p (a + 1) i + (st s x y).p a i := S_next _ _ _
theorem below (s : Pic ℤ) (x y a i : ℕ) : (st s x (y + 1)).p a (i + 1) = (st s x y).p a (i + 1) + (st s x y).p a i := by
  change S^[a] (fun l => S^[i + 1] (s.P l) (y + 1)) x = S^[a] (fun l => S^[i + 1] (s.P l) y) x + S^[a] (fun l => S^[i] (s.P l) y) x
  rw [← S_iter_add']
  exact congrArg (fun F => S^[a] F x) (funext fun l => S_next _ _ _)

/-- **Neighbouring white cells have the same parity**, hence the same kind. -/
theorem touch_same {n x y x' y' : ℕ} (h : White n x y) (h' : White n x' y') (ht : Touch x y x' y') : Even (key n x y) ↔ Even (key n x' y') := by
  have z := h.zero
  rw [st2] at z
  simp only [g2, St.map, List.cons.injEq] at z
  obtain ⟨-, -, -, p11, -⟩ := z
  have q11 : (2 : ℤ) ∣ (st (page n) x y).p 1 1 := by rw [← Nat.cast_ofNat, ← ZMod.intCast_zmod_eq_zero_iff_dvd]; exact p11
  rcases ht with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · have w := h.p02 h'
    rw [st2] at w
    have w' : (2 : ℤ) ∣ (st (page n) x y').p 0 2 + (st (page n) x y').p 1 2 := by
      rw [← Nat.cast_ofNat, ← ZMod.intCast_zmod_eq_zero_iff_dvd]; push_cast; exact w
    obtain ⟨a, ha⟩ := q11; obtain ⟨b, hb⟩ := w'
    have e : key n (x + 1) y' = key n x y' + 2 * (a + b) := by
      simp only [key, right]; linear_combination ha + hb
    rw [e, Int.even_add]; simp
  · have w := h.p20 h'
    rw [st2] at w
    have w' : (2 : ℤ) ∣ (st (page n) x' y).p 2 0 + (st (page n) x' y).p 2 1 := by
      rw [← Nat.cast_ofNat, ← ZMod.intCast_zmod_eq_zero_iff_dvd]; push_cast; exact w
    obtain ⟨a, ha⟩ := q11; obtain ⟨b, hb⟩ := w'
    have e : key n x' (y + 1) = key n x' y + 2 * (a + b) := by
      simp only [key, below]; linear_combination ha + hb
    rw [e, Int.even_add]; simp

/-- The common side of two neighbouring white cells has no colour: they belong to one white block. -/
theorem side_white {n x y : ℕ} (h : White n x y) : (White n (x + 1) y → (page2 n).v (x + 1) y = 0) ∧ (White n x (y + 1) → (page2 n).h x (y + 1) = 0) := by
  have z := h.zero
  simp only [g2, List.cons.injEq] at z
  obtain ⟨p00, -, -, -, r00, -⟩ := z
  constructor <;> intro h' <;> have z' := h'.zero <;> simp only [g2, List.cons.injEq] at z'
  · have a : (page2 n).R (x + 1) y = (page2 n).R x y + (page2 n).v (x + 1) y := by simp only [Pic.R]; rw [Finset.sum_range_succ]
    have b : (page2 n).R x y = 0 := r00
    have c : (page2 n).R (x + 1) y = 0 := z'.2.2.2.2.1
    rw [b, c, zero_add] at a; exact a.symm
  · have a : (page2 n).P x (y + 1) = (page2 n).P x y + (page2 n).h x (y + 1) := by simp only [Pic.P]; rw [Finset.sum_range_succ]
    have b : (page2 n).P x y = 0 := p00
    have c : (page2 n).P x (y + 1) = 0 := z'.1
    rw [b, c, zero_add] at a; exact a.symm

/-- White cells of level `n` that a chain of neighbouring white cells connects: cells of one white block. -/
def SameBlock (n : ℕ) : ℕ × ℕ → ℕ × ℕ → Prop :=
  Relation.EqvGen fun u w => White n u.1 u.2 ∧ White n w.1 w.2 ∧ Touch u.1 u.2 w.1 w.2

/-- **Corollary 9.2**: all cells of a white block have the same parity. -/
theorem block_same {n : ℕ} {u w : ℕ × ℕ} (h : SameBlock n u w) : Even (key n u.1 u.2) ↔ Even (key n w.1 w.2) := by
  induction h with
  | rel u w h => exact touch_same h.1 h.2.1 h.2.2
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ i1 i2 => exact i1.trans i2
end neighbours
end Fate
