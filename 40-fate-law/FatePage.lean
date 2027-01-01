import FateLaw
import FateMoves
/-! # The blank page: depth `0` for two and four colours, and Corollary 9.2 -/
set_option linter.all false
set_option linter.deprecated false
set_option maxRecDepth 100000
namespace Fate
open Conant Finset Exact

/-! ### What occurs on the blank page -/
section reach
variable {m : ℕ}

theorem root (A : Type*) [CommRing A] : low (st (blank A) 0 0) = ⟨1,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0⟩ := low_blank

theorem page_has {t : T} {k : ℕ} {g : St (ZMod m) → List (ZMod m)} (h0 : Has t m k (g (st (blank (ZMod m)) 0 0)))
    (h1 : ∀ v, Has t m k (g v) → ∀ e < 2, ∀ f < 2, Has t m k (g (v.child 2 e f))) :
    ∀ n x y, Inside 2 n 0 0 x y → Has t m k (g (st (levels 2 (blank (ZMod m)) n) x y)) := by
  intro n
  induction n with
  | zero => intro x y hin; obtain ⟨rfl, rfl⟩ : x = 0 ∧ y = 0 := by simpa [Inside] using hin
            exact h0
  | succ n ih =>
    intro x y hin
    have := h1 _ (ih _ _ hin.parent) _ (Nat.mod_lt x (by norm_num)) _ (Nat.mod_lt y (by norm_num))
    rwa [← st_step (Nat.mod_lt x (by norm_num)) (Nat.mod_lt y (by norm_num)), digits_eq, digits_eq, ← levels_succ] at this
end reach

/-- **The list of `3486` vectors is closed.** -/
theorem closed4 : (T4.all fun n => T4.mem (enc 4 (s4 0 0 (dec 4 12 n))) && (T4.mem (enc 4 (s4 0 1 (dec 4 12 n)))
    && (T4.mem (enc 4 (s4 1 0 (dec 4 12 n))) && T4.mem (enc 4 (s4 1 1 (dec 4 12 n)))))) = true := by decide +kernel
theorem root4 : T4.mem 257 = true := by decide +kernel
theorem step4 {l : List (ZMod 4)} (h : Has T4 4 12 l) : ∀ e < 2, ∀ f < 2, Has T4 4 12 (s4 e f l) :=
  Has.steps (by norm_num) (fun n e he f hf => s4_cast n e he f hf) (fun n e he f hf => by interval_cases e <;> interval_cases f <;> rfl) closed4 h
theorem has4 : ∀ n x y, Inside 2 n 0 0 x y → Has T4 4 12 (g4 (st (levels 2 (blank (ZMod 4)) n) x y)) := by
  refine page_has ⟨257, root4, ?_⟩ fun v h e he f hf => by rw [g4_child v e he f hf]; exact step4 h e he f hf
  have h := L.mk.inj (root (ZMod 4)); simp only [g4, h]; decide

/-! ### A bubble among them has the vector zero -/

theorem zero4 : (T4.all fun n => match dec 4 12 n with
    | [p00, p01, p10, p11, r00, r01, _, _, _, _, c, d] => bif Nat.beq (p00 % 4) 0 && (Nat.beq (p01 % 4) 0 && (Nat.beq ((p10 + r00) % 4) 0
        && (Nat.beq ((p11 + r01) % 4) 0 && (Nat.beq ((3 * r00 + c) % 4) 0 && Nat.beq ((2 * r00 + 3 * r01 + d) % 4) 0)))) then Nat.beq n 0 else true
    | _ => false) = true := by decide +kernel

theorem closed2 : (T2.all fun n => T2.mem (enc 2 (s2 0 0 (dec 2 8 n))) && (T2.mem (enc 2 (s2 0 1 (dec 2 8 n)))
    && (T2.mem (enc 2 (s2 1 0 (dec 2 8 n))) && T2.mem (enc 2 (s2 1 1 (dec 2 8 n)))))) = true := by decide +kernel
