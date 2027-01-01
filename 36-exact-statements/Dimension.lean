import Invisible
open Finset
/-! # Theorem 10.1: `dim U_k = k² + k + 2` -/
set_option linter.all false
set_option linter.deprecated false
namespace Count
open Conant hiding X
open PowerSeries
variable {F : Type*} [Field F] {b : ℕ}

theorem ev_apply (x : Sym → F) (w : W F) : ev x w = w.sum fun g c => c * x g := by
  simp [ev, Finsupp.linearCombination_apply]
theorem pull_apply (e f : ℕ) (w : W F) (x : Sym) : pull b e f w x = w.sum fun g c => c * img F b e f g x := by
  rw [pull, Finsupp.linearCombination_apply, Finsupp.sum, Finsupp.finsetSum_apply]; rfl

theorem kap_diag (e i : ℕ) : (kap b e i i : F) = (b : F) ^ i := by
  rw [← kap_series, mul_pow, show (1 + X : F⟦X⟧) ^ e * (X ^ i * gg F b ^ i) = X ^ i * ((1 + X) ^ e * gg F b ^ i) by ring,
    coeff_X_pow_mul', if_pos le_rfl, Nat.sub_self, coeff_zero_eq_constantCoeff_apply]
  simp [gg_zero]
theorem jap_diag (e i : ℕ) : (jap b e (i + 1) i : F) = (b : F) ^ i * ((b : F) - 1) := by
  rw [jap, if_neg (by omega)]; push_cast
  simp only [Nat.add_sub_cancel, kap_diag]; ring

section Fix
variable (l : F⟦X⟧⟦X⟧)

/-- The coefficients of `λ = x l`. -/
noncomputable def lam (i j : ℕ) : F := coeff j (coeff i (X * l))
theorem lam_zero (j : ℕ) : lam l 0 j = 0 := by simp [lam]

/-- The function (14) with leading term `X^a Y^c P`. -/
noncomputable def u (a c : ℕ) : W F :=
  s1 F (.P a c) - ∑ i ∈ range (a + 1), ∑ j ∈ range (c + 1), lam l (a - i) (c - j) • s1 F (.R i j)

theorem u_P (a c i j : ℕ) : u l a c (.P i j) = if a = i ∧ c = j then 1 else 0 := by
  simp [u, Finsupp.sub_apply, Finsupp.finsetSum_apply, s1_apply]
theorem u_V (a c : ℕ) : u l a c .V = 0 := by simp [u, Finsupp.sub_apply, Finsupp.finsetSum_apply, s1_apply]
theorem u_H (a c : ℕ) : u l a c .H = 0 := by simp [u, Finsupp.sub_apply, Finsupp.finsetSum_apply, s1_apply]

/-- The function vanishes on all hidden pictures. -/
def Kills (w : W F) : Prop := ∀ v : St F, Hidden l v → ev (sums 0 0 v) w = 0

theorem Kills.sub {w w' : W F} (h : Kills l w) (h' : Kills l w') : Kills l (w - w') := fun v hv => by
  rw [map_sub, h v hv, h' v hv, sub_zero]
theorem Kills.smul {w : W F} (c : F) (h : Kills l w) : Kills l (c • w) := fun v hv => by rw [map_smul, h v hv, smul_zero]
theorem Kills.add {w w' : W F} (h : Kills l w) (h' : Kills l w') : Kills l (w + w') := fun v hv => by
  rw [map_add, h v hv, h' v hv, add_zero]
theorem Kills.sum {ι : Type*} (s : Finset ι) (w : ι → W F) (h : ∀ i ∈ s, Kills l (w i)) : Kills l (∑ i ∈ s, w i) := fun v hv => by
  rw [map_sum]; exact Finset.sum_eq_zero fun i hi => h i hi v hv
theorem kills_V : Kills l (s1 F .V) := fun v _ => by rw [ev_s1]; rfl
theorem kills_H : Kills l (s1 F .H) := fun v _ => by rw [ev_s1]; rfl

theorem kills_u (a c : ℕ) : Kills l (u l a c) := by
  intro v hv
  rw [u, map_sub, ev_s1, sub_eq_zero]
  simp only [map_sum, map_smul, ev_s1, sums, smul_eq_mul]
  rw [← gen_coeff v.p, show gen v.p = gen v.r * (X * l) by rw [hv]; ring, coeff_mul, map_sum,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => coeff c (coeff i (gen v.r) * coeff j (X * l)))]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun x y => coeff x (coeff i (gen v.r)) * coeff y (coeff (a - i) (X * l)))]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [gen_coeff, lam, mul_comm]

