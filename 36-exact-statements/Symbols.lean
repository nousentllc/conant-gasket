import ConantGasket
open Finset
/-! # The functions of Section 10 as formal combinations of symbols

A side of a small cell, at a fixed position inside the original cells, has a colour that is a fixed combination of `v`, `h` and the sums
`X^a Y^c P`, `X^a Y^c R` of the original cell.  Here these are independent symbols, as in the text. -/
set_option linter.deprecated false
set_option linter.all false
set_option linter.deprecated false
namespace Count
open Conant
variable {F : Type*} [Field F] {b : ℕ}

/-- The symbols `v`, `h`, `X^a Y^c P`, `X^a Y^c R`. -/
inductive Sym | V | H | P (a c : ℕ) | R (a c : ℕ)
deriving DecidableEq

abbrev W (F : Type*) [Field F] := Sym →₀ F
noncomputable def s1 (F : Type*) [Field F] (g : Sym) : W F := Finsupp.single g 1

/-- `X^a Y^i T_e`, with `X` on the fine grid, in the symbols of the parent. -/
noncomputable def tt (F : Type*) [Field F] (b e a i : ℕ) : W F :=
  ∑ j ∈ range (a + 2), ((kap b e j a : F) • s1 F (.R j i) + (jap b e j a : F) • s1 F (.P j i))

/-- Each symbol at the child `(e,f)`, written in the symbols of the parent. -/
noncomputable def img (F : Type*) [Field F] (b e f : ℕ) : Sym → W F
  | .V => if e = 0 then s1 F .V else s1 F (.P 0 0)
  | .H => if f = 0 then s1 F .H else tt F b e 0 0
  | .P a c => ∑ i ∈ range (c + 2), ((kap b f i c : F) • (∑ l ∈ range (a + 2), (kap b e l a : F) • s1 F (.P l i))
      + (jap b f i c : F) • tt F b e a i)
  | .R a c => ∑ i ∈ range (c + 2), (kap b f i c : F) • tt F b e a i

noncomputable def pull (b e f : ℕ) : W F →ₗ[F] W F := Finsupp.linearCombination F (img F b e f)

noncomputable def pullL (b : ℕ) : List (ℕ × ℕ) → W F →ₗ[F] W F
  | [] => LinearMap.id
  | d :: ds => (pull b d.1 d.2).comp (pullL b ds)

/-- The space `U_k`: spanned by the left and top sides at depth at most `k`. -/
noncomputable def U (F : Type*) [Field F] (b k : ℕ) : Submodule F (W F) :=
  Submodule.span F {w | ∃ ds, Digits b ds ∧ ds.length ≤ k ∧ (w = pullL b ds (s1 F .V) ∨ w = pullL b ds (s1 F .H))}

/-! ### What the symbols mean in a picture -/

/-- The values of the symbols at a cell. -/
def val (s : Pic F) (p q : ℕ) : Sym → F
  | .V => s.v p q
  | .H => s.h p q
  | .P a c => (st s p q).p a c
  | .R a c => (st s p q).r a c

noncomputable def ev (x : Sym → F) : W F →ₗ[F] F := Finsupp.linearCombination F x
theorem ev_s1 (x : Sym → F) (g : Sym) : ev x (s1 F g) = x g := by simp [ev, s1]
theorem pull_s1 (e f : ℕ) (g : Sym) : pull b e f (s1 F g) = img F b e f g := by simp [pull, s1]

/-- Values that come from sums alone. -/
def sums (x y : F) (v : St F) : Sym → F
  | .V => x
  | .H => y
  | .P a c => v.p a c
  | .R a c => v.r a c

theorem ev_tt (x y : F) (v : St F) (e a i : ℕ) : ev (sums x y v) (tt F b e a i) = v.t b e a i := by
  simp [tt, St.t, map_sum, ev_s1, sums]
theorem ev_P (x y : F) (v : St F) (e f a c : ℕ) : ev (sums x y v) (img F b e f (.P a c)) = (v.child b e f).p a c := by
  simp [img, St.child, map_sum, ev_s1, ev_tt, sums]
theorem ev_R (x y : F) (v : St F) (e f a c : ℕ) : ev (sums x y v) (img F b e f (.R a c)) = (v.child b e f).r a c := by
  simp [img, St.child, map_sum, ev_tt]

theorem val_sums (s : Pic F) (p q : ℕ) : val s p q = sums (s.v p q) (s.h p q) (st s p q) := by
  funext g; cases g <;> rfl