theorem root2 : T2.mem 17 = true := by decide +kernel
theorem has2 : ∀ n x y, Inside 2 n 0 0 x y → Has T2 2 8 (g2 (st (levels 2 (blank (ZMod 2)) n) x y)) := by
  refine page_has ⟨17, root2, ?_⟩ fun v h e he f hf => by
    rw [g2_child v e he f hf]
    exact Has.steps (by norm_num) (fun n e he f hf => s2_cast n e he f hf) (fun n e he f hf => by interval_cases e <;> interval_cases f <;> rfl) closed2 h e he f hf
  have h := L.mk.inj (root (ZMod 2)); simp only [g2, h]; decide
theorem zero2' : (T2.all fun n => match dec 2 8 n with
    | [p00, p01, p10, p11, r00, r01, _, _] => bif Nat.beq (p00 % 2) 0 && (Nat.beq (p01 % 2) 0 && (Nat.beq ((p10 + r00) % 2) 0
        && (Nat.beq ((p11 + r01) % 2) 0 && (Nat.beq (r00 % 2) 0 && Nat.beq (r01 % 2) 0)))) then Nat.beq n 0 else true
    | _ => false) = true := by decide +kernel

theorem beq_of_cast {m a : ℕ} (h : ((a : ℕ) : ZMod m) = 0) : Nat.beq (a % m) 0 = true := by
  rw [ZMod.natCast_eq_zero_iff] at h
  rw [Nat.mod_eq_zero_of_dvd h]; rfl

theorem g4_zero {v : St (ZMod 4)} (h : Has T4 4 12 (g4 v)) (k : K0 v) : g4 v = [0,0,0,0,0,0,0,0,0,0,0,0] := by
  obtain ⟨n, hn, e⟩ := h
  have z := T.of_all zero4 hn
  have n0 : n = 0 := by
    simp only [dec, g4, List.map_cons, List.cons.injEq] at e z
    obtain ⟨e0, e1, e2, e3, e4, e5, e6, e7, e8, e9, e10, e11, -⟩ := e
    obtain ⟨h1, h2, p01, r01, p20, p21, -, -, -⟩ := k
    have h4 : (4 : ZMod 4) = 0 := by decide
    rw [beq_of_cast (by rw [← e0]; exact h1), beq_of_cast (by rw [← e1]; exact p01), beq_of_cast (by push_cast; rw [← e2, ← e4]; exact h2),
      beq_of_cast (by push_cast; rw [← e3, ← e5]; exact r01),
      beq_of_cast (by push_cast; rw [← e4, ← e10]; linear_combination p20 + v.r 0 0 * h4),
      beq_of_cast (by push_cast; rw [← e4, ← e5, ← e11]; linear_combination p21 + (v.r 0 0 + v.r 0 1) * h4)] at z
    exact Nat.eq_of_beq_eq_true z
  subst n0; rw [e]; decide

theorem g2_zero {v : St (ZMod 2)} (h : Has T2 2 8 (g2 v)) (k : K0 v) : g2 v = [0,0,0,0,0,0,0,0] := by
  obtain ⟨n, hn, e⟩ := h
  have z := T.of_all zero2' hn
  have n0 : n = 0 := by
    simp only [dec, g2, List.map_cons, List.cons.injEq] at e z
    obtain ⟨e0, e1, e2, e3, e4, e5, e6, e7, -⟩ := e
    obtain ⟨h1, h2, p01, r01, p20, p21, -, -, -⟩ := k
    have h4 : (2 : ZMod 2) = 0 := by decide
    rw [beq_of_cast (by rw [← e0]; exact h1), beq_of_cast (by rw [← e1]; exact p01), beq_of_cast (by push_cast; rw [← e2, ← e4]; exact h2),
      beq_of_cast (by push_cast; rw [← e3, ← e5]; exact r01),
      beq_of_cast (by rw [← e4]; linear_combination -p20 + (v.r 1 0 + v.p 2 0) * h4),
      beq_of_cast (by rw [← e5]; linear_combination -p21 + (v.r 1 1 + v.p 2 1 - v.r 0 0) * h4)] at z
    exact Nat.eq_of_beq_eq_true z
  subst n0; rw [e]; decide

