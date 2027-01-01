import ConantGasket.NoBubble

/-!
# Running sums of every order (Lemmas 2.2 and 2.3)

`kap b e i j` is the coefficient of `X^j` in `(1+X)^e * ((1+X)^b - 1)^i`.  It says how the `j`-th
running sum at digit `e` of a finer grid uses the `i`-th running sum of the coarse grid.
`St` is the collection of all sums `X^a Y^c P`, `X^a Y^c R` of a cell, and `St.child` its exact law
of motion, for every `b`, every ring of colours and every order (`st_step`).
-/

open Finset Polynomial

namespace Conant

variable {A : Type*} [CommRing A]

/-! ### The coefficients -/

/-- The polynomial variable. -/
local notation "ξ" => (Polynomial.X : ℤ[X])

/-- `(1+X)^b - 1`. -/
noncomputable def Qp (b : ℕ) : ℤ[X] := (1 + ξ) ^ b - 1

noncomputable def kap (b e i j : ℕ) : ℤ := ((1 + ξ) ^ e * Qp b ^ i : ℤ[X]).coeff j

/-- The coefficients for a function with values `(b-1) S F + e F`. -/
noncomputable def jap (b e i j : ℕ) : ℤ := kap b e i (j + 1) - if i = 0 then 0 else kap b e (i - 1) j

theorem geom (f : ℕ) : ((1 + ξ) ^ f : ℤ[X]) = 1 + ξ * ∑ g ∈ range f, (1 + ξ) ^ g := by
  have := mul_geom_sum (1 + ξ : ℤ[X]) f
  rw [add_sub_cancel_left] at this
  rw [this]; ring

theorem kap_succ_zero (b f j : ℕ) : kap b f 0 (j + 1) = ∑ g ∈ range f, kap b g 0 j := by
  simp only [kap, pow_zero, mul_one]
  rw [geom, coeff_add, coeff_X_mul, finsetSum_coeff]
  simp [Polynomial.coeff_one]

theorem kap_succ_succ (b f i j : ℕ) : kap b f (i + 1) (j + 1)
    = ∑ g ∈ range f, kap b g (i + 1) j + ∑ g ∈ range b, kap b g i j := by
  have h : ((1 + ξ) ^ f * Qp b ^ (i + 1) : ℤ[X])
      = ξ * (∑ g ∈ range f, (1 + ξ) ^ g * Qp b ^ (i + 1) + ∑ g ∈ range b, (1 + ξ) ^ g * Qp b ^ i) := by
    rw [← Finset.sum_mul, ← Finset.sum_mul]
    have e1 := geom f
    have e2 : Qp b = ξ * ∑ g ∈ range b, (1 + ξ) ^ g := by rw [Qp, geom]; ring
    calc _ = (1 + ξ * ∑ g ∈ range f, (1 + ξ) ^ g) * Qp b ^ (i + 1) := by rw [← e1]
      _ = ξ * ((∑ g ∈ range f, (1 + ξ) ^ g) * Qp b ^ (i + 1)) + Qp b * Qp b ^ i := by ring
      _ = _ := by nth_rewrite 2 [e2]; ring
  simp only [kap]
  rw [h, coeff_X_mul, coeff_add, finsetSum_coeff, finsetSum_coeff]

/-- Below degree `t` all coefficients are divisible by `l`. -/
def Tr (l : ℤ) (t : ℕ) (P : ℤ[X]) : Prop := ∀ j < t, l ∣ P.coeff j

