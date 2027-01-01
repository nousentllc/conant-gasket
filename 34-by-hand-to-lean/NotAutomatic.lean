import Series
import ConantGasket.NoBubble
open Finset
/-! # Theorem 10.3: independence on the infinite page, and the picture is not `b`-automatic -/
namespace Blank
open Conant hiding X
variable {F : Type*} [Field F] {b : ℕ}

/-! ### Two lemmas on polynomials -/

/-- The polynomials `t^i (1-t)^(N-i)`, `i ≤ N`, and `(1-t)^(N+1)` are independent over any domain. -/
theorem bernstein {R : Type*} [CommRing R] (N : ℕ) (c : R) (k : ℕ → R)
    (h : Polynomial.C c * (1 - Polynomial.X) ^ (N + 1)
      + ∑ i ∈ range (N + 1), Polynomial.C (k i) * Polynomial.X ^ i * (1 - Polynomial.X) ^ (N - i) = 0) :
    c = 0 ∧ ∀ i ≤ N, k i = 0 := by
  have one : ∀ m, ((1 - Polynomial.X : Polynomial R) ^ m).coeff 0 = 1 := by
    intro m; rw [Polynomial.coeff_zero_eq_eval_zero]; simp
  have hc : c = 0 := by
    have t := congrArg (fun p => p.coeff (N + 1)) h
    simp only [Polynomial.coeff_add, Polynomial.finsetSum_coeff, Polynomial.coeff_zero] at t
    rw [Finset.sum_eq_zero fun i hi => ?_, add_zero, Polynomial.coeff_C_mul] at t
    · have top : ((1 - Polynomial.X : Polynomial R) ^ (N + 1)).coeff (N + 1) = (-1) ^ (N + 1) := by
        have := Polynomial.coeff_pow_of_natDegree_le (p := (1 - Polynomial.X : Polynomial R)) (n := 1) (m := N + 1)
          ((Polynomial.natDegree_sub_le _ _).trans (by simp [Polynomial.natDegree_X_le]))
        rw [mul_one] at this
        rw [this]; simp [Polynomial.coeff_one, Polynomial.coeff_X]
      rw [top] at t
      have u : ((-1 : R) ^ (N + 1)) * (-1) ^ (N + 1) = 1 := by rw [← mul_pow]; simp
      calc c = c * (-1) ^ (N + 1) * (-1) ^ (N + 1) := by rw [mul_assoc, u, mul_one]
        _ = 0 := by rw [t, zero_mul]
    · have hi := Finset.mem_range.1 hi
      refine Polynomial.coeff_eq_zero_of_natDegree_lt ?_
      have d1 : ((1 - Polynomial.X : Polynomial R) ^ (N - i)).natDegree ≤ N - i := by
        refine Polynomial.natDegree_pow_le.trans ?_
        have : (1 - Polynomial.X : Polynomial R).natDegree ≤ 1 :=
          (Polynomial.natDegree_sub_le _ _).trans (by simp [Polynomial.natDegree_X_le])
        nlinarith
      have d2 : (Polynomial.C (k i) * Polynomial.X ^ i).natDegree ≤ i :=
        (Polynomial.natDegree_C_mul_le _ _).trans (Polynomial.natDegree_X_pow_le i)
      have := (Polynomial.natDegree_mul_le (p := Polynomial.C (k i) * Polynomial.X ^ i)
        (q := (1 - Polynomial.X : Polynomial R) ^ (N - i)))
      omega
  refine ⟨hc, fun i => ?_⟩
  rw [hc, Polynomial.C_0, zero_mul, zero_add] at h
  induction i using Nat.strong_induction_on with
  | _ i ih =>
    intro hi
    have t := congrArg (fun p => p.coeff i) h
    simp only [Polynomial.finsetSum_coeff, Polynomial.coeff_zero] at t
    rw [Finset.sum_eq_single i] at t
    · rw [mul_assoc, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow_mul', ite_eq_left le_rfl, Nat.sub_self, one, mul_one] at t
      exact t
    · intro j hj hne
      rw [mul_assoc, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow_mul']
      split_ifs with hle
      · rw [ih j (by omega) (by omega), zero_mul]
      · rw [mul_zero]
    · intro h'; exact absurd (Finset.mem_range.2 (by omega)) h'

/-! ### Independence -/

/-- The functions of Theorem 10.3: `v`, `h`, all `X^a Y^c P` and all `X^a Y^c R`. -/
def fam (s : Pic F) : Bool ⊕ (Bool × ℕ × ℕ) → ℕ → ℕ → F
  | .inl true => s.v
  | .inl false => s.h
  | .inr (true, a, c) => Conant.X^[a] (Y^[c] s.P)
  | .inr (false, a, c) => Conant.X^[a] (Y^[c] s.R)

noncomputable abbrev x1 (F : Type*) [Field F] : Polynomial (Polynomial F) := Polynomial.C (1 - Polynomial.X)
noncomputable abbrev y1 (F : Type*) [Field F] : Polynomial (Polynomial F) := 1 - Polynomial.X

theorem iota_x1 : iota F (x1 F) = PowerSeries.C (1 - PowerSeries.X) := by rw [iota_x, map_sub, map_one, io_X]
theorem iota_y1 : iota F (y1 F) = 1 - PowerSeries.X := by rw [map_sub, map_one, iota_y]

theorem ser_iter (k : ℕ → ℕ → F) (a c : ℕ) : iota F (x1 F) ^ a * iota F (y1 F) ^ c * ser (Conant.X^[a] (Y^[c] k))
    = iota F (Polynomial.C Polynomial.X) ^ a * iota F Polynomial.X ^ c * ser k := by
  have hY : ∀ c, iota F (y1 F) ^ c * ser (Y^[c] k) = iota F Polynomial.X ^ c * ser k := by
    intro c
    induction c with
    | zero => simp
    | succ c ih =>
      have o := one_Y (Y^[c] k)
      rw [← iota_y1, ← iota_y] at o
      rw [Function.iterate_succ_apply', pow_succ, pow_succ]
      linear_combination iota F (y1 F) ^ c * o + iota F Polynomial.X * ih
  have hX : ∀ a (g : ℕ → ℕ → F), iota F (x1 F) ^ a * ser (Conant.X^[a] g) = iota F (Polynomial.C Polynomial.X) ^ a * ser g := by
    intro a g
    induction a with
    | zero => simp
    | succ a ih =>
      have o := one_X (Conant.X^[a] g)
      have e : (PowerSeries.C PowerSeries.X : PowerSeries (PowerSeries F)) = iota F (Polynomial.C Polynomial.X) := by
        rw [iota_x, io_X]
      rw [← iota_x1, e] at o
      rw [Function.iterate_succ_apply', pow_succ, pow_succ]
      linear_combination iota F (x1 F) ^ a * o + iota F (Polynomial.C Polynomial.X) * ih
  have h1 := hX a (Y^[c] k)
  have h2 := hY c
  linear_combination iota F (y1 F) ^ c * h1 + iota F (Polynomial.C Polynomial.X) ^ a * h2

theorem ser_sum {ι : Type*} (s : Finset ι) (f : ι → ℕ → ℕ → F) :
    ser (fun p q => ∑ i ∈ s, f i p q) = ∑ i ∈ s, ser (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ser_ext fun p q => by simp [ser]
  | insert i s hi ih =>
    rw [Finset.sum_insert hi, ← ih, ← ser_add]; congr 1; funext p q; rw [Finset.sum_insert hi]

/-- Multiplying by `(1-x)^N (1-y)^N` turns a sum into a polynomial times `𝒫` or `ℛ`. -/
theorem clear (k : ℕ → ℕ → F) {N a c : ℕ} (ha : a ≤ N) (hc : c ≤ N) :
    iota F (x1 F ^ N * y1 F ^ N) * ser (Conant.X^[a] (Y^[c] k))
      = iota F (Polynomial.C (Polynomial.X ^ a * (1 - Polynomial.X) ^ (N - a)) * Polynomial.X ^ c * y1 F ^ (N - c)) * ser k := by
  have h := ser_iter k a c
  have e1 : x1 F ^ N = x1 F ^ (N - a) * x1 F ^ a := by rw [← pow_add]; congr 1; omega
  have e2 : y1 F ^ N = y1 F ^ (N - c) * y1 F ^ c := by rw [← pow_add]; congr 1; omega
  have e3 : (Polynomial.C (Polynomial.X ^ a * (1 - Polynomial.X) ^ (N - a)) : Polynomial (Polynomial F))
      = Polynomial.C Polynomial.X ^ a * x1 F ^ (N - a) := by
    rw [Polynomial.C_mul, Polynomial.C_pow, Polynomial.C_pow]
  rw [e1, e2, e3]
  simp only [map_mul, map_pow]
  linear_combination (iota F (x1 F) ^ (N - a) * iota F (y1 F) ^ (N - c)) * h

/-- The finite form of independence. -/
theorem independent_fin (hb : 2 ≤ b) (h0 : (b : F) ≠ 0) (h1 : (b : F) ≠ 1) (N : ℕ) (cv ch : F) (α β : ℕ → ℕ → F)
    (h : ∀ p q, cv * (Quad.page b F).v p q + ch * (Quad.page b F).h p q
      + ∑ a ∈ range (N + 1), ∑ c ∈ range (N + 1), (α a c * (Conant.X^[a] (Y^[c] (Quad.page b F).P)) p q
        + β a c * (Conant.X^[a] (Y^[c] (Quad.page b F).R)) p q) = 0) :
    cv = 0 ∧ ch = 0 ∧ ∀ a ≤ N, ∀ c ≤ N, α a c = 0 ∧ β a c = 0 := by
  set W := Quad.page b F
  let M := x1 F ^ N * y1 F ^ N
  let CC : F → Polynomial (Polynomial F) := fun t => Polynomial.C (Polynomial.C t)
  have iCC : ∀ t, iota F (CC t) = PowerSeries.C (PowerSeries.C t) := by
    intro t; rw [iota_x]; congr 1; exact Polynomial.coe_C t
  let mono : ℕ → ℕ → Polynomial (Polynomial F) := fun a c =>
    Polynomial.C (Polynomial.X ^ a * (1 - Polynomial.X) ^ (N - a)) * Polynomial.X ^ c * y1 F ^ (N - c)
  let U := M * (CC ch * y1 F) + ∑ a ∈ range (N + 1), ∑ c ∈ range (N + 1), CC (α a c) * mono a c
  let V := M * (CC cv * x1 F) + ∑ a ∈ range (N + 1), ∑ c ∈ range (N + 1), CC (β a c) * mono a c
  have rel : iota F U * serP F b + iota F V * serR F b = 0 := by
    have z : ser (fun p q => cv * W.v p q + ch * W.h p q
      + ∑ a ∈ range (N + 1), ∑ c ∈ range (N + 1), (α a c * (Conant.X^[a] (Y^[c] W.P)) p q
        + β a c * (Conant.X^[a] (Y^[c] W.R)) p q)) = 0 := ser_ext fun p q => by rw [ser_coeff, h p q]; simp
    rw [ser_add, ser_add, ser_smul, ser_smul, v_series, h_series, ser_sum] at z
    have z2 : ∀ a ∈ range (N + 1), ser (fun p q => ∑ c ∈ range (N + 1), (α a c * (Conant.X^[a] (Y^[c] W.P)) p q
        + β a c * (Conant.X^[a] (Y^[c] W.R)) p q))
        = ∑ c ∈ range (N + 1), (iota F (CC (α a c)) * ser (Conant.X^[a] (Y^[c] W.P))
          + iota F (CC (β a c)) * ser (Conant.X^[a] (Y^[c] W.R))) := by
      intro a _
      rw [ser_sum]; refine Finset.sum_congr rfl fun c _ => ?_
      rw [ser_add, ser_smul, ser_smul, iCC, iCC]
    rw [Finset.sum_congr rfl z2] at z
    have z3 := congrArg (iota F M * ·) z
    simp only [mul_add, mul_zero, Finset.mul_sum] at z3
    have z4 : ∀ a ∈ range (N + 1), ∀ c ∈ range (N + 1),
        iota F M * (iota F (CC (α a c)) * ser (Conant.X^[a] (Y^[c] W.P)))
          + iota F M * (iota F (CC (β a c)) * ser (Conant.X^[a] (Y^[c] W.R)))
        = iota F (CC (α a c) * mono a c) * serP F b + iota F (CC (β a c) * mono a c) * serR F b := by
      intro a ha c hc
      have ha := Finset.mem_range.1 ha
      have hc := Finset.mem_range.1 hc
      have k1 := clear W.P (N := N) (a := a) (c := c) (by omega) (by omega)
      have k2 := clear W.R (N := N) (a := a) (c := c) (by omega) (by omega)
      change iota F M * _ = iota F (mono a c) * serP F b at k1
      change iota F M * _ = iota F (mono a c) * serR F b at k2
      rw [map_mul (iota F) (CC (α a c)), map_mul (iota F) (CC (β a c))]
      linear_combination iota F (CC (α a c)) * k1 + iota F (CC (β a c)) * k2
    rw [Finset.sum_congr rfl fun a ha => Finset.sum_congr rfl (z4 a ha)] at z3
    simp only [Finset.sum_add_distrib, ← Finset.sum_mul] at z3
    change _ * (_ * (_ * serR F b)) + _ * (_ * (_ * serP F b)) + _ = 0 at z3
    rw [← iCC, ← iCC, ← iota_x1, ← iota_y1] at z3
    simp only [U, V, map_add, map_mul, map_sum] at z3 ⊢
    linear_combination z3
  obtain ⟨hU, hV⟩ := no_series_relation hb h0 h1 U V rel
  -- read off the coefficients
  have swap : ∀ γ : ℕ → ℕ → F, ∑ a ∈ range (N + 1), ∑ c ∈ range (N + 1), CC (γ a c) * mono a c
      = ∑ c ∈ range (N + 1), Polynomial.C (∑ a ∈ range (N + 1), Polynomial.C (γ a c) * Polynomial.X ^ a * (1 - Polynomial.X) ^ (N - a))
        * Polynomial.X ^ c * (1 - Polynomial.X) ^ (N - c) := by
    intro γ
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun c _ => ?_
    rw [map_sum, Finset.sum_mul, Finset.sum_mul]
    refine Finset.sum_congr rfl fun a _ => ?_
    simp only [CC, mono, Polynomial.C_mul]; ring
  have pU : Polynomial.C (Polynomial.C ch * (1 - Polynomial.X) ^ N) * (1 - Polynomial.X) ^ (N + 1)
      + ∑ c ∈ range (N + 1), Polynomial.C (∑ a ∈ range (N + 1), Polynomial.C (α a c) * Polynomial.X ^ a * (1 - Polynomial.X) ^ (N - a))
        * Polynomial.X ^ c * (1 - Polynomial.X) ^ (N - c) = 0 := by
    rw [← swap, ← hU]
    simp only [U, M, CC, Polynomial.C_mul, Polynomial.C_pow]; ring
  have pV : Polynomial.C 0 * (1 - Polynomial.X) ^ (N + 1)
      + ∑ c ∈ range (N + 1), Polynomial.C ((if c = 0 then Polynomial.C cv * (1 - Polynomial.X) ^ (N + 1) else 0)
          + ∑ a ∈ range (N + 1), Polynomial.C (β a c) * Polynomial.X ^ a * (1 - Polynomial.X) ^ (N - a))
        * Polynomial.X ^ c * (1 - Polynomial.X) ^ (N - c) = 0 := by
    have e : ∀ c ∈ range (N + 1), Polynomial.C ((if c = 0 then Polynomial.C cv * (1 - Polynomial.X) ^ (N + 1) else 0)
          + ∑ a ∈ range (N + 1), Polynomial.C (β a c) * Polynomial.X ^ a * (1 - Polynomial.X) ^ (N - a))
        * Polynomial.X ^ c * (1 - Polynomial.X) ^ (N - c)
        = (if c = 0 then M * (CC cv * x1 F) else 0)
          + Polynomial.C (∑ a ∈ range (N + 1), Polynomial.C (β a c) * Polynomial.X ^ a * (1 - Polynomial.X) ^ (N - a))
            * Polynomial.X ^ c * (1 - Polynomial.X) ^ (N - c) := by
      intro c _
      rw [Polynomial.C_add, add_mul, add_mul]
      congr 1
      split_ifs with hc
      · subst hc
        simp only [M, CC, Polynomial.C_mul, Polynomial.C_pow, pow_zero, mul_one, Nat.sub_zero]; ring
      · simp
    rw [Finset.sum_congr rfl e, Finset.sum_add_distrib, Finset.sum_ite_eq', ite_eq_left (Finset.mem_range.2 (by omega)),
      ← swap, Polynomial.C_0, zero_mul, zero_add, ← hV]
  obtain ⟨u1, u2⟩ := bernstein N _ _ pU
  obtain ⟨-, v2⟩ := bernstein N _ _ pV
  have nz : ((1 - Polynomial.X : Polynomial F) ^ N) ≠ 0 := by
    refine pow_ne_zero _ fun h => ?_
    have := congrArg (Polynomial.eval 0) h; simp at this
  have hch : ch = 0 := by simpa [nz] using u1
  have hα : ∀ a ≤ N, ∀ c ≤ N, α a c = 0 := by
    intro a ha c hc
    refine (bernstein N 0 (fun a => α a c) ?_).2 a ha
    rw [Polynomial.C_0, zero_mul, zero_add]; exact u2 c hc
  have v0 := v2 0 (Nat.zero_le _)
  rw [ite_eq_left rfl] at v0
  obtain ⟨hcv, -⟩ := bernstein N cv (fun a => β a 0) v0
  have hβ : ∀ a ≤ N, ∀ c ≤ N, β a c = 0 := by
    intro a ha c hc
    have := v2 c hc
    rw [hcv, Polynomial.C_0, zero_mul, ite_self, zero_add] at this
    refine (bernstein N 0 (fun a => β a c) ?_).2 a ha
    rw [Polynomial.C_0, zero_mul, zero_add]; exact this
  exact ⟨hcv, hch, fun a ha c hc => ⟨hα a ha c hc, hβ a ha c hc⟩⟩

/-- **Theorem 10.3, independence.**  On the infinite page `v`, `h` and all `X^a Y^c P`, `X^a Y^c R` are linearly
independent over any field in which `b ≠ 0, 1`, in particular over `ZMod ℓ` with `ℓ ∤ b (b-1)`. -/
theorem independent (hb : 2 ≤ b) (h0 : (b : F) ≠ 0) (h1 : (b : F) ≠ 1) : LinearIndependent F (fam (Quad.page b F)) := by
  classical
  rw [linearIndependent_iff']
  intro s g h i hi
  let N := s.sup fun i => match i with | .inl _ => 0 | .inr (_, a, c) => a + c
  let g' : Bool ⊕ (Bool × ℕ × ℕ) → F := fun i => if i ∈ s then g i else 0
  have bd : ∀ t a c, Sum.inr (t, a, c) ∈ s → a ≤ N ∧ c ≤ N := by
    intro t a c hm
    have := Finset.le_sup (f := fun i : Bool ⊕ (Bool × ℕ × ℕ) => match i with | .inl _ => 0 | .inr (_, a, c) => a + c) hm
    change a + c ≤ N at this; omega
  let big : Finset (Bool ⊕ (Bool × ℕ × ℕ)) := Finset.univ.disjSum (Finset.univ ×ˢ (range (N + 1) ×ˢ range (N + 1)))
  have sub : s ⊆ big := by
    rintro (t | ⟨t, a, c⟩) hm
    · exact Finset.inl_mem_disjSum.2 (Finset.mem_univ _)
    · have := bd t a c hm
      exact Finset.inr_mem_disjSum.2 (by simp; omega)
  have h' : ∑ i ∈ big, g' i • fam (Quad.page b F) i = 0 := by
    rw [← h, ← Finset.sum_subset sub]
    · exact Finset.sum_congr rfl fun i hi => by simp [g', hi]
    · intro i _ hn; simp [g', hn]
  have key := independent_fin hb h0 h1 N (g' (.inl true)) (g' (.inl false)) (fun a c => g' (.inr (true, a, c)))
    (fun a c => g' (.inr (false, a, c))) (by
      intro p q
      have t := congrFun (congrFun h' p) q
      simp only [big, Finset.sum_disjSum, Finset.sum_product, Fintype.sum_bool, Finset.sum_apply,
        Pi.smul_apply, smul_eq_mul, Pi.zero_apply, fam] at t
      simp only [Finset.sum_add_distrib]
      linear_combination t)
  obtain ⟨k1, k2, k3⟩ := key
  have gi : g i = g' i := by simp [g', hi]
  rw [gi]
  rcases i with (_ | _) | ⟨t, a, c⟩
  · exact k2
  · exact k1
  · have := bd t a c hi
    cases t
    · exact (k3 a this.1 c this.2).2
    · exact (k3 a this.1 c this.2).1

/-! ### The kernel -/

/-- The `b`-kernel of a function of two numbers: all its restrictions to residue classes modulo powers of `b`.
A function is `b`-automatic if and only if it has finitely many values and its `b`-kernel is finite. -/
def kernel {V : Type*} (b : ℕ) (f : ℕ → ℕ → V) : Set (ℕ → ℕ → V) :=
  {g | ∃ k i j, i < b ^ k ∧ j < b ^ k ∧ g = fun p q => f (b ^ k * p + i) (b ^ k * q + j)}

theorem kernel_digit {V : Type*} {f g : ℕ → ℕ → V} (hg : g ∈ kernel b f) {e d : ℕ} (he : e < b) (hd : d < b) :
    (fun p q => g (b * p + e) (b * q + d)) ∈ kernel b f := by
  obtain ⟨k, i, j, hi, hj, rfl⟩ := hg
  have low : ∀ e < b, ∀ i < b ^ k, b ^ k * e + i < b ^ (k + 1) := by
    intro e he i hi
    calc b ^ k * e + i < b ^ k * e + b ^ k := by omega
      _ = b ^ k * (e + 1) := by ring
      _ ≤ b ^ k * b := Nat.mul_le_mul_left _ he
      _ = _ := (pow_succ _ _).symm
  refine ⟨k + 1, b ^ k * e + i, b ^ k * d + j, low e he i hi, low d hd j hj, ?_⟩
  have e1 : ∀ p e i, b ^ k * (b * p + e) + i = b ^ (k + 1) * p + (b ^ k * e + i) := by
    intro p e i; rw [pow_succ]; ring
  funext p q; simp only [e1]

/-- The span of the kernels of `v` and `h` is closed under passing to a child. -/
theorem span_digit (s : Pic F) {g : ℕ → ℕ → F} (hg : g ∈ Submodule.span F (kernel b s.v ∪ kernel b s.h)) {e d : ℕ}
    (he : e < b) (hd : d < b) : (fun p q => g (b * p + e) (b * q + d)) ∈ Submodule.span F (kernel b s.v ∪ kernel b s.h) := by
  let L : (ℕ → ℕ → F) →ₗ[F] (ℕ → ℕ → F) :=
    { toFun := fun g p q => g (b * p + e) (b * q + d), map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
  change L g ∈ _
  have : Submodule.span F (kernel b s.v ∪ kernel b s.h) ≤ (Submodule.span F (kernel b s.v ∪ kernel b s.h)).comap L := by
    rw [Submodule.span_le]
    rintro g (h | h)
    · exact Submodule.subset_span (Or.inl (kernel_digit h he hd))
    · exact Submodule.subset_span (Or.inr (kernel_digit h he hd))
  exact this hg

/-- Every row sum `Y^c P` lies in the span of the kernels. -/
theorem rows_in_span (hb : 2 ≤ b) (h0 : (b : F) ≠ 0) (h1 : (b : F) ≠ 1) :
    ∀ c, (Y^[c] (Quad.page b F).P) ∈ Submodule.span F (kernel b (Quad.page b F).v ∪ kernel b (Quad.page b F).h) := by
  set W := Quad.page b F
  set V := Submodule.span F (kernel b W.v ∪ kernel b W.h)
  have hb0 : 0 < b := by omega
  have self : ∀ {G : Type _} (f : ℕ → ℕ → G), f ∈ kernel b f := fun f => ⟨0, 0, 0, by simp, by simp, by simp⟩
  have vW : W.v ∈ V := Submodule.subset_span (Or.inl (self _))
  have YS : ∀ c (f : ℕ → ℕ → F) p q, (Y^[c] f) p q = S^[c] (f p) q := by
    intro c f
    induction c with
    | zero => intro p q; rfl
    | succ c ih =>
      intro p q
      rw [Function.iterate_succ_apply', S_iter_succ, Y, S]
      exact Finset.sum_congr rfl fun k _ => ih p k
  have hP : W.P ∈ V := by
    have := span_digit W vW (show 1 < b by omega) hb0
    have e : (fun p q => W.v (b * p + 1) (b * q + 0)) = W.P := by
      funext p q
      have := v_step_pos (show 1 < b by omega) (by omega) hb0 W p q
      rwa [show step b W = W from Quad.page_step hb] at this
    change (fun p q => W.v (b * p + 1) (b * q + 0)) ∈ V at this
    rwa [e] at this
  -- the difference of the children `e = 1` and `e = 0` of `Y^c P`
  have diff : ∀ c p q, (Y^[c] W.P) (b * p + 1) (b * q + 0) - (Y^[c] W.P) (b * p + 0) (b * q + 0)
      = ∑ i ∈ range (c + 2), (jap b 0 i c : F) * (Y^[i] W.P) p q := by
    intro c p q
    have col : ∀ e < b, W.P (b * p + e) = fun y => Conant.ext b (W.P p) y
        + (((b : F) - 1) * S (T b W e p) (y / b) + ((y % b : ℕ) : F) * T b W e p (y / b)) := by
      intro e he; funext y
      have := P_step he (Nat.mod_lt y hb0) W p (y / b)
      rw [Quad.page_step hb, digits_eq] at this
      rw [this, Conant.ext, add_assoc]; rfl
    have rowsum : ∀ e < b, (Y^[c] W.P) (b * p + e) (b * q + 0)
        = S^[c] (Conant.ext b (W.P p)) (b * q + 0) + ∑ i ∈ range (c + 2), (jap b 0 i c : F) * S^[i] (T b W e p) q := by
      intro e he
      rw [YS, col e he, S_iter_add', S_iter_dig hb0]
    rw [rowsum 1 (by omega), rowsum 0 hb0, add_sub_add_left_eq_sub, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    have t : T b W 1 p = fun k => T b W 0 p k + 1 * W.P p k := by funext k; simp only [T]; push_cast; ring
    rw [t, S_iter_add', S_iter_mul, YS]; ring
  intro c
  induction c using Nat.strong_induction_on with
  | _ c ih =>
    cases c with
    | zero => exact hP
    | succ c =>
      have hc := ih c (by omega)
      have m1 := span_digit W hc (show 1 < b by omega) hb0
      have m0 := span_digit W hc hb0 hb0
      have lead : (jap b 0 (c + 1) c : F) ≠ 0 := by
        have kk : ∀ i, (kap b 0 i i : ℤ) = b ^ i := by
          intro i
          have hQ : ((1 + Polynomial.X : Polynomial ℤ) ^ 0 * Qp b ^ i).coeff i = (b : ℤ) ^ i := by
            rw [pow_zero, one_mul]
            have hX : (Polynomial.X : Polynomial ℤ) ∣ Qp b := by
              rw [Polynomial.X_dvd_iff, coeff_Qp]; simp
            obtain ⟨r, hr⟩ := hX
            have r0 : r.coeff 0 = b := by
              have := congrArg (fun p => p.coeff 1) hr
              simp only [Polynomial.coeff_X_mul, coeff_Qp] at this
              simpa using this.symm
            rw [hr, mul_pow, Polynomial.coeff_X_pow_mul', ite_eq_left le_rfl, Nat.sub_self,
              Polynomial.coeff_zero_eq_eval_zero, Polynomial.eval_pow, ← Polynomial.coeff_zero_eq_eval_zero, r0]
          exact hQ
        rw [jap, ite_eq_right (by omega), Nat.add_sub_cancel, kk, kk]
        push_cast
        have : (b : F) ^ (c + 1) - (b : F) ^ c = (b : F) ^ c * ((b : F) - 1) := by ring
        rw [this]; exact mul_ne_zero (pow_ne_zero _ h0) (sub_ne_zero.2 h1)
      have D : (jap b 0 (c + 1) c : F) • (Y^[c + 1] W.P) ∈ V := by
        have e : (jap b 0 (c + 1) c : F) • (Y^[c + 1] W.P)
            = ((fun p q => (Y^[c] W.P) (b * p + 1) (b * q + 0)) - fun p q => (Y^[c] W.P) (b * p + 0) (b * q + 0))
              - ∑ i ∈ range (c + 1), (jap b 0 i c : F) • (Y^[i] W.P) := by
          funext p q
          have := diff c p q
          rw [Finset.sum_range_succ] at this
          simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_apply]
          rw [this]; ring
        rw [e]
        refine V.sub_mem (V.sub_mem m1 m0) (V.sum_mem fun i hi => V.smul_mem _ (ih i ?_))
        have := Finset.mem_range.1 hi; omega
      exact (Submodule.smul_mem_iff V lead).1 D

/-- The two kernels together are infinite. -/
theorem kernel_infinite (hb : 2 ≤ b) (h0 : (b : F) ≠ 0) (h1 : (b : F) ≠ 1) :
    (kernel b (Quad.page b F).v ∪ kernel b (Quad.page b F).h).Infinite := by
  intro fin
  set W := Quad.page b F
  have ind : LinearIndependent F fun c : ℕ => Y^[c] W.P :=
    (independent hb h0 h1).comp (fun c : ℕ => Sum.inr (true, 0, c)) fun c d h => by simpa using h
  have fd : FiniteDimensional F (Submodule.span F (kernel b W.v ∪ kernel b W.h)) :=
    FiniteDimensional.span_of_finite F fin
  let u : ℕ → Submodule.span F (kernel b W.v ∪ kernel b W.h) := fun c => ⟨_, rows_in_span hb h0 h1 c⟩
  have iu : LinearIndependent F u := by
    refine LinearIndependent.of_comp (Submodule.subtype _) ?_
    exact ind
  have := iu.finite
  exact not_finite ℕ

/-- **Theorem 10.3.**  Let the prime `ℓ` not divide `b (b-1)`, and let `(v, h)` be the infinite page modulo `ℓ`.
Its `b`-kernel is infinite, so the picture is not `b`-automatic. -/
theorem not_automatic {ℓ : ℕ} (hℓ : ℓ.Prime) (hb : 2 ≤ b) (hn : ¬ ℓ ∣ b * (b - 1)) :
    (kernel b fun p q => ((Quad.page b (ZMod ℓ)).v p q, (Quad.page b (ZMod ℓ)).h p q)).Infinite := by
  have := Fact.mk hℓ
  have h0 : (b : ZMod ℓ) ≠ 0 := by
    rw [Ne, ZMod.natCast_eq_zero_iff]; exact fun h => hn (h.mul_right _)
  have h1 : (b : ZMod ℓ) ≠ 1 := by
    intro h
    have e : ((b - 1 : ℕ) : ZMod ℓ) = (b : ZMod ℓ) - 1 := by rw [Nat.cast_sub (by omega), Nat.cast_one]
    rw [h, sub_self, ZMod.natCast_eq_zero_iff] at e
    exact hn (e.mul_left _)
  intro fin
  refine kernel_infinite (F := ZMod ℓ) hb h0 h1 (((fin.image fun f p q => (f p q).1).union (fin.image fun f p q => (f p q).2)).subset ?_)
  rintro g (⟨k, i, j, hi, hj, rfl⟩ | ⟨k, i, j, hi, hj, rfl⟩)
  · exact Or.inl ⟨_, ⟨k, i, j, hi, hj, rfl⟩, rfl⟩
  · exact Or.inr ⟨_, ⟨k, i, j, hi, hj, rfl⟩, rfl⟩
end Blank
#print axioms Blank.independent
#print axioms Blank.not_automatic
