import FragChain
/-! # The outcome of two points as a rational function of `ε`, its derivative at `0`, and single flips -/
set_option linter.all false
set_option linter.deprecated false
namespace Frag
open Finset Filter Topology Polynomial

variable {A : Type} [Fintype A] [DecidableEq A] {C : A → Dg → A} {S : A → Prop} [DecidablePred S]

noncomputable def omP (s t : Fin 2) : ℝ[X] := if s = t then 1 - X else X
theorem omP_eval (ε : ℝ) (s t : Fin 2) : (omP s t).eval ε = om ε s t := by rw [omP, om]; split_ifs <;> simp

variable (C S) in
/-- The linear system: one row for each pair, `1` minus the average at pairs that have not both settled. -/
noncomputable def sys : Matrix (A × A) (A × A) ℝ[X] := 1 - Matrix.of fun p q => if S p.1 ∧ S p.2 then 0 else
  ∑ d : Dg, ∑ d' : Dg, if (C p.1 d, C p.2 d') = q then omP d.1 d'.1 * omP d.2 d'.2 * Polynomial.C (1 / 4) else 0
variable (C S) in
noncomputable def Qp : ℝ[X] := (sys C S).det
variable (C S) in
noncomputable def Pp (Φ : A × A → ℝ) (p : A × A) : ℝ[X] := ((sys C S).adjugate.mulVec fun q => if S q.1 ∧ S q.2 then Polynomial.C (Φ q) else 0) p