theorem ev_pull {e f : ℕ} (he : e < b) (hf : f < b) (s : Pic F) (p q : ℕ) (w : W F) :
    ev (val s p q) (pull b e f w) = ev (val (step b s) (b * p + e) (b * q + f)) w := by
  have : (ev (val s p q)).comp (pull b e f) = ev (val (step b s) (b * p + e) (b * q + f)) := by
    refine Finsupp.lhom_ext' fun g => LinearMap.ext_ring ?_
    change ev (val s p q) (pull b e f (s1 F g)) = ev _ (s1 F g)
    rw [pull_s1, ev_s1]
    cases g with
    | V =>
      simp only [img]
      split_ifs with h
      · subst h; rw [ev_s1]; simp only [val, Nat.add_zero]; exact (v_step_zero hf s p q).symm
      · rw [ev_s1]; simp only [val]; rw [v_step_pos he h hf]; rfl
    | H =>
      simp only [img]
      split_ifs with h
      · subst h; rw [ev_s1]; simp only [val, Nat.add_zero]; exact (h_step_zero he s p q).symm
      · rw [val_sums, ev_tt]; simp only [val]; rw [h_step_pos he hf h]
        have := T_st (b := b) s e p q
        rw [this]
        simp [St.t, Finset.sum_range_succ, jap, kap_zero_left, kap_one]; ring
    | P a c => rw [val_sums, ev_P]; simp only [val]; rw [st_step he hf]
    | R a c => rw [val_sums, ev_R]; simp only [val]; rw [st_step he hf]
  exact LinearMap.congr_fun this w

/-- `pullL ds v` and `pullL ds h` are the colours of the sides of the cell with address `ds`. -/
theorem ev_pullL (ds : List (ℕ × ℕ)) (hd : Digits b ds) (s : Pic F) (p q : ℕ) (w : W F) :
    ev (val s p q) (pullL b ds w) = ev (val (levels b s ds.length) (goX b p ds) (goY b q ds)) w := by
  induction ds generalizing s p q with
  | nil => rfl
  | cons d ds ih =>
    have h1 := hd d (by simp)
    have h2 : Digits b ds := fun x hx => hd x (by simp [hx])
    change ev (val s p q) (pull b d.1 d.2 (pullL b ds w)) = _
    rw [ev_pull h1.1 h1.2, ih h2, List.length_cons, Nat.add_comm ds.length 1, levels_add]; rfl

/-! ### The coefficients of the images -/