/-- A function that kills the hidden pictures is determined by its coefficients at `v`, `h` and the `X^a Y^c P`. -/
theorem Kills.zero {w : W F} (h : Kills l w) (hV : w .V = 0) (hH : w .H = 0) (hP : ∀ a c, w (.P a c) = 0) : w = 0 := by
  ext g
  cases g with
  | V => exact hV
  | H => exact hH
  | P a c => exact hP a c
  | R a c =>
    let r : ℕ → ℕ → F := fun i j => if i = a ∧ j = c then 1 else 0
    let v : St F := ⟨fun i j => coeff j (coeff i (X * l * gen r)), r⟩
    have hv : Hidden l v := by
      change gen _ = _
      ext i j; rw [gen_coeff]
    have := h v hv
    rw [ev_apply, Finsupp.sum_eq_single (Sym.R a c)] at this
    · simpa [sums, v, r] using this
    · intro g hg hne
      cases g with
      | V => exact absurd hV hg
      | H => exact absurd hH hg
      | P i j => exact absurd (hP i j) hg
      | R i j =>
        have : ¬ (i = a ∧ j = c) := fun h => hne (by rw [h.1, h.2])
        simp [sums, v, r, this]
    · intro _; simp

theorem Kills.ext {w w' : W F} (h : Kills l w) (h' : Kills l w') (hV : w .V = w' .V) (hH : w .H = w' .H)
    (hP : ∀ a c, w (.P a c) = w' (.P a c)) : w = w' := by
  rw [← sub_eq_zero]
  exact (h.sub l h').zero l (by rw [Finsupp.sub_apply, hV, sub_self]) (by rw [Finsupp.sub_apply, hH, sub_self])
    fun a c => by rw [Finsupp.sub_apply, hP, sub_self]

theorem kills_pull {m : F⟦X⟧⟦X⟧} (e1 : sub F⟦X⟧ b l * dx F b m = 1) (e2 : sy F b m * dy F b l = 1) {w : W F} (h : Kills l w)
    (e f : ℕ) : Kills l (pull b e f w) := by
  intro v hv
  have hz := hv.zero e1
  have : (ev (sums 0 0 v)).comp (pull b e f) = ev (sums 0 0 (v.child b e f)) := by
    refine Finsupp.lhom_ext' fun g => LinearMap.ext_ring ?_
    change ev _ (pull b e f (s1 F g)) = ev _ (s1 F g)
    rw [pull_s1, ev_s1]
    cases g with
    | V => simp only [img]; split_ifs <;> rw [ev_s1] <;> simp [sums, hz.1]
    | H =>
      simp only [img]; split_ifs
      · rw [ev_s1]; rfl
      · rw [ev_tt, hz.2]; rfl
    | P a c => rw [ev_P]; rfl
    | R a c => rw [ev_R]; rfl
  exact (LinearMap.congr_fun this w).trans (h _ (hv.child e1 e2 e f))
end Fix

/-! ### Which symbols occur -/

def Box (n : ℕ) (w : W F) : Prop := ∀ a c, (w (.P a c) ≠ 0 → a ≤ n ∧ c < n) ∧ (w (.R a c) ≠ 0 → a < n ∧ c < n)

theorem box_pull {n : ℕ} {w : W F} (h : Box n w) (e f : ℕ) : Box (n + 1) (pull b e f w) := by
  have key : ∀ x, pull b e f w x ≠ 0 → ∃ g, w g ≠ 0 ∧ img F b e f g x ≠ 0 := by
    intro x hx
    by_contra hcon
    push Not at hcon
    apply hx
    rw [pull_apply]
    exact Finset.sum_eq_zero fun g hg => by change w g * _ = 0; rw [hcon g (Finsupp.mem_support_iff.1 hg), mul_zero]
  have K : ∀ {e i j : ℕ}, (kap b e i j : F) ≠ 0 → i ≤ j := fun h => by by_contra h'; exact h (kap0 _ (by omega))
  have J : ∀ {e i j : ℕ}, (jap b e i j : F) ≠ 0 → i ≤ j + 1 := fun h => by by_contra h'; exact h (jap0 _ (by omega))
  intro a c
  constructor
  · intro hx
    obtain ⟨g, hg, hi⟩ := key _ hx
    cases g with
    | V => simp only [img] at hi; split_ifs at hi <;> simp [s1_apply] at hi; omega
    | H =>
      simp only [img] at hi; split_ifs at hi
      · simp [s1_apply] at hi
      · rw [tt_P] at hi; split_ifs at hi with h0
        · have := J hi; omega
        · exact absurd rfl hi
    | P i j =>
      have := (h i j).1 hg
      rw [img_PP] at hi
      by_cases h1 : (kap b f c j : F) * (kap b e a i : F) = 0
      · rw [h1, zero_add] at hi
        have h2 := J (left_ne_zero_of_mul hi); have h3 := J (right_ne_zero_of_mul hi); omega
      · have h2 := K (left_ne_zero_of_mul h1); have h3 := K (right_ne_zero_of_mul h1); omega
    | R i j =>
      have := (h i j).2 hg
      rw [img_RP] at hi
      have h2 := K (left_ne_zero_of_mul hi); have h3 := J (right_ne_zero_of_mul hi); omega
  · intro hx
    obtain ⟨g, hg, hi⟩ := key _ hx
    cases g with
    | V => simp only [img] at hi; split_ifs at hi <;> simp [s1_apply] at hi
    | H =>
      simp only [img] at hi; split_ifs at hi
      · simp [s1_apply] at hi
      · rw [tt_R] at hi; split_ifs at hi with h0
        · have := K hi; omega
        · exact absurd rfl hi
    | P i j =>
      have := (h i j).1 hg
      rw [img_PR] at hi
      have h2 := J (left_ne_zero_of_mul hi); have h3 := K (right_ne_zero_of_mul hi); omega
    | R i j =>
      have := (h i j).2 hg
      rw [img_RR] at hi
      have h2 := K (left_ne_zero_of_mul hi); have h3 := K (right_ne_zero_of_mul hi); omega

/-! ### The basis -/
section Basis
variable (l m : F⟦X⟧⟦X⟧)

/-- `v`, `h` and the `k (k+1)` functions (14). -/
noncomputable def bas (k : ℕ) : Fin 2 ⊕ (Fin (k + 1) × Fin k) → W F
  | .inl i => if i = 0 then s1 F .V else s1 F .H
  | .inr (a, c) => u l a c

noncomputable def coord (k : ℕ) : W F →ₗ[F] (Fin 2 ⊕ (Fin (k + 1) × Fin k) → F) :=
  LinearMap.pi fun i => match i with
    | .inl i => Finsupp.lapply (if i = 0 then Sym.V else Sym.H)
    | .inr (a, c) => Finsupp.lapply (Sym.P a c)

theorem bas_indep (k : ℕ) : LinearIndependent F (bas l k) := by
  refine LinearIndependent.of_comp (coord k) ?_
  have : (coord k) ∘ bas l k = fun i => Pi.single i (1 : F) := by
    funext i j
    rw [Pi.single_apply]
    rcases i with i | ⟨a, c⟩ <;> rcases j with j | ⟨a', c'⟩
    · fin_cases i <;> fin_cases j <;> simp [coord, bas, s1_apply, Finsupp.lapply_apply]
    · fin_cases i <;> simp [coord, bas, s1_apply, Finsupp.lapply_apply]
    · fin_cases j <;> simp [coord, bas, u_V, u_H, Finsupp.lapply_apply]
    · simp only [coord, bas, Function.comp, LinearMap.pi_apply, Finsupp.lapply_apply, u_P, Sum.inr.injEq, Prod.mk.injEq, Fin.ext_iff]
      simp only [eq_comm]
  rw [this]
  convert (Pi.basisFun F (Fin 2 ⊕ (Fin (k + 1) × Fin k))).linearIndependent using 1
  funext i; exact (Pi.basisFun_apply F _ i).symm

theorem img_V0 (e f : ℕ) (g : Sym) (hg : g ≠ .V) (hg' : g ≠ .H) : img F b e f g .V = 0 ∧ img F b e f g .H = 0 := by
  cases g with
  | V => exact absurd rfl hg
  | H => exact absurd rfl hg'
  | P a c => exact ⟨img_PV _ _ _ _, img_PH _ _ _ _⟩
  | R a c => exact ⟨img_RV _ _ _ _, img_RH _ _ _ _⟩

theorem pull_V0 (e f : ℕ) {w : W F} (h1 : w .V = 0) (h2 : w .H = 0) : pull b e f w .V = 0 ∧ pull b e f w .H = 0 := by
  constructor <;> rw [pull_apply] <;> refine Finset.sum_eq_zero fun g hg => ?_ <;>
    have hg := Finsupp.mem_support_iff.1 hg <;>
    have := img_V0 (F := F) (b := b) e f g (fun h => hg (by rw [h, h1])) (fun h => hg (by rw [h, h2]))
  · change w g * _ = 0; rw [this.1, mul_zero]
  · change w g * _ = 0; rw [this.2, mul_zero]

/-- A function of `U_k` is the combination of the basis with the same coefficients. -/
theorem expand_w {k : ℕ} {w : W F} (hK : Kills l w) (hB : Box k w) :
    w = w .V • s1 F .V + w .H • s1 F .H + ∑ a ∈ range (k + 1), ∑ c ∈ range k, w (.P a c) • u l a c := by
  refine hK.ext l (((kills_V l).smul l _).add l ((kills_H l).smul l _) |>.add l
    (Kills.sum l _ _ fun a _ => Kills.sum l _ _ fun c _ => (kills_u l a c).smul l _)) ?_ ?_ ?_
  · simp [Finsupp.add_apply, Finsupp.smul_apply, Finsupp.finsetSum_apply, s1_apply, u_V]
  · simp [Finsupp.add_apply, Finsupp.smul_apply, Finsupp.finsetSum_apply, s1_apply, u_H]
  · intro i j
    simp only [Finsupp.add_apply, Finsupp.smul_apply, Finsupp.finsetSum_apply, s1_apply, u_P, smul_eq_mul, reduceCtorEq, if_false,
      mul_zero, zero_add, mul_ite, mul_one]
    by_cases h : w (.P i j) = 0
    · rw [h]; symm
      refine Finset.sum_eq_zero fun a _ => Finset.sum_eq_zero fun c _ => ?_
      split_ifs with h'
      · rw [h'.1, h'.2, h]
      · rfl
    · have := (hB i j).1 h
      rw [Finset.sum_eq_single i, Finset.sum_eq_single j]
      · simp
      · intro c _ hc; rw [if_neg (by simp [hc])]
      · intro h'; exact absurd (Finset.mem_range.2 this.2) h'
      · intro a _ ha; exact Finset.sum_eq_zero fun c _ => if_neg (by simp [ha])
      · intro h'; exact absurd (Finset.mem_range.2 (by omega)) h'

variable {l m}

theorem U_sub {P : W F → Prop} {k : ℕ} (hV : P (s1 F .V)) (hH : P (s1 F .H)) (hp : ∀ w e f, P w → P (pull b e f w))
    (hadd : ∀ w w', P w → P w' → P (w + w')) (h0 : P 0) (hs : ∀ (c : F) w, P w → P (c • w)) {w : W F} (hw : w ∈ U F b k) : P w := by
  refine Submodule.span_induction (p := fun w _ => P w) ?_ h0 (fun _ _ _ _ => hadd _ _) (fun c _ _ => hs c _) hw
  have : ∀ ds : List (ℕ × ℕ), ∀ w, P w → P (pullL b ds w) := by
    intro ds
    induction ds with
    | nil => intro w h; exact h
    | cons d ds ih => intro w h; exact hp _ _ _ (ih w h)
  rintro w ⟨ds, -, -, rfl | rfl⟩
  · exact this _ _ hV
  · exact this _ _ hH

theorem U_kills (e1 : sub F⟦X⟧ b l * dx F b m = 1) (e2 : sy F b m * dy F b l = 1) {k : ℕ} {w : W F} (hw : w ∈ U F b k) : Kills l w :=
  U_sub (kills_V l) (kills_H l) (fun _ e f h => kills_pull l e1 e2 h e f) (fun _ _ h h' => h.add l h')
    (fun v _ => map_zero _) (fun c _ h => h.smul l c) hw

theorem U_box {k : ℕ} {w : W F} (hw : w ∈ U F b k) : Box k w := by
  have mono : ∀ {n k : ℕ} {w : W F}, n ≤ k → Box n w → Box k w := fun h hb a c =>
    ⟨fun h1 => by have := (hb a c).1 h1; omega, fun h1 => by have := (hb a c).2 h1; omega⟩
  refine Submodule.span_induction (p := fun w _ => Box k w) ?_ (fun a c => ⟨fun h => absurd rfl h, fun h => absurd rfl h⟩) ?_ ?_ hw
  · have : ∀ ds : List (ℕ × ℕ), ∀ w, Box 0 w → Box (F := F) ds.length (pullL b ds w) := by
      intro ds
      induction ds with
      | nil => intro w h; exact h
      | cons d ds ih => intro w h; exact box_pull (ih w h) d.1 d.2
    rintro w ⟨ds, -, hl, rfl | rfl⟩
    · exact mono hl (this _ _ fun a c => by simp [s1_apply])
    · exact mono hl (this _ _ fun a c => by simp [s1_apply])
  · intro x y _ _ hx hy a c
    constructor <;> intro h <;> rw [Finsupp.add_apply] at h
    · by_cases h1 : x (.P a c) = 0
      · exact (hy a c).1 (by simpa [h1] using h)
      · exact (hx a c).1 h1
    · by_cases h1 : x (.R a c) = 0
      · exact (hy a c).2 (by simpa [h1] using h)
      · exact (hx a c).2 h1
  · intro c x _ hx i j
    exact ⟨fun h => (hx i j).1 (right_ne_zero_of_mul h), fun h => (hx i j).2 (right_ne_zero_of_mul h)⟩

theorem U_mono {n k : ℕ} (h : n ≤ k) : U F b n ≤ U F b k :=
  Submodule.span_mono fun _ ⟨ds, h1, h2, h3⟩ => ⟨ds, h1, h2.trans h, h3⟩

theorem U_pull {k e f : ℕ} (he : e < b) (hf : f < b) {w : W F} (hw : w ∈ U F b k) : pull b e f w ∈ U F b (k + 1) := by
  refine Submodule.span_induction (p := fun w _ => pull b e f w ∈ U F b (k + 1)) ?_ (by rw [map_zero]; exact zero_mem _)
    (fun _ _ _ _ h h' => by rw [map_add]; exact add_mem h h') (fun c _ _ h => by rw [map_smul]; exact Submodule.smul_mem _ c h) hw
  rintro w ⟨ds, h1, h2, h3⟩
  refine Submodule.subset_span ⟨(e, f) :: ds, ?_, by simpa using h2, ?_⟩
  · intro d hd
    rcases List.mem_cons.1 hd with rfl | hd
    · exact ⟨he, hf⟩
    · exact h1 d hd
  · rcases h3 with rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr rfl

/-- If `X^a Y^c P` occurs in a function of `U_k` and all other functions needed are there, so is the one with this leading term. -/
theorem lead (e1 : sub F⟦X⟧ b l * dx F b m = 1) (e2 : sy F b m * dy F b l = 1) {k a c : ℕ} {w : W F} (hw : w ∈ U F b k)
    (hV : w .V = 0) (hH : w .H = 0) (h0 : w (.P a c) ≠ 0)
    (low : ∀ i j, w (.P i j) ≠ 0 → (i, j) ≠ (a, c) → u l i j ∈ U F b k) : u l a c ∈ U F b k := by
  have hB := U_box hw
  have ex := expand_w l (U_kills e1 e2 hw) hB
  rw [hV, hH, zero_smul, zero_smul, zero_add, zero_add, ← Finset.sum_product'] at ex
  have hm : (a, c) ∈ range (k + 1) ×ˢ range k := by
    have := (hB a c).1 h0; simp; omega
  rw [← Finset.add_sum_erase _ _ hm] at ex
  have hr : (∑ x ∈ (range (k + 1) ×ˢ range k).erase (a, c), w (.P x.1 x.2) • u l x.1 x.2) ∈ U F b k := by
    refine Submodule.sum_mem _ fun x hx => ?_
    by_cases h : w (.P x.1 x.2) = 0
    · rw [h, zero_smul]; exact zero_mem _
    · exact Submodule.smul_mem _ _ (low _ _ h (Finset.mem_erase.1 hx).1)
  have : w (.P a c) • u l a c ∈ U F b k := by
    have h2 := Submodule.sub_mem _ hw hr
    rw [← eq_sub_of_add_eq ex.symm] at h2
    exact h2
  have := Submodule.smul_mem _ (w (.P a c))⁻¹ this
  rwa [smul_smul, inv_mul_cancel₀ h0, one_smul] at this

theorem lam0 (a : ℕ) (c : ℕ) : lam l (a - a) c = 0 := by rw [Nat.sub_self]; exact lam_zero l c

/-- Coefficients of `u` at the child. -/
theorem pull_u (e f a c : ℕ) (x : Sym) : pull b e f (u l a c) x
    = img F b e f (.P a c) x - ∑ i ∈ range (a + 1), ∑ j ∈ range (c + 1), lam l (a - i) (c - j) * img F b e f (.R i j) x := by
  rw [u, map_sub, pull_s1, Finsupp.sub_apply]
  simp only [map_sum, map_smul, pull_s1, Finsupp.finsetSum_apply, Finsupp.smul_apply, smul_eq_mul]

theorem jap_zero (e : ℕ) : (jap b e 0 0 : F) = e ∧ (jap b e 1 0 : F) = (b : F) - 1 ∧ ∀ j, 2 ≤ j → (jap b e j 0 : F) = 0 := by
  refine ⟨?_, ?_, fun j hj => jap0 e (by omega)⟩
  · simp [jap, kap_zero_left]
  · have := jap_diag (F := F) (b := b) e 0; simpa using this

theorem lower (hb : 2 ≤ b) (h0 : (b : F) ≠ 0) (h1 : (b : F) ≠ 1) (e1 : sub F⟦X⟧ b l * dx F b m = 1) (e2 : sy F b m * dy F b l = 1) :
    ∀ k a c, a ≤ k → c < k → u l a c ∈ U F b k := by
  have d : ∀ e i, (jap b e (i + 1) i : F) ≠ 0 := fun e i => by
    rw [jap_diag]; exact mul_ne_zero (pow_ne_zero _ h0) (sub_ne_zero.2 h1)
  have K : ∀ {e i j : ℕ}, (kap b e i j : F) ≠ 0 → i ≤ j := fun h => by by_contra h'; exact h (kap0 _ (by omega))
  have J : ∀ {e i j : ℕ}, (jap b e i j : F) ≠ 0 → i ≤ j + 1 := fun h => by by_contra h'; exact h (jap0 _ (by omega))
  have pv : ∀ e f a c, pull b e f (u l a c) .V = 0 ∧ pull b e f (u l a c) .H = 0 := fun e f a c =>
    pull_V0 e f (u_V l a c) (u_H l a c)
  have hV : s1 F .V ∈ U F b 0 := Submodule.subset_span ⟨[], by simp [Digits], by simp, Or.inl rfl⟩
  have hH : s1 F .H ∈ U F b 0 := Submodule.subset_span ⟨[], by simp [Digits], by simp, Or.inr rfl⟩
  -- the first two functions
  have b0 : u l 0 0 ∈ U F b 1 := by
    have := U_pull (show 1 < b by omega) (show 0 < b by omega) hV
    rw [pull_s1] at this
    have e : img F b 1 0 .V = u l 0 0 := by
      simp only [img, one_ne_zero, if_false, u, Finset.range_one, Finset.sum_singleton, lam_zero, zero_add, zero_smul, sub_zero, Nat.sub_self]
    rwa [e] at this
  have b1 : u l 1 0 ∈ U F b 1 := by
    have := U_pull (show 0 < b by omega) (show 1 < b by omega) hH
    rw [pull_s1] at this
    simp only [img, one_ne_zero, if_false] at this
    refine lead e1 e2 this (tt_V _ _ _) (tt_H _ _ _) (by rw [tt_P, if_pos rfl]; exact d 0 0) fun i j hne hij => ?_
    rw [tt_P] at hne
    split_ifs at hne with hj
    · have := J hne
      obtain rfl : i = 0 := by
        by_contra h; apply hij; rw [hj, show i = 1 by omega]
      rw [hj]; exact b0
    · exact absurd rfl hne
  intro k
  induction k with
  | zero => intro a c _ h; omega
  | succ k ih =>
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · intro a c ha hc
      obtain rfl : c = 0 := by omega
      rcases Nat.le_one_iff_eq_zero_or_eq_one.1 ha with rfl | rfl
      · exact b0
      · exact b1
    have mono : ∀ a c, a ≤ k → c < k → u l a c ∈ U F b (k + 1) := fun a c ha hc => U_mono (Nat.le_succ k) (ih a c ha hc)
    -- the left column
    have c0 : u l 0 k ∈ U F b (k + 1) := by
      obtain ⟨c, rfl⟩ : ∃ c, k = c + 1 := ⟨k - 1, by omega⟩
      have hu := ih 0 c (by omega) (by omega)
      have w1 := Submodule.sub_mem _ (U_pull (show 1 < b by omega) (show 0 < b by omega) hu) (U_pull (show 0 < b by omega) (show 0 < b by omega) hu)
      have hc : ∀ i j, (pull b 1 0 (u l 0 c) - pull b 0 0 (u l 0 c)) (.P i j) = if i = 0 then (jap b 0 j c : F) else 0 := by
        intro i j
        rw [Finsupp.sub_apply, pull_u, pull_u]
        simp only [Finset.range_one, zero_add, Finset.sum_singleton, lam0, zero_mul, Finset.sum_const_zero, sub_zero, img_PP]
        obtain ⟨p1, p2, p3⟩ := jap_zero (F := F) (b := b) 1
        obtain ⟨q1, q2, q3⟩ := jap_zero (F := F) (b := b) 0
        rcases i with _ | _ | i
        · simp only [kap_zero_left, p1, q1]; simp
        · rw [show (0 + 1 : ℕ) = 1 from rfl, p2, q2, kap0 1 (show 0 < 1 by omega), kap0 0 (show 0 < 1 by omega)]; simp
        · rw [p3 _ (by omega), q3 _ (by omega), kap0 1 (show 0 < i + 1 + 1 by omega), kap0 0 (show 0 < i + 1 + 1 by omega)]; simp
      refine lead e1 e2 w1 (by rw [Finsupp.sub_apply, (pv _ _ _ _).1, (pv _ _ _ _).1, sub_zero])
        (by rw [Finsupp.sub_apply, (pv _ _ _ _).2, (pv _ _ _ _).2, sub_zero]) (by rw [hc, if_pos rfl]; exact d 0 c) fun i j hne hij => ?_
      rw [hc] at hne
      split_ifs at hne with hi
      · have := J hne
        have : j ≠ c + 1 := fun h => hij (by rw [hi, h])
        rw [hi]; exact mono _ _ (by omega) (by omega)
      · exact absurd rfl hne
    -- the top row
    have r0 : u l (k + 1) 0 ∈ U F b (k + 1) := by
      have hu := ih k 0 le_rfl hk
      have w1 := Submodule.sub_mem _ (U_pull (show 0 < b by omega) (show 1 < b by omega) hu) (U_pull (show 0 < b by omega) (show 0 < b by omega) hu)
      have hc : ∀ i j, (pull b 0 1 (u l k 0) - pull b 0 0 (u l k 0)) (.P i j) = if j = 0 then (jap b 0 i k : F) else 0 := by
        intro i j
        rw [Finsupp.sub_apply, pull_u, pull_u]
        simp only [Finset.range_one, zero_add, Finset.sum_singleton, img_PP, img_RP]
        obtain ⟨p1, p2, p3⟩ := jap_zero (F := F) (b := b) 1
        obtain ⟨q1, q2, q3⟩ := jap_zero (F := F) (b := b) 0
        rcases j with _ | _ | j
        · simp only [kap_zero_left, p1, q1]; simp
        · rw [show (0 + 1 : ℕ) = 1 from rfl, p2, q2, kap0 1 (show 0 < 1 by omega), kap0 0 (show 0 < 1 by omega)]; simp
        · rw [p3 _ (by omega), q3 _ (by omega), kap0 1 (show 0 < j + 1 + 1 by omega), kap0 0 (show 0 < j + 1 + 1 by omega)]; simp
      refine lead e1 e2 w1 (by rw [Finsupp.sub_apply, (pv _ _ _ _).1, (pv _ _ _ _).1, sub_zero])
        (by rw [Finsupp.sub_apply, (pv _ _ _ _).2, (pv _ _ _ _).2, sub_zero]) (by rw [hc, if_pos rfl]; exact d 0 k) fun i j hne hij => ?_
      rw [hc] at hne
      split_ifs at hne with hj
      · have := J hne
        have : i ≠ k + 1 := fun h => hij (by rw [hj, h])
        rw [hj]; exact mono _ _ (by omega) hk
      · exact absurd rfl hne
    -- everything else, by induction on `a + c`
    have all : ∀ n a c, a + c = n → a ≤ k + 1 → c < k + 1 → u l a c ∈ U F b (k + 1) := by
      intro n
      induction n using Nat.strong_induction_on with
      | _ n IH =>
        intro a c hn ha hc
        rcases a with _ | a
        · rcases Nat.lt_or_ge c k with h | h
          · exact mono _ _ (by omega) h
          · rw [show c = k by omega]; exact c0
        rcases c with _ | c
        · rcases Nat.lt_or_ge a k with h | h
          · exact mono _ _ h hk
          · rw [show a = k by omega]; exact r0
        have hu := U_pull (show 0 < b by omega) (show 0 < b by omega) (ih a c (by omega) (by omega))
        have hc : ∀ i j, pull b 0 0 (u l a c) (.P i j) ≠ 0 → i ≤ a + 1 ∧ j ≤ c + 1 := by
          intro i j hne
          by_contra hcon
          apply hne
          rw [pull_u, img_PP]
          have z : ∀ x y, x ≤ a → y ≤ c → img F b 0 0 (.R x y) (.P i j) = 0 := by
            intro x y hx hy
            rw [img_RP]
            by_contra h
            have h2 := K (left_ne_zero_of_mul h); have h3 := J (right_ne_zero_of_mul h); omega
          rw [Finset.sum_eq_zero fun x hx => Finset.sum_eq_zero fun y hy => by
            rw [z x y (by have := Finset.mem_range.1 hx; omega) (by have := Finset.mem_range.1 hy; omega), mul_zero], sub_zero]
          have y1 : (kap b 0 j c : F) * (kap b 0 i a : F) = 0 := by
            by_contra h
            have h2 := K (left_ne_zero_of_mul h); have h3 := K (right_ne_zero_of_mul h); omega
          have y2 : (jap b 0 j c : F) * (jap b 0 i a : F) = 0 := by
            by_contra h
            have h2 := J (left_ne_zero_of_mul h); have h3 := J (right_ne_zero_of_mul h); omega
          rw [y1, y2, add_zero]
        refine lead e1 e2 hu (pv _ _ _ _).1 (pv _ _ _ _).2 ?_ fun i j hne hij => ?_
        · rw [pull_u, img_PP, kap0 0 (show c < c + 1 by omega), zero_mul, zero_add]
          rw [Finset.sum_eq_zero fun x hx => Finset.sum_eq_zero fun y hy => by
            rw [img_RP, kap0 0 (show y < c + 1 by have := Finset.mem_range.1 hy; omega), zero_mul, mul_zero], sub_zero]
          exact mul_ne_zero (d 0 c) (d 0 a)
        · have := hc i j hne
          refine IH (i + j) ?_ i j rfl (by omega) (by omega)
          by_contra h
          exact hij (by rw [show i = a + 1 by omega, show j = c + 1 by omega])
    exact fun a c ha hc => all _ a c rfl ha hc

theorem U_eq (hb : 2 ≤ b) (h0 : (b : F) ≠ 0) (h1 : (b : F) ≠ 1) (e1 : sub F⟦X⟧ b l * dx F b m = 1) (e2 : sy F b m * dy F b l = 1) (k : ℕ) :
    U F b k = Submodule.span F (Set.range (bas l k)) := by
  apply le_antisymm
  · intro w hw
    rw [expand_w l (U_kills e1 e2 hw) (U_box hw)]
    refine add_mem (add_mem ?_ ?_) (Submodule.sum_mem _ fun a ha => Submodule.sum_mem _ fun c hc => ?_)
    · exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨.inl 0, by simp [bas]⟩)
    · exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨.inl 1, by simp [bas]⟩)
    · exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨.inr (⟨a, Finset.mem_range.1 ha⟩, ⟨c, Finset.mem_range.1 hc⟩), rfl⟩)
  · rw [Submodule.span_le]
    rintro _ ⟨i | ⟨a, c⟩, rfl⟩
    · refine U_mono (Nat.zero_le k) (Submodule.subset_span ⟨[], by simp [Digits], by simp, ?_⟩)
      simp only [bas]; split_ifs
      · exact Or.inl rfl
      · exact Or.inr rfl
    · exact lower hb h0 h1 e1 e2 k a c (by have := a.2; omega) c.2
end Basis

/-- **Theorem 10.1.**  If `b ≠ 0, 1` in the field, `dim U_k = k² + k + 2`. -/
theorem dimension (hb : 2 ≤ b) (h0 : (b : F) ≠ 0) (h1 : (b : F) ≠ 1) (k : ℕ) : Module.finrank F (U F b k) = k ^ 2 + k + 2 := by
  obtain ⟨l, m, e1, e2⟩ := exists_lm h0 h1
  rw [U_eq hb h0 h1 e1 e2, finrank_span_eq_card (bas_indep l k)]
  simp; ring

/-- The same in the words of the text: `ℓ` is a prime that does not divide `b (b-1)`. -/
theorem theorem101 {ℓ : ℕ} [Fact ℓ.Prime] (hb : 2 ≤ b) (h : ¬ ℓ ∣ b * (b - 1)) (k : ℕ) :
    Module.finrank (ZMod ℓ) (U (ZMod ℓ) b k) = k ^ 2 + k + 2 := by
  refine dimension hb (fun h' => h ?_) (fun h' => h ?_) k
  · exact ((ZMod.natCast_eq_zero_iff _ _).1 h').mul_right _
  · refine Dvd.dvd.mul_left ((ZMod.natCast_eq_zero_iff _ _).1 ?_) _
    rw [Nat.cast_sub (by omega), h']; simp
end Count