theorem sys_mulVec (v : A × A → ℝ[X]) (p : A × A) (ε : ℝ) : (((sys C S).mulVec v) p).eval ε =
    (v p).eval ε - if S p.1 ∧ S p.2 then 0 else M C ε (fun q => (v q).eval ε) p := by
  rw [sys, Matrix.sub_mulVec, Matrix.one_mulVec, Pi.sub_apply, eval_sub]
  congr 1
  rw [Matrix.mulVec, dotProduct]
  simp only [Matrix.of_apply]
  split_ifs with h
  · simp
  · simp only [Finset.sum_mul, eval_finsetSum]
    rw [Finset.sum_comm, M]
    refine Finset.sum_congr rfl fun d _ => ?_
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun d' _ => ?_
    rw [Finset.sum_eq_single (C p.1 d, C p.2 d')]
    · rw [if_pos rfl]; simp only [eval_mul, eval_C, omP_eval]; ring
    · intro q _ hq; rw [if_neg (Ne.symm hq), zero_mul, eval_zero]
    · intro hq; exact absurd (Finset.mem_univ _) hq

theorem rows (Φ : A × A → ℝ) (p : A × A) (ε : ℝ) : ((Pp C S Φ p).eval ε - if S p.1 ∧ S p.2 then 0 else M C ε (fun q => (Pp C S Φ q).eval ε) p) =
    (Qp C S).eval ε * if S p.1 ∧ S p.2 then Φ p else 0 := by
  rw [← sys_mulVec]
  have : (sys C S).mulVec (Pp C S Φ) = (sys C S).mulVec ((sys C S).adjugate.mulVec fun q => if S q.1 ∧ S q.2 then Polynomial.C (Φ q) else 0) := rfl
  rw [this, Matrix.mulVec_mulVec, Matrix.mul_adjugate, Matrix.smul_mulVec, Matrix.one_mulVec, Pi.smul_apply, smul_eq_mul, eval_mul, Qp]
  congr 1; split_ifs <;> simp

section main
variable (hS : ∀ a, S a → ∀ d, C a d = a) (hB : ∀ a, Tendsto (fun n => (B C)^[n] (nS S) a) atTop (𝓝 0))
include hS

theorem M_settled {ε : ℝ} {φ : A × A → ℝ} {p : A × A} (h1 : S p.1) (h2 : S p.2) : M C ε φ p = φ p := by
  simp only [M, hS _ h1, hS _ h2, Prod.mk.eta, ← Finset.sum_mul]
  have : ∑ d : Dg, ∑ d' : Dg, om ε d.1 d'.1 * om ε d.2 d'.2 / 4 = 1 := by
    simp only [Fintype.sum_prod_type, ← Finset.sum_div, ← Finset.mul_sum, om_sum, mul_one]
    simp; norm_num
  rw [this, one_mul]

/-- The value of the system at `ε`. -/
noncomputable def Fx (Φ : A × A → ℝ) (ε : ℝ) (p : A × A) : ℝ := (Pp C S Φ p).eval ε / (Qp C S).eval ε

omit hS in
theorem Fx_settled {Φ : A × A → ℝ} {ε : ℝ} (hq : (Qp C S).eval ε ≠ 0) {p : A × A} (h1 : S p.1) (h2 : S p.2) : Fx (C := C) (S := S) Φ ε p = Φ p := by
  have := rows (C := C) (S := S) Φ p ε
  rw [if_pos ⟨h1, h2⟩, if_pos ⟨h1, h2⟩, sub_zero] at this
  rw [Fx, this]; field_simp
theorem Fx_harm {Φ : A × A → ℝ} {ε : ℝ} (hq : (Qp C S).eval ε ≠ 0) : M C ε (Fx (C := C) (S := S) Φ ε) = Fx (C := C) (S := S) Φ ε := by
  funext p
  by_cases h : S p.1 ∧ S p.2
  · exact M_settled hS h.1 h.2
  · have := rows (C := C) (S := S) Φ p ε
    rw [if_neg h, if_neg h, mul_zero, sub_eq_zero] at this
    rw [Fx, this]
    simp only [Fx, M, Finset.sum_div, mul_div_assoc]

include hB
/-- **The system is regular for `0 ≤ ε ≤ 1`.** -/
theorem Q_ne {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε ≤ 1) : (Qp C S).eval ε ≠ 0 := by
  intro hd
  have hd' : ((sys C S).map (eval ε)).det = 0 := by
    have := (RingHom.map_det (evalRingHom ε) (sys C S)).symm
    rw [coe_evalRingHom, ← Qp, hd] at this; exact this
  obtain ⟨v, v0, hv⟩ := Matrix.exists_mulVec_eq_zero_iff.2 hd'
  have row : ∀ p, v p - (if S p.1 ∧ S p.2 then 0 else M C ε v p) = 0 := by
    intro p
    have e := sys_mulVec (C := C) (S := S) (fun q => Polynomial.C (v q)) p ε
    simp only [eval_C] at e
    rw [← e]
    have := congrFun hv p
    rw [Matrix.mulVec, dotProduct, Pi.zero_apply] at this
    rw [Matrix.mulVec, dotProduct, eval_finsetSum, ← this]
    exact Finset.sum_congr rfl fun q _ => by rw [eval_mul, eval_C]; rfl
  have zs : ∀ p : A × A, S p.1 → S p.2 → v p = 0 := fun p a b => by have := row p; rwa [if_pos ⟨a, b⟩, sub_zero] at this
  have harm : M C ε v = v := by
    funext p
    by_cases h : S p.1 ∧ S p.2
    · exact M_settled hS h.1 h.2
    · have := row p; rw [if_neg h] at this; linarith
  refine v0 (funext fun p => ?_)
  have := kill h0 h1 hB zs p
  simp only [Function.iterate_fixed harm] at this
  exact tendsto_nhds_unique tendsto_const_nhds this

theorem Fx_lim {Φ : A × A → ℝ} {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε ≤ 1) (p : A × A) :
    Tendsto (fun n => (M C ε)^[n] Φ p) atTop (𝓝 (Fx (C := C) (S := S) Φ ε p)) :=
  conv h0 h1 hB (Fx_harm hS (Q_ne hS hB h0 h1)) (fun p a b => (Fx_settled (Q_ne hS hB h0 h1) a b).symm) p
/-- Any harmonic function with the right values at settled pairs is the solution. -/
theorem Fx_eq {Φ : A × A → ℝ} {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε ≤ 1) {y : A × A → ℝ} (hy : M C ε y = y) (h : ∀ p : A × A, S p.1 → S p.2 → y p = Φ p) :
    Fx (C := C) (S := S) Φ ε = y :=
  uniq h0 h1 hB (Fx_harm hS (Q_ne hS hB h0 h1)) hy fun p a b => by rw [Fx_settled (Q_ne hS hB h0 h1) a b, h p a b]

/-! ### The derivative at `0` -/

omit hS hB in
theorem M_zero (φ : A × A → ℝ) (p : A × A) : M C 0 φ p = ∑ d : Dg, φ (C p.1 d, C p.2 d) / 4 := by
  rw [M]
  refine Finset.sum_congr rfl fun d _ => ?_
  rw [Finset.sum_eq_single d]
  · simp [om]; ring
  · intro d' _ h
    have : om 0 d.1 d'.1 * om 0 d.2 d'.2 = 0 := by
      by_cases h1 : d.1 = d'.1
      · by_cases h2 : d.2 = d'.2
        · exact absurd (Prod.ext h1 h2).symm h
        · simp [om, h2]
      · simp [om, h1]
    rw [this]; ring
  · intro h; exact absurd (Finset.mem_univ _) h
omit hS hB in
theorem diag {Φ : A × A → ℝ} (h : ∀ a, Φ (a, a) = 0) (n : ℕ) (a : A) : (M C 0)^[n] Φ (a, a) = 0 := by
  induction n generalizing a with
  | zero => exact h a
  | succ n ih => rw [Function.iterate_succ_apply', M_zero]; simp [ih]

def fl (d : Dg) (i : Fin 2) : Dg := if i = 0 then (d.1 + 1, d.2) else (d.1, d.2 + 1)
/-- The chance that the outcome changes if the column digit (`i = 0`) or the row digit (`i = 1`) of the next level is flipped. -/
noncomputable def cost (C : A → Dg → A) (g : A × A → ℝ) (i : Fin 2) (a : A) : ℝ := ∑ d : Dg, g (C a d, C a (fl d i)) / 4

theorem Fx_diag {Φ : A × A → ℝ} (hΦ : ∀ a, Φ (a, a) = 0) (a : A) : Fx (C := C) (S := S) Φ 0 (a, a) = 0 :=
  tendsto_nhds_unique (Fx_lim hS hB le_rfl zero_le_one (a, a)) (by simp only [diag hΦ]; exact tendsto_const_nhds)

theorem Fx_diff (Φ : A × A → ℝ) (p : A × A) : DifferentiableAt ℝ (fun ε => Fx (C := C) (S := S) Φ ε p) 0 :=
  (Polynomial.differentiable _).differentiableAt.div (Polynomial.differentiable _).differentiableAt (Q_ne hS hB le_rfl zero_le_one)

omit hS hB in
theorem om_deriv (s t : Fin 2) : HasDerivAt (fun ε => om ε s t) (if s = t then -1 else 1) 0 := by
  by_cases h : s = t
  · simp only [om, if_pos h]; simpa using (hasDerivAt_id (0 : ℝ)).const_sub 1
  · simp only [om, if_neg h]; exact hasDerivAt_id 0

/-- The derivative at `0` at the pairs `(a,a)` satisfies the system of the total influence. -/
theorem deriv_row {Φ : A × A → ℝ} (hΦ : ∀ a, Φ (a, a) = 0) (a : A) (ha : ¬ S a) :
    deriv (fun ε => Fx (C := C) (S := S) Φ ε (a, a)) 0 = ∑ d : Dg, deriv (fun ε => Fx (C := C) (S := S) Φ ε (C a d, C a d)) 0 / 4
      + cost C (Fx (C := C) (S := S) Φ 0) 0 a + cost C (Fx (C := C) (S := S) Φ 0) 1 a := by
  have q0 := Q_ne hS hB le_rfl zero_le_one
  have near : ∀ᶠ ε in 𝓝 (0 : ℝ), (Qp C S).eval ε ≠ 0 := (Polynomial.continuous _).continuousAt.eventually_ne q0
  have ev : (fun ε => Fx (C := C) (S := S) Φ ε (a, a)) =ᶠ[𝓝 0] fun ε => M C ε (Fx (C := C) (S := S) Φ ε) (a, a) :=
    near.mono fun ε h => (congrFun (Fx_harm hS h) (a, a)).symm
  rw [ev.deriv_eq]
  have hd : HasDerivAt (fun ε => M C ε (Fx (C := C) (S := S) Φ ε) (a, a)) (∑ d : Dg, ∑ d' : Dg,
      (((if d.1 = d'.1 then (-1 : ℝ) else 1) * om 0 d.2 d'.2 + om 0 d.1 d'.1 * (if d.2 = d'.2 then (-1 : ℝ) else 1)) / 4 * Fx (C := C) (S := S) Φ 0 (C a d, C a d')
        + om 0 d.1 d'.1 * om 0 d.2 d'.2 / 4 * deriv (fun ε => Fx (C := C) (S := S) Φ ε (C a d, C a d')) 0)) 0 := by
    simp only [M]
    refine HasDerivAt.fun_sum fun d _ => HasDerivAt.fun_sum fun d' _ => ?_
    exact (((om_deriv _ _).mul (om_deriv _ _)).div_const 4).mul (Fx_diff hS hB Φ _).hasDerivAt
  rw [hd.deriv]
  have z := fun b => Fx_diag (C := C) (S := S) hS hB hΦ b
  simp only [cost, fl, Fintype.sum_prod_type, Fin.sum_univ_two, om, z]
  norm_num
  ring

/-- Two functions that satisfy the same system along one point are equal. -/
theorem uniq_one {x y f : A → ℝ} (hx : ∀ a, ¬ S a → x a = B C x a + f a) (hy : ∀ a, ¬ S a → y a = B C y a + f a) (h : ∀ a, S a → x a = y a) : x = y := by
  have harm : M C 0 (fun p => x p.1 - y p.1) = fun p => x p.1 - y p.1 := by
    have := M_fst (C := C) (ε := 0) (fun a => x a - y a)
    rw [this]; funext p
    by_cases hp : S p.1
    · exact B_settled hS hp
    · rw [hx _ hp, hy _ hp]; simp only [B, sub_div, Finset.sum_sub_distrib]; ring
  funext a
  have := kill (φ := fun p => x p.1 - y p.1) le_rfl zero_le_one hB (fun p a _ => by rw [h _ a, sub_self]) (a, a)
  simp only [Function.iterate_fixed harm] at this
  have := tendsto_nhds_unique tendsto_const_nhds this
  linarith

theorem deriv_eq {Φ : A × A → ℝ} (hΦ : ∀ a, Φ (a, a) = 0) {I : A → ℝ} (hI : ∀ a, ¬ S a → I a = B C I a + (cost C (Fx (C := C) (S := S) Φ 0) 0 a
    + cost C (Fx (C := C) (S := S) Φ 0) 1 a)) (h0 : ∀ a, S a → I a = 0) (a : A) : HasDerivAt (fun ε => Fx (C := C) (S := S) Φ ε (a, a)) (I a) 0 := by
  have e : (fun a => deriv (fun ε => Fx (C := C) (S := S) Φ ε (a, a)) 0) = I := by
    refine uniq_one hS hB (f := fun a => cost C (Fx (C := C) (S := S) Φ 0) 0 a + cost C (Fx (C := C) (S := S) Φ 0) 1 a) (fun a ha => ?_) hI fun a ha => ?_
    · rw [deriv_row hS hB hΦ a ha, B]; ring
    · rw [h0 a ha]
      have q0 := Q_ne hS hB le_rfl zero_le_one
      have ev : (fun ε => Fx (C := C) (S := S) Φ ε (a, a)) =ᶠ[𝓝 0] fun _ => (0 : ℝ) :=
        ((Polynomial.continuous _).continuousAt.eventually_ne q0).mono fun ε h => (Fx_settled h ha ha).trans (hΦ a)
      rw [ev.deriv_eq]; exact deriv_const _ _
  have := (Fx_diff (C := C) (S := S) hS hB Φ (a, a)).hasDerivAt
  rwa [show deriv (fun ε => Fx (C := C) (S := S) Φ ε (a, a)) 0 = I a from congrFun e a] at this

/-! ### Single flips -/

/-- The chance for the digit number `i`: two digits for each level, first the column. -/
noncomputable def infl (C : A → Dg → A) (g : A × A → ℝ) (a : A) (i : ℕ) : ℝ := (B C)^[i / 2] (cost C g (if i % 2 = 0 then 0 else 1)) a

theorem infl_sum {g : A × A → ℝ} (hg : ∀ p, 0 ≤ g p) {I : A → ℝ} (hI : ∀ a, ¬ S a → I a = B C I a + (cost C g 0 a + cost C g 1 a)) (h0 : ∀ a, S a → I a = 0)
    (hg0 : ∀ a, g (a, a) = 0) (a : A) : HasSum (infl C g a) (I a) := by
  have hI' : ∀ a, I a = B C I a + (cost C g 0 a + cost C g 1 a) := by
    intro a
    by_cases h : S a
    · rw [B_settled hS h, cost, cost]; simp [hS a h, hg0]
    · exact hI a h
  have part : ∀ n a, I a = (B C)^[n] I a + ∑ k ∈ range n, ((B C)^[k] (cost C g 0) a + (B C)^[k] (cost C g 1) a) := by
    intro n
    induction n with
    | zero => intro a; simp
    | succ n ih =>
      intro a
      rw [Finset.sum_range_succ, ih a]
      have : (B C)^[n] I a = (B C)^[n + 1] I a + ((B C)^[n] (cost C g 0) a + (B C)^[n] (cost C g 1) a) := by
        conv_lhs => rw [show I = fun a => B C I a + (cost C g 0 a + cost C g 1 a) from funext hI']
        rw [B_iter_add, B_iter_add, Function.iterate_succ_apply]
      rw [this]; ring
  have cn : ∀ i a, 0 ≤ cost C g i a := fun i a => Finset.sum_nonneg fun d _ => div_nonneg (hg _) (by norm_num)
  have bn : ∀ i n a, 0 ≤ (B C)^[n] (cost C g i) a := fun i n a => by
    have := B_iter_mono C (φ := fun _ => 0) (cn i) n a; rwa [B_iter_const] at this
  have lim : Tendsto (fun n => (B C)^[n] I a) atTop (𝓝 0) := by
    have := kill (φ := fun p => I p.1 + (fun _ => (0 : ℝ)) p.2) le_rfl zero_le_one hB (fun p h _ => by simp [h0 _ h]) (a, a)
    have e : ∀ n, (M C 0)^[n] (fun p : A × A => I p.1) = fun p => (B C)^[n] I p.1 := by
      intro n; generalize I = J
      induction n generalizing J with
      | zero => rfl
      | succ n ih => rw [Function.iterate_succ_apply, M_fst, ih, Function.iterate_succ_apply]
    simp only [add_zero, e] at this; exact this
  have s : HasSum (fun k => (B C)^[k] (cost C g 0) a + (B C)^[k] (cost C g 1) a) (I a) := by
    rw [hasSum_iff_tendsto_nat_of_nonneg fun k => add_nonneg (bn 0 k a) (bn 1 k a)]
    have := lim.const_sub (I a)
    rw [sub_zero] at this
    exact this.congr fun n => by have := part n a; linarith
  have s0 : Summable fun k => (B C)^[k] (cost C g 0) a := Summable.of_nonneg_of_le (bn 0 · a) (fun k => le_add_of_nonneg_right (bn 1 k a)) s.summable
  have s1 : Summable fun k => (B C)^[k] (cost C g 1) a := Summable.of_nonneg_of_le (bn 1 · a) (fun k => le_add_of_nonneg_left (bn 0 k a)) s.summable
  have tot := s.unique (s0.hasSum.add s1.hasSum)
  rw [tot]
  refine HasSum.even_add_odd ?_ ?_
  · have : (fun k => infl C g a (2 * k)) = fun k => (B C)^[k] (cost C g 0) a := by
      funext k; rw [infl, if_pos (by omega), show 2 * k / 2 = k by omega]
    rw [this]; exact s0.hasSum
  · have : (fun k => infl C g a (2 * k + 1)) = fun k => (B C)^[k] (cost C g 1) a := by
      funext k; rw [infl, if_neg (by omega), show (2 * k + 1) / 2 = k by omega]
    rw [this]; exact s1.hasSum
end main
end Frag