theorem s1_apply (g g' : Sym) : s1 F g g' = if g = g' then 1 else 0 := by
  classical
  rw [s1, Finsupp.single_apply]; simp only [eq_comm]
theorem kap0 (e : ℕ) {i j : ℕ} (h : j < i) : (kap b e i j : F) = 0 := by rw [kap_eq_zero b e h]; simp
theorem jap0 (e : ℕ) {i j : ℕ} (h : j + 1 < i) : (jap b e i j : F) = 0 := by rw [jap_eq_zero b e h]; simp

theorem tt_P (e a i j c : ℕ) : tt F b e a i (.P j c) = if c = i then (jap b e j a : F) else 0 := by
  simp only [tt, Finsupp.finsetSum_apply, Finsupp.add_apply, Finsupp.smul_apply, s1_apply, smul_eq_mul, reduceCtorEq, if_false,
    mul_zero, zero_add, Sym.P.injEq, mul_ite, mul_one]
  by_cases hc : c = i
  · subst hc
    simp only [and_true, Finset.sum_ite_eq', if_true, Finset.mem_range]
    split_ifs with h
    · rfl
    · exact (jap0 e (by omega)).symm
  · rw [if_neg hc]; exact Finset.sum_eq_zero fun x _ => if_neg fun h => hc h.2.symm
theorem tt_R (e a i j c : ℕ) : tt F b e a i (.R j c) = if c = i then (kap b e j a : F) else 0 := by
  simp only [tt, Finsupp.finsetSum_apply, Finsupp.add_apply, Finsupp.smul_apply, s1_apply, smul_eq_mul, reduceCtorEq, if_false,
    mul_zero, add_zero, Sym.R.injEq, mul_ite, mul_one]
  by_cases hc : c = i
  · subst hc
    simp only [and_true, Finset.sum_ite_eq', if_true, Finset.mem_range]
    split_ifs with h
    · rfl
    · exact (kap0 e (by omega)).symm
  · rw [if_neg hc]; exact Finset.sum_eq_zero fun x _ => if_neg fun h => hc h.2.symm
theorem tt_V (e a i : ℕ) : tt F b e a i .V = 0 := by simp [tt, Finsupp.finsetSum_apply, s1_apply]
theorem tt_H (e a i : ℕ) : tt F b e a i .H = 0 := by simp [tt, Finsupp.finsetSum_apply, s1_apply]

theorem pick (g : ℕ → F) (c n : ℕ) (h : ¬ c < n → g c = 0) : (∑ i ∈ range n, if c = i then g i else 0) = g c := by
  rw [Finset.sum_ite_eq]; split_ifs with h1
  · rfl
  · exact (h fun h2 => h1 (Finset.mem_range.2 h2)).symm

theorem img_RP (e f a c j i : ℕ) : img F b e f (.R a c) (.P j i) = (kap b f i c : F) * (jap b e j a : F) := by
  simp only [img, Finsupp.finsetSum_apply, Finsupp.smul_apply, tt_P, smul_eq_mul, mul_ite, mul_zero]
  exact pick (fun x => (kap b f x c : F) * (jap b e j a : F)) i _ fun h => by simp only [kap0 f (show c < i by omega), zero_mul]
theorem img_RR (e f a c j i : ℕ) : img F b e f (.R a c) (.R j i) = (kap b f i c : F) * (kap b e j a : F) := by
  simp only [img, Finsupp.finsetSum_apply, Finsupp.smul_apply, tt_R, smul_eq_mul, mul_ite, mul_zero]
  exact pick (fun x => (kap b f x c : F) * (kap b e j a : F)) i _ fun h => by simp only [kap0 f (show c < i by omega), zero_mul]
theorem img_PR (e f a c j i : ℕ) : img F b e f (.P a c) (.R j i) = (jap b f i c : F) * (kap b e j a : F) := by
  simp only [img, Finsupp.finsetSum_apply, Finsupp.add_apply, Finsupp.smul_apply, tt_R, s1_apply, smul_eq_mul, mul_ite, mul_zero,
    reduceCtorEq, if_false, Finset.sum_const_zero, zero_add]
  exact pick (fun x => (jap b f x c : F) * (kap b e j a : F)) i _ fun h => by simp only [jap0 f (show c + 1 < i by omega), zero_mul]
theorem img_PP (e f a c j i : ℕ) : img F b e f (.P a c) (.P j i)
    = (kap b f i c : F) * (kap b e j a : F) + (jap b f i c : F) * (jap b e j a : F) := by
  have inner : ∀ x, (∑ l ∈ range (a + 2), (kap b e l a : F) • s1 F (.P l x)) (.P j i) = if i = x then (kap b e j a : F) else 0 := by
    intro x
    simp only [Finsupp.finsetSum_apply, Finsupp.smul_apply, s1_apply, smul_eq_mul, Sym.P.injEq, mul_ite, mul_one, mul_zero]
    by_cases hc : i = x
    · subst hc
      simp only [and_true, Finset.sum_ite_eq', if_true, Finset.mem_range]
      split_ifs with h
      · rfl
      · exact (kap0 e (by omega)).symm
    · rw [if_neg hc]; exact Finset.sum_eq_zero fun y _ => if_neg fun h => hc h.2.symm
  simp only [img, Finsupp.finsetSum_apply, Finsupp.add_apply, Finsupp.smul_apply, tt_P, inner, smul_eq_mul, mul_ite, mul_zero]
  rw [Finset.sum_add_distrib]
  rw [pick (fun x => (kap b f x c : F) * (kap b e j a : F)) i _ fun h => by simp only [kap0 f (show c < i by omega), zero_mul],
    pick (fun x => (jap b f x c : F) * (jap b e j a : F)) i _ fun h => by simp only [jap0 f (show c + 1 < i by omega), zero_mul]]

theorem img_PV (e f a c : ℕ) : img F b e f (.P a c) .V = 0 := by simp [img, Finsupp.finsetSum_apply, s1_apply, tt_V]
theorem img_PH (e f a c : ℕ) : img F b e f (.P a c) .H = 0 := by simp [img, Finsupp.finsetSum_apply, s1_apply, tt_H]
theorem img_RV (e f a c : ℕ) : img F b e f (.R a c) .V = 0 := by simp [img, Finsupp.finsetSum_apply, tt_V]
theorem img_RH (e f a c : ℕ) : img F b e f (.R a c) .H = 0 := by simp [img, Finsupp.finsetSum_apply, tt_H]
end Count