/-- **On the blank page the law holds already at the bubble itself**, for four colours and for two. -/
theorem law4 {n x y : ℕ} (hin : Inside 2 n 0 0 x y) (h : Bubble 2 (levels 2 (blank (ZMod 4)) n) x y) : Law (st (levels 2 (blank (ZMod 4)) n) x y) := by
  have z := g4_zero (has4 n x y hin) (at_k0 h 0 le_rfl x y (inside_zero 2 x y))
  simp only [g4, List.cons.injEq] at z
  obtain ⟨p00, p01, p10, p11, r00, r01, r02, r1, p02, p12, p20, p21, -⟩ := z
  have h4 : (4 : ZMod 4) = 0 := by decide
  exact law0 ⟨p00, p01, p10, p11, r00, r01, r02, by linear_combination r1, p02, p12, by linear_combination p20, by linear_combination p21⟩
    fun a _ c _ => by simp [h4]
theorem law2 {n x y : ℕ} (hin : Inside 2 n 0 0 x y) (h : Bubble 2 (levels 2 (blank (ZMod 2)) n) x y) : Law (st (levels 2 (blank (ZMod 2)) n) x y) := by
  have z := g2_zero (has2 n x y hin) (at_k0 h 0 le_rfl x y (inside_zero 2 x y))
  simp only [g2, List.cons.injEq] at z
  obtain ⟨p00, p01, p10, p11, r00, r01, r02, r1, -⟩ := z
  have h2 : (2 : ZMod 2) = 0 := by decide
  have h4 : (4 : ZMod 2) = 0 := by decide
  exact law0 ⟨p00, p01, p10, p11, r00, r01, r02, by linear_combination r1, by simp [h2], by simp [h2], by simp [h2], by simp [h2]⟩
    fun a _ c _ => by simp [h4]

/-- The blank page with integer colours after `n` levels. -/
def page (n : ℕ) : Pic ℤ := levels 2 (blank ℤ) n
theorem col_page (k n : ℕ) : col k (page n) = levels 2 (blank (ZMod (2 ^ k))) n := by
  rw [page, ← col_levels]; congr 1; exact blank_map _

theorem law_page {j : ℕ} (hj : j = 1 ∨ j = 2) {n x y : ℕ} (hin : Inside 2 n 0 0 x y) (h : Bubble 2 (col j (page n)) x y) : LawIn j (page n) x y := by
  intro n' x' y' hin'
  have hB := h.inside le_rfl hin'
  have i := hin.trans hin'
  rw [LawAt, page, ← levels_add]
  rw [col_levels, page, ← levels_add] at hB
  rw [show col j (levels 2 (blank ℤ) (n + n')) = _ from col_page j (n + n')] at hB ⊢
  have k2 : ∀ m, m = 2 → Bubble 2 (levels 2 (blank (ZMod m)) (n + n')) x' y' → Law (st (levels 2 (blank (ZMod m)) (n + n')) x' y') := by
    rintro _ rfl; exact law2 i
  have k4 : ∀ m, m = 4 → Bubble 2 (levels 2 (blank (ZMod m)) (n + n')) x' y' → Law (st (levels 2 (blank (ZMod m)) (n + n')) x' y') := by
    rintro _ rfl; exact law4 i
  rcases hj with rfl | rfl
  · exact k2 _ (by norm_num) hB
  · exact k4 _ (by norm_num) hB

/-- **Theorem 9.1, last claim**: on the blank page, for `j = 1` and `j = 2`, every bubble for `2^j` colours is itself of one of the three kinds. -/
theorem fate_blank {j : ℕ} (hj : j = 1 ∨ j = 2) {n x y : ℕ} (hin : Inside 2 n 0 0 x y) (h : Bubble 2 (col j (page n)) x y) : Kind j (page n) x y :=
  (law_page hj hin h).kind (by omega)
end Fate