theorem Tr.mul {l : ℤ} {t t' : ℕ} {P P' : ℤ[X]} (h : Tr l t P) (h' : Tr l t' P') :
    Tr l (t + t') (P * P') := by
  intro j hj
  rw [coeff_mul]
  refine Finset.dvd_sum fun x hx => ?_
  rw [Finset.HasAntidiagonal.mem_antidiagonal] at hx
  by_cases h1 : x.1 < t
  · exact (h _ h1).mul_right _
  · exact (h' _ (by omega)).mul_left _

theorem Tr.pow {l : ℤ} {t : ℕ} {P : ℤ[X]} (h : Tr l t P) (i : ℕ) : Tr l (t * i) (P ^ i) := by
  induction i with
  | zero => intro j hj; simp at hj
  | succ i ih => rw [pow_succ, Nat.mul_succ]; exact ih.mul h

theorem Tr.kap {l : ℤ} {t b : ℕ} (h : Tr l t (Qp b)) (e i j : ℕ) (hj : j < t * i) :
    l ∣ Conant.kap b e i j := by
  have h0 : Tr l 0 ((1 + ξ) ^ e) := fun j hj => absurd hj (Nat.not_lt_zero _)
  exact h0.mul (h.pow i) j (by omega)

/-- The coefficient at degree `j` is divisible by `n ^ (w - j)`. -/
def Wt (n : ℤ) (w : ℕ) (P : ℤ[X]) : Prop := ∀ j, n ^ (w - j) ∣ P.coeff j

theorem Wt.mul {n : ℤ} {w w' : ℕ} {P P' : ℤ[X]} (h : Wt n w P) (h' : Wt n w' P') :
    Wt n (w + w') (P * P') := by
  intro j
  rw [coeff_mul]
  refine Finset.dvd_sum fun x hx => ?_
  rw [Finset.HasAntidiagonal.mem_antidiagonal] at hx
  refine (pow_dvd_pow n (show w + w' - j ≤ (w - x.1) + (w' - x.2) by omega)).trans ?_
  rw [pow_add]; exact mul_dvd_mul (h _) (h' _)

theorem Wt.pow {n : ℤ} {w : ℕ} {P : ℤ[X]} (h : Wt n w P) (i : ℕ) : Wt n (w * i) (P ^ i) := by
  induction i with
  | zero => intro j; simp
  | succ i ih => rw [pow_succ, Nat.mul_succ]; exact ih.mul h

theorem coeff_Qp (b j : ℕ) : (Qp b).coeff j = if j = 0 then 0 else (b.choose j : ℤ) := by
  rw [Qp, coeff_sub, coeff_one_add_X_pow, coeff_one]
  by_cases h : j = 0
  · simp [h]
  · simp [h]

/-- **Lemma 2.2 (b)**, in the form used below: `n^(2i-j)` divides `kap b e i j` if `n ∣ b`. -/
theorem pow_dvd_kap {n b : ℕ} (h : n ∣ b) (e i j : ℕ) : (n : ℤ) ^ (2 * i - j) ∣ kap b e i j := by
  have h2 : Wt n 2 (Qp b) := by
    intro j
    rw [coeff_Qp]
    rcases j with _ | _ | j
    · simp
    · simpa using (Int.natCast_dvd_natCast.2 h)
    · simp
  have h0 : Wt n 0 ((1 + ξ) ^ e) := by intro j; simp
  have := h0.mul (h2.pow i) j
  rwa [Nat.zero_add] at this

theorem kap_eq_zero (b e : ℕ) {i j : ℕ} (h : j < i) : kap b e i j = 0 := by
  have h1 : Tr 0 1 (Qp b) := by
    intro j hj; obtain rfl : j = 0 := by omega
    rw [coeff_Qp]; simp
  exact zero_dvd_iff.1 (h1.kap e i j (by omega))

theorem jap_eq_zero (b e : ℕ) {i j : ℕ} (h : j + 1 < i) : jap b e i j = 0 := by
  rw [jap, kap_eq_zero b e h, kap_eq_zero b e (show j < i - 1 by omega)]; simp

/-! ### One variable -/

/-- The coarse function, read on the fine grid. -/
def ext (b : ℕ) (F : ℕ → A) (y : ℕ) : A := F (y / b)

theorem S_iter_sum {ι : Type*} (s : Finset ι) (F : ι → ℕ → A) (j q : ℕ) :
    S^[j] (fun k => ∑ i ∈ s, F i k) q = ∑ i ∈ s, S^[j] (F i) q := by
  induction j generalizing q with
  | zero => rfl
  | succ j ih =>
    simp only [S_iter_succ, S, ih]; exact Finset.sum_comm

theorem S_iter_mul (c : A) (F : ℕ → A) (j q : ℕ) : S^[j] (fun k => c * F k) q = c * S^[j] F q :=
  congrFun (S_iter_smul c F j) q

theorem S_iter_add' (F G : ℕ → A) (j q : ℕ) :
    S^[j] (fun k => F k + G k) q = S^[j] F q + S^[j] G q := congrFun (S_iter_add F G j) q

/-- Running sums in the two directions commute. -/
theorem S_swap (F : ℕ → ℕ → A) (a c p q : ℕ) :
    S^[a] (fun l => S^[c] (F l) q) p = S^[c] (fun k => S^[a] (fun l => F l k) p) q := by
  induction c generalizing q with
  | zero => rfl
  | succ c ih =>
    simp only [S_iter_succ, S]
    rw [S_iter_sum]
    exact Finset.sum_congr rfl fun k _ => ih k

/-- **Lemma 2.2**, exact form, for a function that is constant on blocks. -/
theorem S_iter_ext {b f : ℕ} (hf : f < b) (F : ℕ → A) (j q : ℕ) :
    S^[j] (ext b F) (b * q + f) = ∑ i ∈ range (j + 1), (kap b f i j : A) * S^[i] F q := by
  have hb : 0 < b := by omega
  induction j generalizing f q with
  | zero => simp [ext, kap, Nat.mul_add_div hb, Nat.div_eq_of_lt hf, coeff_zero_eq_eval_zero]
  | succ j ih =>
    rw [S_iter_succ, S, sum_blocks,
      Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun g hg => ih (Finset.mem_range.1 hg) k,
      Finset.sum_congr rfl fun g hg => ih ((Finset.mem_range.1 hg).trans hf) q]
    have L : ∑ k ∈ range q, ∑ g ∈ range b, ∑ i ∈ range (j + 1), (kap b g i j : A) * S^[i] F k
        = ∑ i ∈ range (j + 1), ((∑ g ∈ range b, kap b g i j : ℤ) : A) * S^[i + 1] F q := by
      rw [Finset.sum_congr rfl fun k _ => Finset.sum_comm, Finset.sum_comm]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [S_iter_succ, S, Finset.mul_sum]
      refine Finset.sum_congr rfl fun k _ => ?_
      push_cast; rw [Finset.sum_mul]
    have M : ∑ g ∈ range f, ∑ i ∈ range (j + 1), (kap b g i j : A) * S^[i] F q
        = ∑ i ∈ range (j + 2), ((∑ g ∈ range f, kap b g i j : ℤ) : A) * S^[i] F q := by
      rw [Finset.sum_range_succ _ (j + 1), Finset.sum_eq_zero (s := range f)
        (f := fun g => kap b g (j + 1) j) (fun g _ => kap_eq_zero b g (Nat.lt_succ_self j))]
      rw [Finset.sum_comm]; push_cast; simp [Finset.sum_mul]
    rw [L, M, Finset.sum_range_succ' _ (j + 1), Finset.sum_range_succ' _ (j + 1)]
    simp only [kap_succ_succ, kap_succ_zero]
    push_cast
    simp only [add_mul, Finset.sum_add_distrib]
    ring

/-- The same for `(b-1) S F + e F`. -/
theorem S_iter_dig {b f : ℕ} (hf : f < b) (F : ℕ → A) (j q : ℕ) :
    S^[j] (fun y => ((b : A) - 1) * S F (y / b) + ((y % b : ℕ) : A) * F (y / b)) (b * q + f)
      = ∑ i ∈ range (j + 2), (jap b f i j : A) * S^[i] F q := by
  have hb : 0 < b := by omega
  have h1 : (fun y => ((b : A) - 1) * S F (y / b) + ((y % b : ℕ) : A) * F (y / b))
      = fun y => S (ext b F) y + (-1) * ext b (S F) y := by
    funext y
    have : S (ext b F) y = b * S F (y / b) + ((y % b : ℕ) : A) * F (y / b) := by
      conv_lhs => rw [← Nat.div_add_mod y b]
      rw [S, sum_blocks]
      have e1 : ∀ k, ∑ i ∈ range b, ext b F (b * k + i) = b * F k := by
        intro k
        rw [Finset.sum_congr rfl fun i hi => show ext b F (b * k + i) = F k by
          simp [ext, Nat.mul_add_div hb, Nat.div_eq_of_lt (Finset.mem_range.1 hi)]]
        simp
      have e2 : ∑ i ∈ range (y % b), ext b F (b * (y / b) + i) = ((y % b : ℕ) : A) * F (y / b) := by
        rw [Finset.sum_congr rfl fun i hi => show ext b F (b * (y / b) + i) = F (y / b) by
          have := (Finset.mem_range.1 hi).trans (Nat.mod_lt y hb)
          simp [ext, Nat.mul_add_div hb, Nat.div_eq_of_lt this]]
        simp
      simp only [e1, e2, ← Finset.mul_sum, S]
    rw [this]; simp only [ext]; ring
  have h2 : S^[j] (S (ext b F)) = S^[j + 1] (ext b F) := rfl
  rw [h1, S_iter_add', S_iter_mul, h2, S_iter_ext hf, S_iter_ext hf]
  simp only [jap]
  rw [Finset.sum_range_succ' _ (j + 1), Finset.sum_range_succ' _ (j + 1)]
  simp only [Nat.succ_ne_zero, ite_false, ite_true, Nat.add_sub_cancel, Int.cast_sub, sub_mul,
    Finset.sum_sub_distrib, ← Function.iterate_succ_apply]
  simp
  ring

/-! ### All sums of a cell -/

/-- All sums `X^a Y^c P` and `X^a Y^c R` of a cell. -/
@[ext] structure St (A : Type*) where
  p : ℕ → ℕ → A
  r : ℕ → ℕ → A

/-- The sums of a cell of a picture. -/
def st (s : Pic A) (p q : ℕ) : St A :=
  ⟨fun a c => S^[a] (fun l => S^[c] (s.P l) q) p, fun a c => S^[a] (fun l => S^[c] (s.R l) q) p⟩

namespace St

/-- The sums `X^a Y^c T_e`, with `X` already on the fine grid. -/
noncomputable def t (b e : ℕ) (v : St A) (a c : ℕ) : A :=
  ∑ i ∈ range (a + 2), ((kap b e i a : A) * v.r i c + (jap b e i a : A) * v.p i c)

/-- The exact law of motion of all sums. -/
noncomputable def child (b e f : ℕ) (v : St A) : St A where
  r a c := ∑ i ∈ range (c + 2), (kap b f i c : A) * v.t b e a i
  p a c := ∑ i ∈ range (c + 2), ((kap b f i c : A) * ∑ l ∈ range (a + 2), (kap b e l a : A) * v.p l i
    + (jap b f i c : A) * v.t b e a i)

end St

theorem sum_kap_ext (b e j : ℕ) (g : ℕ → A) :
    ∑ i ∈ range (j + 1), (kap b e i j : A) * g i = ∑ i ∈ range (j + 2), (kap b e i j : A) * g i := by
  rw [Finset.sum_range_succ _ (j + 1), kap_eq_zero b e (Nat.lt_succ_self j)]; simp

/-- **Lemmas 2.1–2.2 together: the sums of a child are given by `St.child`.** -/
theorem st_step {b e f : ℕ} (he : e < b) (hf : f < b) (s : Pic A) (p q : ℕ) :
    st (step b s) (b * p + e) (b * q + f) = (st s p q).child b e f := by
  have hb : 0 < b := by omega
  -- the new `R`, as a function of the fine column and the old row
  let U : ℕ → ℕ → A := fun x k => s.R (x / b) k
    + (((b : A) - 1) * S (fun l => s.P l k) (x / b) + ((x % b : ℕ) : A) * s.P (x / b) k)
  have hU : ∀ x k, T b s (x % b) (x / b) k = U x k := by
    intro x k; simp only [T, U, X, S]; ring
  have hR : ∀ x y, (step b s).R x y = ext b (U x) y := by
    intro x y
    conv_lhs => rw [← digits_eq b x, ← digits_eq b y]
    rw [R_step (Nat.mod_lt _ hb) (Nat.mod_lt _ hb), hU]; rfl
  have hP : ∀ x y, (step b s).P x y = ext b (s.P (x / b)) y
      + (((b : A) - 1) * S (U x) (y / b) + ((y % b : ℕ) : A) * U x (y / b)) := by
    intro x y
    conv_lhs => rw [← digits_eq b x, ← digits_eq b y]
    rw [P_step (Nat.mod_lt _ hb) (Nat.mod_lt _ hb), hU]
    simp only [ext, Y, S, hU]; ring
  have ht : ∀ a c, S^[a] (fun x => S^[c] (U x) q) (b * p + e) = (st s p q).t b e a c := by
    intro a c
    have h1 : (fun x => S^[c] (U x) q) = fun x => ext b (fun l => S^[c] (s.R l) q) x
        + (((b : A) - 1) * S (fun l => S^[c] (s.P l) q) (x / b)
          + ((x % b : ℕ) : A) * (fun l => S^[c] (s.P l) q) (x / b)) := by
      funext x
      simp only [U, S_iter_add', S_iter_mul, ext]
      congr 3
      exact (S_swap s.P 1 c (x / b) q).symm
    rw [h1, S_iter_add', S_iter_ext he, S_iter_dig he, sum_kap_ext, St.t, Finset.sum_add_distrib]
    rfl
  ext a c
  · change S^[a] (fun x => S^[c] ((step b s).P x) (b * q + f)) (b * p + e) = _
    have h1 : (fun x => S^[c] ((step b s).P x) (b * q + f)) = fun x =>
        (∑ i ∈ range (c + 2), (kap b f i c : A) * ext b (fun l => S^[i] (s.P l) q) x)
          + ∑ i ∈ range (c + 2), (jap b f i c : A) * S^[i] (U x) q := by
      funext x
      rw [show (step b s).P x = fun y => ext b (s.P (x / b)) y
        + (((b : A) - 1) * S (U x) (y / b) + ((y % b : ℕ) : A) * U x (y / b)) from funext (hP x),
        S_iter_add', S_iter_ext hf, S_iter_dig hf, sum_kap_ext]
      rfl
    rw [h1, S_iter_add', S_iter_sum, S_iter_sum]
    simp only [S_iter_mul, S_iter_ext he, ht, St.child, Finset.sum_add_distrib, sum_kap_ext]
    rfl
  · change S^[a] (fun x => S^[c] ((step b s).R x) (b * q + f)) (b * p + e) = _
    have h1 : (fun x => S^[c] ((step b s).R x) (b * q + f)) = fun x =>
        ∑ i ∈ range (c + 2), (kap b f i c : A) * S^[i] (U x) q := by
      funext x
      rw [show (step b s).R x = ext b (U x) from funext (hR x), S_iter_ext hf, sum_kap_ext]
    rw [h1, S_iter_sum]
    simp only [S_iter_mul, ht, St.child]

end Conant
