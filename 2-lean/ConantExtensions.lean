/-!
# Algebraic Extensions for the Conant Gasket (Lean 4.15, Core Library Only)

Written by Google's AI Co-Scientist. Repaired by Claude on 31 December 2026 until Lean 4.15.0 accepted it:
proofs were changed, statements were not.  Run: lean ConantExtensions.lean  (about a minute)

Formalizes the finite-state, binomial-transfer, and combinatorial-bijection cores of
the open-question resolutions extending `Conant.lean` (zero Mathlib, zero `sorry`):

  1. **Unique linear `D_2` intertwiner group on `F_2^6` (`State6`):**
     Algebraic linearity of `step6`, involutivity and intertwining of `sigmaX`,
     `sigmaY`, `sigmaXY`, absence of nonzero constant fixed shifts, and full
     uniqueness of all four linear `(de, df)`-intertwiners (`id`, `sigmaX`,
     `sigmaY`, `sigmaXY`) via a 6-word cyclic basis from `eP`.
  2. **Edge-invariant defect orbits on `State6`:**
     Closure and completeness classifications on `State6`:
     - Under `{M_{1,0}, M_{1,1}}` (vertical edge), `zero6` is the only fixed point,
       and `O_V = {cV0, cV1}` is both the unique maximal invariant subset of
       `{s | s.P = true}` (already forced at depth 2) and the unique reset-2 orbit.
     - Under `{M_{0,1}, M_{1,1}}` (horizontal edge), `cH` is the unique nonzero
       fixed point, and `O_{H,1}` together with its `cH`-shift `O_{H,2}` are the
       only two reset-2 orbits.
     (The geometric correspondence between these `State6` orbits and McIlroy's
     patches / Trains A, B, C is verified on `G_7` in `verify_extensions.py` and
     proved in `conant_gasket_complete.tex`; it is not yet linked to `Conant.pic`.)
  3. **General-`b` binomial transfer matrix (`cCoeff`, `M_entry`) and Fate-Law split
     (Open Question 2):**
     Defines the general-`b` transfer coefficients `c_u(j, s, d)` and matrix entries
     `M_entry b e f row col` directly from the binomial sums, and defines the 18-bit
     mod-2 transition `step18 b e f` from `M_entry`:
     - Proves `step18_b2_proj6`: `step18 2` projects identically onto `step6`.
     - Proves `step18_b2_bubble_to_prime` and `step18_b2_derives_stepBubble3`:
       for `b = 2`, every 2-colour bubble maps in one step into `G'` (all 6 tally
       bits and all 4 order-2 `R`-bits vanish), and on `G'` the `(P21, P12, P22)`
       projection of `step18 2` equals `stepBubble3`, so `psi3 = P22 ^ P21 ^ P12`
       is strictly conserved along every finite path inside `G'`.
     - Proves constructively from the actual blank page `blank18` for `b = 6`:
       path `[(2,1), (1,1)]` reaches a genuine 2-colour bubble `b6_bub`; its
       `(1,0)` child `b6_gp` lies in `G'` and flips `psi3` at child `(2,0)`;
       and two descendants inside `b6_bub` reach the global fixed points `zero18`
       (`z = P22 = false` on all descendants forever) and `eP22` (`z = P22 = true`
       on all descendants forever, proved fixed for all `b % 4 = 2` and all `e, f`).
  4. **Exact deficit valuation, Theorem 3 tight-image rule, and `Phi_K` invariance
     (Open Question 4):**
     Directly from `cCoeff` and `M_entry`:
     - Proves `2^(2m - M) ∣ coeffPow b m M`, `2^(2u - j) ∣ cCoeff b j 0 d u`,
       `2^(2u - j - 1) ∣ cCoeff b j 1 d u`, and exact odd parities of the tight
       coefficients (`cCoeff b j 0 d j = b^j`, `cCoeff b 2 0 d 1 % 2 = 1`) for
       `b % 4 = 2`.
     - Proves Lemma `deficit_val`: `2^(deficit col - deficit row) ∣ M_entry b e f row col`
       for all even `b`, all `e, f`, and all generators `row, col`.
     - Proves `rescaledBit_R_eq_false` (every `R`-row with `deficit ≥ 1` vanishes
       mod 2 on `K_K`) and `rescaledBit_P_tight` (Theorem 3's exact 4-branch
       tight-image parity rule for all `a ≥ 2, c ≥ 2` and `b % 4 = 2`).
     - Proves the `phiPreimage` bijection, deficit monotonicity, and full invariance
       `phiK_invariant`: `(Phi_K · M̃_{e,f})(col) = Phi_K(col)` for all `b % 4 = 2`,
       all `K`, all `e, f`, and all `col` with `deficit col < K`.
     (Note: the derivation of `M_entry` from the raw grid recurrence `pic` is proved
     in `conant_gasket_complete.tex` Section 2 and not yet connected to `Conant.pic`;
     uniqueness `dim(Fix) = 1` of `Phi_K` is proved in `conant_gasket_complete.tex`
     Theorem `phi_k_unique` and checked at `K = 16` in `verify_extensions.py`.)

NOTE: Authored for `leanprover/lean4:v4.15.0` (core library only, no Mathlib),
matching `lean-for-cosci/ours/lean-toolchain`. Not yet compiled in this sandbox
(no `lean` binary installed here); run `lean ConantExtensions.lean` locally to
machine-check.
-/

namespace ConantExtensions

/-- `omega`, after reducing projections of explicit structures. -/
macro "omg" : tactic => `(tactic| first | omega | (dsimp only at *; omega))


/-! ## 0. Elementary Boolean and Nat helpers (core library only) -/

theorem xor_comm (a b : Bool) : xor a b = xor b a := by
  cases a <;> cases b <;> rfl

theorem xor_assoc (a b c : Bool) : xor (xor a b) c = xor a (xor b c) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem xor_self (a : Bool) : xor a a = false := by
  cases a <;> rfl

theorem xor_false_left (a : Bool) : xor false a = a := by
  cases a <;> rfl

theorem xor_false_right (a : Bool) : xor a false = a := by
  cases a <;> rfl

theorem xor_true_left (a : Bool) : xor true a = !a := by
  cases a <;> rfl

theorem and_xor_distrib (c a b : Bool) : (c && xor a b) = xor (c && a) (c && b) := by
  cases c <;> cases a <;> cases b <;> rfl

theorem xor4 (a b c d : Bool) : xor (xor a b) (xor c d) = xor (xor a c) (xor b d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem xor_eq_lin {x1 y1 x2 y2 z1 z2 : Bool}
    (h1 : x1 = xor y1 z1) (h2 : x2 = xor y2 z2) :
    xor x1 x2 = xor (xor y1 y2) (xor z1 z2) := by
  rw [h1, h2, xor4]

theorem and_eq_lin (c : Bool) {x y z : Bool} (h : x = xor y z) :
    (c && x) = xor (c && y) (c && z) := by
  rw [h, and_xor_distrib]

theorem dvd_zero_nat (a : Nat) : a ∣ 0 := ⟨0, (Nat.mul_zero a).symm⟩

theorem one_dvd_nat (a : Nat) : 1 ∣ a := ⟨a, (Nat.one_mul a).symm⟩

theorem dvd_refl_nat (a : Nat) : a ∣ a := ⟨1, (Nat.mul_one a).symm⟩

theorem dvd_trans_nat {a b c : Nat} (h1 : a ∣ b) (h2 : b ∣ c) : a ∣ c := by
  rcases h1 with ⟨k1, rfl⟩
  rcases h2 with ⟨k2, rfl⟩
  exact ⟨k1 * k2, Nat.mul_assoc a k1 k2⟩

theorem dvd_add_nat {a b c : Nat} (h1 : a ∣ b) (h2 : a ∣ c) : a ∣ b + c := by
  rcases h1 with ⟨k1, rfl⟩
  rcases h2 with ⟨k2, rfl⟩
  exact ⟨k1 + k2, (Nat.mul_add a k1 k2).symm⟩

theorem dvd_mul_left_nat {a b : Nat} (c : Nat) (h : a ∣ b) : a ∣ c * b := by
  rcases h with ⟨k, rfl⟩
  refine ⟨c * k, ?_⟩
  rw [Nat.mul_comm c (a * k), Nat.mul_assoc, Nat.mul_comm k c]

theorem dvd_mul_right_nat {a b : Nat} (c : Nat) (h : a ∣ b) : a ∣ b * c := by
  rcases h with ⟨k, rfl⟩
  exact ⟨k * c, Nat.mul_assoc a k c⟩

theorem mul_dvd_mul_nat {a b c d : Nat} (h1 : a ∣ b) (h2 : c ∣ d) : a * c ∣ b * d := by
  rcases h1 with ⟨k1, rfl⟩
  rcases h2 with ⟨k2, rfl⟩
  refine ⟨k1 * k2, ?_⟩
  rw [Nat.mul_assoc a k1 (c * k2), ← Nat.mul_assoc k1 c k2,
      Nat.mul_comm k1 c, Nat.mul_assoc c k1 k2, ← Nat.mul_assoc a c (k1 * k2)]

theorem pow2_dvd_pow2 {a b : Nat} (h : a ≤ b) : 2 ^ a ∣ 2 ^ b := by
  have heq : b = a + (b - a) := by omega
  rw [heq, Nat.pow_add]
  exact ⟨2 ^ (b - a), rfl⟩

theorem false_and_left (a : Bool) : (false && a) = false := rfl
theorem true_and_left (a : Bool) : (true && a) = a := rfl
theorem and_false_right (a : Bool) : (a && false) = false := by cases a <;> rfl
theorem and_true_right (a : Bool) : (a && true) = a := by cases a <;> rfl

theorem two_pow_pos (s : Nat) : 0 < 2 ^ s := by
  induction s with
  | zero => exact Nat.zero_lt_one
  | succ s ih => rw [Nat.pow_succ]; omega

theorem mul_le_mul_left_nat (p : Nat) {a b : Nat} (h : a ≤ b) : p * a ≤ p * b := by
  induction p with
  | zero => simp only [Nat.zero_mul]; exact Nat.le_refl 0
  | succ p ih => rw [Nat.add_mul, Nat.add_mul, Nat.one_mul, Nat.one_mul]; omega

theorem div_one_nat (n : Nat) : n / 1 = n := by omega

theorem mul_div_cancel_pow2 (s q : Nat) : (2 ^ s * q) / 2 ^ s = q := by
  exact Nat.mul_div_cancel_left q (two_pow_pos s)

theorem div_pow2_mod2_zero {s v : Nat} (h : 2 ^ (s + 1) ∣ v) : (v / 2 ^ s) % 2 = 0 := by
  rcases h with ⟨k, rfl⟩
  rw [Nat.pow_succ, Nat.mul_assoc, mul_div_cancel_pow2]
  omega

theorem mul_odd {a b : Nat} (ha : a % 2 = 1) (hb : b % 2 = 1) : (a * b) % 2 = 1 := by
  have ea : a = 2 * (a / 2) + 1 := by omega
  have eb : b = 2 * (b / 2) + 1 := by omega
  rw [ea, eb, Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.one_mul, Nat.mul_one,
      Nat.mul_assoc 2 (a / 2)]
  omega

theorem pow_odd {a : Nat} (ha : a % 2 = 1) (n : Nat) : (a ^ n) % 2 = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Nat.pow_succ]; exact mul_odd ih ha

theorem mul_pow2_eq {x y n : Nat} : (x * y) ^ n = x ^ n * y ^ n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Nat.pow_succ, ih, Nat.pow_succ, Nat.pow_succ,
        Nat.mul_assoc (x ^ n) (y ^ n) (x * y),
        ← Nat.mul_assoc (y ^ n) x y, Nat.mul_comm (y ^ n) x,
        Nat.mul_assoc x (y ^ n) y, ← Nat.mul_assoc (x ^ n) x (y ^ n * y)]

theorem mul_rearrange (B P1 qx P2 qy : Nat) :
    B * (P1 * qx) * (P2 * qy) = (P1 * P2) * (B * (qx * qy)) := by
  rw [Nat.mul_assoc B, Nat.mul_assoc P1 qx (P2 * qy),
      ← Nat.mul_assoc qx P2 qy, Nat.mul_comm qx P2, Nat.mul_assoc P2 qx qy,
      ← Nat.mul_assoc P1 P2 (qx * qy), ← Nat.mul_assoc B,
      Nat.mul_comm B (P1 * P2), Nat.mul_assoc]

theorem dec_true {p : Prop} [h : Decidable p] (hp : p) : decide p = true := by
  cases h with
  | isFalse hnp => exact absurd hp hnp
  | isTrue _ => rfl

theorem dec_false {p : Prop} [h : Decidable p] (hnp : ¬ p) : decide p = false := by
  cases h with
  | isFalse _ => rfl
  | isTrue hp => exact absurd hp hnp

theorem of_dec_true {p : Prop} [h : Decidable p] (hd : decide p = true) : p := by
  cases h with
  | isFalse _ => cases hd
  | isTrue hp => exact hp

theorem bool_and_eq_true_left {a b : Bool} (h : (a && b) = true) : a = true := by
  cases a <;> cases b <;> first | rfl | cases h

theorem bool_and_eq_true_right {a b : Bool} (h : (a && b) = true) : b = true := by
  cases a <;> cases b <;> first | rfl | cases h

/-! ## 1. The 6-bit Conant transfer system and unique linear `D_2` intertwiners -/

/-- Six-bit strict-sum tally `s = (P, R, XP, YP, YR, XYP)` over `F_2`. -/
structure State6 where
  P   : Bool
  R   : Bool
  XP  : Bool
  YP  : Bool
  YR  : Bool
  XYP : Bool
  deriving DecidableEq, Repr

theorem State6.mk_eq {a1 a2 a3 a4 a5 a6 b1 b2 b3 b4 b5 b6 : Bool}
    (h1 : a1 = b1) (h2 : a2 = b2) (h3 : a3 = b3)
    (h4 : a4 = b4) (h5 : a5 = b5) (h6 : a6 = b6) :
    State6.mk a1 a2 a3 a4 a5 a6 = State6.mk b1 b2 b3 b4 b5 b6 := by
  subst h1; subst h2; subst h3; subst h4; subst h5; subst h6; rfl

def zero6 : State6 := ⟨false, false, false, false, false, false⟩

/-- Pointwise XOR on `State6`. -/
def add6 (a b : State6) : State6 :=
  ⟨xor a.P b.P, xor a.R b.R, xor a.XP b.XP, xor a.YP b.YP, xor a.YR b.YR, xor a.XYP b.XYP⟩

def scale6 (c : Bool) (s : State6) : State6 :=
  if c then s else zero6

theorem add6_self (a : State6) : add6 a a = zero6 := by
  cases a; exact State6.mk_eq (xor_self _) (xor_self _) (xor_self _) (xor_self _) (xor_self _) (xor_self _)

theorem add6_zero_left (a : State6) : add6 zero6 a = a := by
  cases a; exact State6.mk_eq (xor_false_left _) (xor_false_left _) (xor_false_left _)
    (xor_false_left _) (xor_false_left _) (xor_false_left _)

theorem add6_zero_right (a : State6) : add6 a zero6 = a := by
  cases a; exact State6.mk_eq (xor_false_right _) (xor_false_right _) (xor_false_right _)
    (xor_false_right _) (xor_false_right _) (xor_false_right _)

def step6_T (e : Bool) (s : State6) : Bool := xor (xor s.R s.XP) (e && s.P)
def step6_S (e : Bool) (s : State6) : Bool := xor (xor s.YR s.XYP) (e && s.YP)

/-- Linear child transfer map `M_{e,f}` for `b = m = 2` (eq. (2) of the monograph). -/
def step6 (e f : Bool) (s : State6) : State6 :=
  ⟨xor (xor s.P (step6_S e s)) (f && step6_T e s),
   step6_T e s,
   xor (xor s.XYP (f && s.XP))
       (e && xor (xor (xor s.P s.YR) s.XYP) (f && xor s.R s.XP)),
   xor (step6_S e s) (f && xor s.P (step6_S e s)),
   f && step6_T e s,
   xor ((!f) && s.XYP)
       (e && xor (xor s.YR s.XYP) (f && xor (xor s.P s.YR) s.XYP))⟩

/-- Algebraic proof of linearity of `step6` (zero case explosion). -/
theorem step6_linear (e f : Bool) (a b : State6) :
    step6 e f (add6 a b) = add6 (step6 e f a) (step6 e f b) := by
  have hT : step6_T e (add6 a b) = xor (step6_T e a) (step6_T e b) :=
    xor_eq_lin (xor_eq_lin rfl rfl) (and_eq_lin e rfl)
  have hS : step6_S e (add6 a b) = xor (step6_S e a) (step6_S e b) :=
    xor_eq_lin (xor_eq_lin rfl rfl) (and_eq_lin e rfl)
  unfold step6 add6
  refine State6.mk_eq ?_ hT ?_ ?_ ?_ ?_
  · exact xor_eq_lin (xor_eq_lin rfl hS) (and_eq_lin f hT)
  · exact xor_eq_lin (xor_eq_lin rfl (and_eq_lin f rfl))
      (and_eq_lin e (xor_eq_lin (xor_eq_lin (xor_eq_lin rfl rfl) rfl)
                                (and_eq_lin f (xor_eq_lin rfl rfl))))
  · exact xor_eq_lin hS (and_eq_lin f (xor_eq_lin rfl hS))
  · exact and_eq_lin f hT
  · exact xor_eq_lin (and_eq_lin (!f) rfl)
      (and_eq_lin e (xor_eq_lin (xor_eq_lin rfl rfl)
                                (and_eq_lin f (xor_eq_lin (xor_eq_lin rfl rfl) rfl))))

/-- The three non-identity linear `D_2` intertwiners on `F_2^6`. -/
def sigmaX (s : State6) : State6 :=
  ⟨s.P, s.R, xor s.XP s.P, s.YP, s.YR, xor s.XYP s.YP⟩

def sigmaY (s : State6) : State6 :=
  ⟨s.P, s.R, s.XP, xor s.YP s.P, xor s.YR s.R, xor s.XYP s.XP⟩

def sigmaXY (s : State6) : State6 :=
  ⟨s.P, s.R, xor s.XP s.P, xor s.YP s.P, xor s.YR s.R,
   xor (xor (xor s.XYP s.XP) s.YP) s.P⟩

theorem sigmaX_invol (s : State6) : sigmaX (sigmaX s) = s := by
  cases s with | mk a1 a2 a3 a4 a5 a6 =>
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> rfl

theorem sigmaY_invol (s : State6) : sigmaY (sigmaY s) = s := by
  cases s with | mk a1 a2 a3 a4 a5 a6 =>
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> rfl

theorem sigmaXY_comp (s : State6) : sigmaX (sigmaY s) = sigmaXY s := by
  cases s with | mk a1 a2 a3 a4 a5 a6 =>
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> rfl

theorem sigmaX_intertwines (e f : Bool) (s : State6) :
    step6 (!e) f (sigmaX s) = sigmaX (step6 e f s) := by
  cases e <;> cases f <;>
    cases s with | mk a1 a2 a3 a4 a5 a6 =>
    cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> rfl

theorem sigmaY_intertwines (e f : Bool) (s : State6) :
    step6 e (!f) (sigmaY s) = sigmaY (step6 e f s) := by
  cases e <;> cases f <;>
    cases s with | mk a1 a2 a3 a4 a5 a6 =>
    cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> rfl

theorem sigmaXY_intertwines (e f : Bool) (s : State6) :
    step6 (!e) (!f) (sigmaXY s) = sigmaXY (step6 e f s) := by
  cases e <;> cases f <;>
    cases s with | mk a1 a2 a3 a4 a5 a6 =>
    cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> rfl

/-- No nonzero fixed point under all four `step6 e f` maps (no nontrivial constant shift). -/
theorem no_nonzero_fixed_shift (s : State6)
    (h00 : step6 false false s = s) (h01 : step6 false true s = s)
    (h10 : step6 true false s = s)  (h11 : step6 true true s = s) :
    s = zero6 := by
  revert h00 h01 h10 h11
  cases s with | mk a1 a2 a3 a4 a5 a6 =>
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> decide

/-! ### Uniqueness of all four linear `D_2` intertwiners via the cyclic basis from `eP` -/

def eP   : State6 := ⟨true,  false, false, false, false, false⟩
def eR   : State6 := ⟨false, true,  false, false, false, false⟩
def eXP  : State6 := ⟨false, false, true,  false, false, false⟩
def eYP  : State6 := ⟨false, false, false, true,  false, false⟩
def eYR  : State6 := ⟨false, false, false, false, true,  false⟩
def eXYP : State6 := ⟨false, false, false, false, false, true⟩

def IsLinear6 (L : State6 → State6) : Prop :=
  ∀ a b, L (add6 a b) = add6 (L a) (L b)

def IsIntertwiner (de df : Bool) (L : State6 → State6) : Prop :=
  IsLinear6 L ∧ ∀ e f s, step6 (xor e de) (xor f df) (L s) = L (step6 e f s)

theorem linear6_zero {L : State6 → State6} (hL : IsLinear6 L) : L zero6 = zero6 := by
  have h := hL zero6 zero6
  rw [add6_zero_left, add6_self] at h
  exact h

theorem linear6_scale {L : State6 → State6} (hL : IsLinear6 L) (c : Bool) (s : State6) :
    L (scale6 c s) = scale6 c (L s) := by
  cases c
  · exact linear6_zero hL
  · rfl

theorem state6_basis_decomp (s : State6) :
    s = add6 (add6 (add6 (scale6 s.P eP) (scale6 s.R eR))
                   (add6 (scale6 s.XP eXP) (scale6 s.YP eYP)))
             (add6 (scale6 s.YR eYR) (scale6 s.XYP eXYP)) := by
  cases s with | mk a1 a2 a3 a4 a5 a6 =>
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> rfl

/-- The six cyclic basis images of `u` under words `(), (0,1), (1,0), (1,1), (1,0)(0,1), (1,1)(0,0)`
    shifted by `(de, df)`. -/
def wImg (de df : Bool) (u : State6) : Nat → State6
  | 0 => u
  | 1 => step6 (xor false de) (xor true  df) u
  | 2 => step6 (xor true  de) (xor false df) u
  | 3 => step6 (xor true  de) (xor true  df) u
  | 4 => step6 (xor false de) (xor true  df) (step6 (xor true de) (xor false df) u)
  | _ => step6 (xor false de) (xor false df) (step6 (xor true de) (xor true  df) u)

theorem eR_cyclic :
    eR = add6 (add6 (add6 (wImg false false eP 0) (wImg false false eP 1))
                    (wImg false false eP 2)) (wImg false false eP 4) := by decide

theorem eXP_cyclic :
    eXP = add6 (wImg false false eP 1) (wImg false false eP 4) := by decide

theorem eYP_cyclic :
    eYP = add6 (wImg false false eP 0) (wImg false false eP 1) := by decide

theorem eYR_cyclic :
    eYR = add6 (add6 (add6 (wImg false false eP 2) (wImg false false eP 3))
                     (wImg false false eP 4)) (wImg false false eP 5) := by decide

theorem eXYP_cyclic :
    eXYP = add6 (add6 (wImg false false eP 1) (wImg false false eP 4))
                (wImg false false eP 5) := by decide

/-- Reconstruction of any `(de, df)`-intertwiner solely from its image `u = L eP`. -/
def intertwinerFrom (de df : Bool) (u s : State6) : State6 :=
  let uP   := wImg de df u 0
  let uR   := add6 (add6 (add6 (wImg de df u 0) (wImg de df u 1)) (wImg de df u 2)) (wImg de df u 4)
  let uXP  := add6 (wImg de df u 1) (wImg de df u 4)
  let uYP  := add6 (wImg de df u 0) (wImg de df u 1)
  let uYR  := add6 (add6 (add6 (wImg de df u 2) (wImg de df u 3)) (wImg de df u 4)) (wImg de df u 5)
  let uXYP := add6 (add6 (wImg de df u 1) (wImg de df u 4)) (wImg de df u 5)
  add6 (add6 (add6 (scale6 s.P uP) (scale6 s.R uR))
             (add6 (scale6 s.XP uXP) (scale6 s.YP uYP)))
       (add6 (scale6 s.YR uYR) (scale6 s.XYP uXYP))

theorem intertwiner_eq_from {de df : Bool} {L : State6 → State6}
    (hL : IsIntertwiner de df L) (s : State6) :
    L s = intertwinerFrom de df (L eP) s := by
  rcases hL with ⟨hlin, hint⟩
  have hw0 : L (wImg false false eP 0) = wImg de df (L eP) 0 := rfl
  have hw1 : L (wImg false false eP 1) = wImg de df (L eP) 1 := by
    change L (step6 false true eP) = step6 (xor false de) (xor true df) (L eP)
    exact (hint false true eP).symm
  have hw2 : L (wImg false false eP 2) = wImg de df (L eP) 2 := by
    change L (step6 true false eP) = step6 (xor true de) (xor false df) (L eP)
    exact (hint true false eP).symm
  have hw3 : L (wImg false false eP 3) = wImg de df (L eP) 3 := by
    change L (step6 true true eP) = step6 (xor true de) (xor true df) (L eP)
    exact (hint true true eP).symm
  have hw4 : L (wImg false false eP 4) = wImg de df (L eP) 4 := by
    change L (step6 false true (step6 true false eP)) =
      step6 (xor false de) (xor true df) (step6 (xor true de) (xor false df) (L eP))
    rw [← hint false true, ← hint true false]
  have hw5 : L (wImg false false eP 5) = wImg de df (L eP) 5 := by
    change L (step6 false false (step6 true true eP)) =
      step6 (xor false de) (xor false df) (step6 (xor true de) (xor true df) (L eP))
    rw [← hint false false, ← hint true true]
  have hP   : L eP   = wImg de df (L eP) 0 := rfl
  have hR   : L eR   = add6 (add6 (add6 (wImg de df (L eP) 0) (wImg de df (L eP) 1))
                                  (wImg de df (L eP) 2)) (wImg de df (L eP) 4) := by
    rw [eR_cyclic, hlin, hlin, hlin, hw0, hw1, hw2, hw4]
  have hXP  : L eXP  = add6 (wImg de df (L eP) 1) (wImg de df (L eP) 4) := by
    rw [eXP_cyclic, hlin, hw1, hw4]
  have hYP  : L eYP  = add6 (wImg de df (L eP) 0) (wImg de df (L eP) 1) := by
    rw [eYP_cyclic, hlin, hw0, hw1]
  have hYR  : L eYR  = add6 (add6 (add6 (wImg de df (L eP) 2) (wImg de df (L eP) 3))
                                   (wImg de df (L eP) 4)) (wImg de df (L eP) 5) := by
    rw [eYR_cyclic, hlin, hlin, hlin, hw2, hw3, hw4, hw5]
  have hXYP : L eXYP = add6 (add6 (wImg de df (L eP) 1) (wImg de df (L eP) 4))
                            (wImg de df (L eP) 5) := by
    rw [eXYP_cyclic, hlin, hlin, hw1, hw4, hw5]
  conv =>
    lhs
    rw [state6_basis_decomp s, hlin, hlin, hlin, hlin, hlin,
        linear6_scale hlin, linear6_scale hlin, linear6_scale hlin,
        linear6_scale hlin, linear6_scale hlin, linear6_scale hlin,
        hR, hXP, hYP, hYR, hXYP]
  rfl

def checkPair (de df e f : Bool) (u : State6) : Bool :=
  (step6 (xor e de) (xor f df) (intertwinerFrom de df u eP)   == intertwinerFrom de df u (step6 e f eP))   &&
  (step6 (xor e de) (xor f df) (intertwinerFrom de df u eR)   == intertwinerFrom de df u (step6 e f eR))   &&
  (step6 (xor e de) (xor f df) (intertwinerFrom de df u eXP)  == intertwinerFrom de df u (step6 e f eXP))  &&
  (step6 (xor e de) (xor f df) (intertwinerFrom de df u eYP)  == intertwinerFrom de df u (step6 e f eYP))  &&
  (step6 (xor e de) (xor f df) (intertwinerFrom de df u eYR)  == intertwinerFrom de df u (step6 e f eYR))  &&
  (step6 (xor e de) (xor f df) (intertwinerFrom de df u eXYP) == intertwinerFrom de df u (step6 e f eXYP))

def checkIntertwiner (de df : Bool) (u : State6) : Bool :=
  checkPair de df false false u && checkPair de df false true u &&
  checkPair de df true  false u && checkPair de df true  true u

theorem state6_beq_self (s : State6) : (s == s) = true := by
  cases s with | mk a1 a2 a3 a4 a5 a6 =>
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> rfl

theorem checkIntertwiner_of_intertwiner {de df : Bool} {L : State6 → State6}
    (hL : IsIntertwiner de df L) : checkIntertwiner de df (L eP) = true := by
  have heq : ∀ e f b,
      step6 (xor e de) (xor f df) (intertwinerFrom de df (L eP) b) =
      intertwinerFrom de df (L eP) (step6 e f b) := by
    intro e f b
    rw [← intertwiner_eq_from hL, ← intertwiner_eq_from hL]
    exact hL.2 e f b
  simp only [checkIntertwiner, checkPair, heq, state6_beq_self]
  rfl

theorem valid_u_id : ∀ u : State6,
    checkIntertwiner false false u = true → u = zero6 ∨ u = eP := by
  intro ⟨a1, a2, a3, a4, a5, a6⟩
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> decide

theorem valid_u_X : ∀ u : State6,
    checkIntertwiner true false u = true → u = zero6 ∨ u = sigmaX eP := by
  intro ⟨a1, a2, a3, a4, a5, a6⟩
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> decide

theorem valid_u_Y : ∀ u : State6,
    checkIntertwiner false true u = true → u = zero6 ∨ u = sigmaY eP := by
  intro ⟨a1, a2, a3, a4, a5, a6⟩
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> decide

theorem valid_u_XY : ∀ u : State6,
    checkIntertwiner true true u = true → u = zero6 ∨ u = sigmaXY eP := by
  intro ⟨a1, a2, a3, a4, a5, a6⟩
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> decide

theorem intertwinerFrom_zero (de df : Bool) (s : State6) :
    intertwinerFrom de df zero6 s = zero6 := by
  cases de <;> cases df <;>
    cases s with | mk a1 a2 a3 a4 a5 a6 =>
    cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> rfl

theorem intertwinerFrom_id (s : State6) : intertwinerFrom false false eP s = s := by
  cases s with | mk a1 a2 a3 a4 a5 a6 =>
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> rfl

theorem intertwinerFrom_X (s : State6) : intertwinerFrom true false (sigmaX eP) s = sigmaX s := by
  cases s with | mk a1 a2 a3 a4 a5 a6 =>
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> rfl

theorem intertwinerFrom_Y (s : State6) : intertwinerFrom false true (sigmaY eP) s = sigmaY s := by
  cases s with | mk a1 a2 a3 a4 a5 a6 =>
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> rfl

theorem intertwinerFrom_XY (s : State6) : intertwinerFrom true true (sigmaXY eP) s = sigmaXY s := by
  cases s with | mk a1 a2 a3 a4 a5 a6 =>
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> rfl

/-- Uniqueness: the identity is the unique nonzero linear `(0,0)`-intertwiner on `State6`. -/
theorem unique_intertwiner_id {L : State6 → State6}
    (hL : IsIntertwiner false false L) (hnz : ∃ s, L s ≠ zero6) : ∀ s, L s = s := by
  rcases valid_u_id (L eP) (checkIntertwiner_of_intertwiner hL) with h0 | h1
  · rcases hnz with ⟨s0, hs0⟩
    exfalso; apply hs0; rw [intertwiner_eq_from hL, h0, intertwinerFrom_zero]
  · intro s; rw [intertwiner_eq_from hL, h1, intertwinerFrom_id]

/-- Uniqueness: `sigmaX` is the unique nonzero linear `(1,0)`-intertwiner on `State6`. -/
theorem unique_intertwiner_X {L : State6 → State6}
    (hL : IsIntertwiner true false L) (hnz : ∃ s, L s ≠ zero6) : ∀ s, L s = sigmaX s := by
  rcases valid_u_X (L eP) (checkIntertwiner_of_intertwiner hL) with h0 | h1
  · rcases hnz with ⟨s0, hs0⟩
    exfalso; apply hs0; rw [intertwiner_eq_from hL, h0, intertwinerFrom_zero]
  · intro s; rw [intertwiner_eq_from hL, h1, intertwinerFrom_X]

/-- Uniqueness: `sigmaY` is the unique nonzero linear `(0,1)`-intertwiner on `State6`. -/
theorem unique_intertwiner_Y {L : State6 → State6}
    (hL : IsIntertwiner false true L) (hnz : ∃ s, L s ≠ zero6) : ∀ s, L s = sigmaY s := by
  rcases valid_u_Y (L eP) (checkIntertwiner_of_intertwiner hL) with h0 | h1
  · rcases hnz with ⟨s0, hs0⟩
    exfalso; apply hs0; rw [intertwiner_eq_from hL, h0, intertwinerFrom_zero]
  · intro s; rw [intertwiner_eq_from hL, h1, intertwinerFrom_Y]

/-- Uniqueness: `sigmaXY` is the unique nonzero linear `(1,1)`-intertwiner on `State6`. -/
theorem unique_intertwiner_XY {L : State6 → State6}
    (hL : IsIntertwiner true true L) (hnz : ∃ s, L s ≠ zero6) : ∀ s, L s = sigmaXY s := by
  rcases valid_u_XY (L eP) (checkIntertwiner_of_intertwiner hL) with h0 | h1
  · rcases hnz with ⟨s0, hs0⟩
    exfalso; apply hs0; rw [intertwiner_eq_from hL, h0, intertwinerFrom_zero]
  · intro s; rw [intertwiner_eq_from hL, h1, intertwinerFrom_XY]

/-! ## 2. Edge-invariant defect orbits on `State6` (closure and completeness) -/

/-- Vertical-edge defect orbit `O_V = {cV0, cV1}`. -/
def cV0 : State6 := ⟨true, false, true, false, false, false⟩
def cV1 : State6 := ⟨true, false, true, true,  false, true⟩

theorem orbit_OV_closed :
    step6 true false cV0 = cV0 ∧ step6 true false cV1 = cV0 ∧
    step6 true true  cV0 = cV1 ∧ step6 true true  cV1 = cV1 := by
  decide

/-- No nonzero fixed point under the vertical-edge pair `{M_{1,0}, M_{1,1}}`. -/
theorem vert_edge_only_fixed_zero : ∀ s : State6,
    step6 true false s = s → step6 true true s = s → s = zero6 := by
  intro ⟨a1, a2, a3, a4, a5, a6⟩
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> decide

/-- Completeness for `O_V`: every state keeping `P = true` through depth 2 under
    `{M_{1,0}, M_{1,1}}` lies in `{cV0, cV1}`. -/
theorem vert_edge_P_invariant_complete : ∀ s : State6,
    s.P = true →
    (step6 true false s).P = true → (step6 true true s).P = true →
    (step6 true false (step6 true false s)).P = true →
    (step6 true true  (step6 true false s)).P = true →
    (step6 true false (step6 true true  s)).P = true →
    (step6 true true  (step6 true true  s)).P = true →
    s = cV0 ∨ s = cV1 := by
  intro ⟨a1, a2, a3, a4, a5, a6⟩
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> decide

/-- `O_V = (cV0, cV1)` is the unique reset-2 orbit of `{M_{1,0}, M_{1,1}}` on `State6`. -/
theorem vert_edge_reset2_complete (a b : State6)
    (hne : a ≠ b) (h1 : step6 true false a = a) (h2 : step6 true false b = a)
    (h3 : step6 true true a = b) (h4 : step6 true true b = b) :
    a = cV0 ∧ b = cV1 := by
  subst h3
  have ha : a = cV0 := by
    revert hne h1 h2 h4
    cases a with | mk a1 a2 a3 a4 a5 a6 =>
    cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> decide
  subst ha
  exact ⟨rfl, by decide⟩

/-- Horizontal-edge strict fixed point `c_H`. -/
def cH : State6 := ⟨false, true, false, false, true, false⟩

theorem fixed_cH_closed :
    step6 false true cH = cH ∧ step6 true true cH = cH := by
  decide

/-- Completeness for `c_H`: `{zero6, cH}` are the only fixed points of `{M_{0,1}, M_{1,1}}`. -/
theorem horiz_edge_fixed_complete : ∀ s : State6,
    step6 false true s = s → step6 true true s = s → s = zero6 ∨ s = cH := by
  intro ⟨a1, a2, a3, a4, a5, a6⟩
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> decide

/-- Horizontal-edge mixed-flip orbit `O_{H,1} = {cH1_0, cH1_1}` and its `cH`-shift `O_{H,2}`. -/
def cH1_0 : State6 := ⟨true, false, false, true, false, false⟩
def cH1_1 : State6 := ⟨true, true,  true,  true, true,  true⟩

theorem orbit_OH1_closed :
    step6 false true cH1_0 = cH1_0 ∧ step6 false true cH1_1 = cH1_0 ∧
    step6 true  true cH1_0 = cH1_1 ∧ step6 true  true cH1_1 = cH1_1 := by
  decide

/-- Completeness for horizontal reset-2 orbits: `O_{H,1}` and `O_{H,1} + cH` are the only two. -/
theorem horiz_edge_reset2_complete (a b : State6)
    (hne : a ≠ b) (h1 : step6 false true a = a) (h2 : step6 false true b = a)
    (h3 : step6 true true a = b) (h4 : step6 true true b = b) :
    (a = cH1_0 ∧ b = cH1_1) ∨ (a = add6 cH1_0 cH ∧ b = add6 cH1_1 cH) := by
  subst h3
  have ha : a = cH1_0 ∨ a = add6 cH1_0 cH := by
    revert hne h1 h2 h4
    cases a with | mk a1 a2 a3 a4 a5 a6 =>
    cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> decide
  rcases ha with rfl | rfl
  · exact Or.inl ⟨rfl, by decide⟩
  · exact Or.inr ⟨rfl, by decide⟩

/-! ## 3. General-`b` binomial transfer coefficients and matrix `M_entry` -/

/-- Binomial coefficient `C(n, k)`. -/
def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)

/-- Finite sum `∑_{i=0}^{n-1} f i`. -/
def sumRange : Nat → (Nat → Nat) → Nat
  | 0, _ => 0
  | n + 1, f => sumRange n f + f n

theorem sumRange_congr {n : Nat} {f g : Nat → Nat} (h : ∀ i, i < n → f i = g i) :
    sumRange n f = sumRange n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumRange]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sumRange_zero {n : Nat} {f : Nat → Nat} (h : ∀ i, i < n → f i = 0) :
    sumRange n f = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumRange]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sumRange_dvd {d n : Nat} {f : Nat → Nat} (h : ∀ i, i < n → d ∣ f i) :
    d ∣ sumRange n f := by
  induction n with
  | zero => exact dvd_zero_nat d
  | succ n ih =>
    simp only [sumRange]
    exact dvd_add_nat (ih (fun i hi => h i (by omega))) (h n (by omega))

theorem sumRange_const_one (n : Nat) : sumRange n (fun _ => 1) = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumRange, ih]

theorem sumRange_rev_aux (n : Nat) (f : Nat → Nat) :
    sumRange n (fun i => f (n - 1 - i)) = sumRange n f := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    simp only [sumRange]
    have hsub : n + 1 - 1 - n = 0 := by omega
    rw [hsub]
    have hshift : sumRange n (fun i => f (n + 1 - 1 - i)) =
        sumRange n (fun i => f ((n - 1 - i) + 1)) := by
      apply sumRange_congr
      intro i hi
      have he : n + 1 - 1 - i = (n - 1 - i) + 1 := by omega
      rw [he]
    rw [hshift, ih (fun k => f (k + 1))]
    clear ih hshift hsub
    induction n with
    | zero => rfl
    | succ m ihm =>
      simp only [sumRange] at ihm ⊢
      omega

theorem two_mul_sumRange_add (d n : Nat) :
    2 * sumRange n (fun i => d + i) = n * (2 * d + n - 1) := by
  induction n with
  | zero => simp [sumRange]
  | succ n ih =>
    simp only [sumRange]
    cases n with
    | zero => simp only [sumRange]; omega
    | succ k =>
      rw [Nat.mul_add, ih]
      have h1 : (k + 1) * (2 * d + (k + 1) - 1) + 2 * (d + (k + 1)) =
          (k + 1 + 1) * (2 * d + (k + 1 + 1) - 1) := by
        rw [show 2 * d + (k + 1) - 1 = 2 * d + k by omega]
        rw [show 2 * d + (k + 1 + 1) - 1 = 2 * d + k + 1 by omega]
        rw [Nat.add_mul (k + 1) 1 (2 * d + k + 1), Nat.one_mul,
            Nat.mul_add (k + 1) (2 * d + k) 1, Nat.mul_one]
        omega
      exact h1

theorem binom_one (n : Nat) : binom n 1 = n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change binom n 0 + binom n 1 = n + 1
    rw [binom, ih]
    omega

/-- Coefficient of `x^M` in `((1 + x)^b - 1)^m`. -/
def coeffPow (b : Nat) : Nat → Nat → Nat
  | 0, M => if M = 0 then 1 else 0
  | m + 1, M => sumRange M (fun t => binom b (t + 1) * coeffPow b m (M - (t + 1)))

/-- `sigmaSum b s d L = ∑_{f=0}^{b-1} C(f, s) * C(b + d - 1 - f, L)`. -/
def sigmaSum (b s d L : Nat) : Nat :=
  sumRange b (fun f => binom f s * binom (b + d - 1 - f) L)

/-- General-`b` transfer coefficient `c_u(j, s, d)`. -/
def cCoeff (b j s d u : Nat) : Nat :=
  if j = 0 then
    if u = 0 then binom d s else 0
  else if u = 0 then
    sumRange d (fun f => binom f s * binom (d - 1 - f) (j - 1))
  else
    sumRange j (fun M => coeffPow b (u - 1) M * sigmaSum b s d (j - 1 - M))

theorem coeffPow_eq_zero_of_lt (b : Nat) : ∀ m M, M < m → coeffPow b m M = 0 := by
  intro m
  induction m with
  | zero => intro M h; omega
  | succ m ih =>
    intro M h
    simp only [coeffPow]
    apply sumRange_zero
    intro t ht
    rw [ih (M - (t + 1)) (by omega), Nat.mul_zero]

theorem coeffPow_diag (b m : Nat) : coeffPow b m m = b ^ m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    simp only [coeffPow]
    have hsplit : sumRange (m + 1) (fun t => binom b (t + 1) * coeffPow b m (m + 1 - (t + 1))) =
        binom b 1 * coeffPow b m m := by
      clear ih
      cases m with
      | zero => simp only [sumRange, Nat.zero_add]
      | succ k =>
        have htail : ∀ n, 1 ≤ n → n ≤ k + 2 →
            sumRange n (fun t => binom b (t + 1) * coeffPow b (k + 1) (k + 2 - (t + 1))) =
            binom b 1 * coeffPow b (k + 1) (k + 1) := by
          intro n hn1 hn2
          induction n with
          | zero => omega
          | succ n ihn =>
            cases n with
            | zero =>
              simp only [sumRange, Nat.zero_add]
              rw [show k + 2 - (0 + 1) = k + 1 by omega]
            | succ r =>
              rw [sumRange, ihn (by omega) (by omega)]
              have hz : coeffPow b (k + 1) (k + 2 - (r + 1 + 1)) = 0 :=
                coeffPow_eq_zero_of_lt b (k + 1) _ (by omega)
              rw [hz, Nat.mul_zero, Nat.add_zero]
        exact htail (k + 2) (by omega) (Nat.le_refl _)
    rw [hsplit, binom_one, ih, Nat.pow_succ, Nat.mul_comm]

theorem pow2_dvd_coeffPow {b : Nat} (hb : b % 2 = 0) :
    ∀ m M, 2 ^ (2 * m - M) ∣ coeffPow b m M := by
  intro m
  induction m with
  | zero =>
    intro M
    simp only [Nat.mul_zero, Nat.zero_sub, Nat.pow_zero]
    exact one_dvd_nat _
  | succ m ih =>
    intro M
    simp only [coeffPow]
    apply sumRange_dvd
    intro t ht
    cases t with
    | zero =>
      rw [binom_one]
      have h2b : 2 ^ 1 ∣ b := ⟨b / 2, by omega⟩
      have hrec : 2 ^ (2 * m - (M - 1)) ∣ coeffPow b m (M - 1) := ih (M - 1)
      have hprod : 2 ^ (1 + (2 * m - (M - 1))) ∣ b * coeffPow b m (M - 1) := by
        rw [Nat.pow_add]
        exact mul_dvd_mul_nat h2b hrec
      exact dvd_trans_nat (pow2_dvd_pow2 (by omega)) hprod
    | succ r =>
      have hrec : 2 ^ (2 * m - (M - (r + 2))) ∣ coeffPow b m (M - (r + 2)) := ih (M - (r + 2))
      exact dvd_trans_nat (pow2_dvd_pow2 (by omega)) (dvd_mul_left_nat _ hrec)

theorem sigmaSum_s0_0 (b d : Nat) : sigmaSum b 0 d 0 = b := by
  unfold sigmaSum
  have h : sumRange b (fun f => binom f 0 * binom (b + d - 1 - f) 0) =
      sumRange b (fun _ => 1) := by
    apply sumRange_congr; intro f _; rw [binom, binom]
  rw [h, sumRange_const_one]

theorem sigmaSum_s0_1_odd {b : Nat} (hb : b % 4 = 2) (d : Nat) :
    sigmaSum b 0 d 1 % 2 = 1 := by
  unfold sigmaSum
  have h1 : sumRange b (fun f => binom f 0 * binom (b + d - 1 - f) 1) =
      sumRange b (fun f => d + (b - 1 - f)) := by
    apply sumRange_congr
    intro f hf
    rw [binom, Nat.one_mul, binom_one]
    omega
  rw [h1, sumRange_rev_aux b (fun i => d + i)]
  have h2 := two_mul_sumRange_add d b
  have eqb : b = 4 * (b / 4) + 2 := by omega
  have h3 : b * (2 * d + b - 1) =
      4 * ((b / 4) * (2 * d + 4 * (b / 4) + 1)) + 2 * (2 * d + 4 * (b / 4) + 1) := by
    conv => lhs; rw [eqb]
    rw [show 2 * d + (4 * (b / 4) + 2) - 1 = 2 * d + 4 * (b / 4) + 1 by omega]
    rw [Nat.add_mul, Nat.mul_assoc 4 (b / 4)]
  rw [h3] at h2
  omega

theorem cCoeff_eq_zero_of_lt (b j s d u : Nat) (h : j < u) : cCoeff b j s d u = 0 := by
  unfold cCoeff
  by_cases hj : j = 0
  · subst hj
    have hu : u ≠ 0 := by omega
    simp [hu]
  · have hu : u ≠ 0 := by omega
    simp only [hj, hu, ite_false]
    apply sumRange_zero
    intro M hM
    rw [coeffPow_eq_zero_of_lt b (u - 1) M (by omega), Nat.zero_mul]

theorem pow2_dvd_cCoeff_s0 {b : Nat} (hb : b % 2 = 0) (j d u : Nat) :
    2 ^ (2 * u - j) ∣ cCoeff b j 0 d u := by
  unfold cCoeff
  by_cases hj : j = 0
  · subst hj
    by_cases hu : u = 0
    · subst hu
      simp only [ite_true, Nat.mul_zero, Nat.zero_sub, Nat.pow_zero]
      exact one_dvd_nat _
    · simp only [ite_true, hu, ite_false]
      exact dvd_zero_nat _
  · by_cases hu : u = 0
    · subst hu
      simp only [hj, ite_false, ite_true, Nat.mul_zero, Nat.zero_sub, Nat.pow_zero]
      exact one_dvd_nat _
    · simp only [hj, hu, ite_false]
      apply sumRange_dvd
      intro M hM
      by_cases hlast : M = j - 1
      · subst hlast
        rw [show j - 1 - (j - 1) = 0 by omega, sigmaSum_s0_0]
        have h1 : 2 ^ (2 * (u - 1) - (j - 1)) ∣ coeffPow b (u - 1) (j - 1) :=
          pow2_dvd_coeffPow hb (u - 1) (j - 1)
        have h2 : 2 ^ 1 ∣ b := ⟨b / 2, by omega⟩
        have hprod : 2 ^ (2 * (u - 1) - (j - 1) + 1) ∣ coeffPow b (u - 1) (j - 1) * b := by
          rw [Nat.pow_add]; exact mul_dvd_mul_nat h1 h2
        exact dvd_trans_nat (pow2_dvd_pow2 (by omega)) hprod
      · have h1 : 2 ^ (2 * (u - 1) - M) ∣ coeffPow b (u - 1) M :=
          pow2_dvd_coeffPow hb (u - 1) M
        exact dvd_trans_nat (pow2_dvd_pow2 (by omega)) (dvd_mul_right_nat _ h1)

theorem pow2_dvd_cCoeff_s1 {b : Nat} (hb : b % 2 = 0) (j d u : Nat) :
    2 ^ (2 * u - j - 1) ∣ cCoeff b j 1 d u := by
  unfold cCoeff
  by_cases hj : j = 0
  · subst hj
    by_cases hu : u = 0
    · subst hu
      simp only [ite_true, show 2 * 0 - 0 - 1 = 0 by omega, Nat.pow_zero]
      exact one_dvd_nat _
    · simp only [ite_true, hu, ite_false]
      exact dvd_zero_nat _
  · by_cases hu : u = 0
    · subst hu
      simp only [hj, ite_false, ite_true, show 2 * 0 - j - 1 = 0 by omega, Nat.pow_zero]
      exact one_dvd_nat _
    · simp only [hj, hu, ite_false]
      apply sumRange_dvd
      intro M hM
      have h1 : 2 ^ (2 * (u - 1) - M) ∣ coeffPow b (u - 1) M :=
        pow2_dvd_coeffPow hb (u - 1) M
      exact dvd_trans_nat (pow2_dvd_pow2 (by omega)) (dvd_mul_right_nat _ h1)

theorem cCoeff_diag_s0 {b j d : Nat} (hj : 1 ≤ j) : cCoeff b j 0 d j = b ^ j := by
  unfold cCoeff
  have hj0 : j ≠ 0 := by omega
  simp only [hj0, ite_false]
  cases j with
  | zero => omega
  | succ k =>
    simp only [sumRange]
    have hsub : k + 1 - 1 = k := by omega
    have hz : sumRange k (fun M => coeffPow b (k + 1 - 1) M * sigmaSum b 0 d (k + 1 - 1 - M)) = 0 := by
      apply sumRange_zero
      intro M hM
      rw [coeffPow_eq_zero_of_lt b (k + 1 - 1) M (by omega), Nat.zero_mul]
    rw [hz, Nat.zero_add, hsub, show k - k = 0 by omega,
        coeffPow_diag, sigmaSum_s0_0, Nat.pow_succ]

theorem cCoeff_2_1_odd {b : Nat} (hb : b % 4 = 2) (d : Nat) :
    cCoeff b 2 0 d 1 % 2 = 1 := by
  have heq : cCoeff b 2 0 d 1 = sigmaSum b 0 d 1 := by
    unfold cCoeff
    simp only [show (2 : Nat) ≠ 0 by omega, show (1 : Nat) ≠ 0 by omega, ite_false, sumRange]
    change (0 + coeffPow b 0 0 * sigmaSum b 0 d 1) + coeffPow b 0 1 * sigmaSum b 0 d 0 = sigmaSum b 0 d 1
    simp only [coeffPow, ite_true, show (1 : Nat) ≠ 0 by omega, ite_false,
               Nat.zero_add, Nat.one_mul, Nat.zero_mul, Nat.add_zero]
  rw [heq]
  exact sigmaSum_s0_1_odd hb d

/-- Exact factorization of `cCoeff b a 0 d u` at the tight pairs `(a, u)` when `b % 4 = 2`. -/
def tight1D (a u : Nat) : Prop :=
  (a = 2 ∧ (u = 1 ∨ u = 2)) ∨ (3 ≤ a ∧ u = a)

theorem cCoeff_tight_factor {b : Nat} (hb : b % 4 = 2) {a u : Nat} (d : Nat)
    (ht : tight1D a u) : ∃ q, cCoeff b a 0 d u = 2 ^ (2 * u - a) * q ∧ q % 2 = 1 := by
  have hodd_half : (b / 2) % 2 = 1 := by omega
  have hb_eq : b = 2 * (b / 2) := by omega
  rcases ht with ⟨rfl, rfl | rfl⟩ | ⟨ha, rfl⟩
  · refine ⟨cCoeff b 2 0 d 1, ?_, cCoeff_2_1_odd hb d⟩
    rw [show 2 * 1 - 2 = 0 by omega, Nat.pow_zero, Nat.one_mul]
  · refine ⟨(b / 2) ^ 2, ?_, pow_odd hodd_half 2⟩
    rw [cCoeff_diag_s0 (by omega), show 2 * 2 - 2 = 2 by omega]
    conv => lhs; rw [hb_eq, mul_pow2_eq]
  · refine ⟨(b / 2) ^ u, ?_, pow_odd hodd_half u⟩
    rw [cCoeff_diag_s0 (by omega), show 2 * u - u = u by omega]
    conv => lhs; rw [hb_eq, mul_pow2_eq]

/-- Generators `X^a Y^c P` and `X^a Y^c R`. -/
inductive GenType where
  | P | R
  deriving DecidableEq, Repr

structure Gen where
  typ : GenType
  a   : Nat
  c   : Nat
  deriving DecidableEq, Repr

/-- Single term contribution to `M_entry b e f row col`. -/
def termVal (b e f : Nat) (row col : Gen)
    (coeff sx sy : Nat) (styp : GenType) (da dc : Nat) : Nat :=
  if col.typ = styp ∧ da ≤ col.a ∧ dc ≤ col.c then
    coeff * cCoeff b row.a sx e (col.a - da) * cCoeff b row.c sy f (col.c - dc)
  else 0

/-- Exact integer general-`b` transfer matrix entry `M_{e,f}[row, col]` from the 7 `P`-terms
    and 3 `R`-terms of `conant_gasket_complete.tex` Section 2. -/
def M_entry (b e f : Nat) (row col : Gen) : Nat :=
  let beta := b - 1
  match row.typ with
  | .P =>
      termVal b e f row col 1             0 0 .P 0 0 +
      termVal b e f row col beta          0 0 .R 0 1 +
      termVal b e f row col (beta * beta) 0 0 .P 1 1 +
      termVal b e f row col beta          1 0 .P 0 1 +
      termVal b e f row col 1             0 1 .R 0 0 +
      termVal b e f row col beta          0 1 .P 1 0 +
      termVal b e f row col 1             1 1 .P 0 0
  | .R =>
      termVal b e f row col 1    0 0 .R 0 0 +
      termVal b e f row col beta 0 0 .P 1 0 +
      termVal b e f row col 1    1 0 .P 0 0

/-! ## 4. Fate-Law binomial split (Open Question 2), derived from `M_entry` -/

/-- The 18-dimensional order-`≤ 2` mod-2 state `(P_{a,c}, R_{a,c})` for `0 ≤ a, c ≤ 2`. -/
structure State18 where
  (P00 P01 P02 P10 P11 P12 P20 P21 P22 : Bool)
  (R00 R01 R02 R10 R11 R12 R20 R21 R22 : Bool)
  deriving DecidableEq, Repr

def zero18 : State18 :=
  ⟨false, false, false, false, false, false, false, false, false,
   false, false, false, false, false, false, false, false, false⟩

/-- Blank-page initial state at level 0: `P(0,0) = 1`, `R(0,0) = 1`, all higher sums `0`. -/
def blank18 : State18 :=
  ⟨true,  false, false, false, false, false, false, false, false,
   true,  false, false, false, false, false, false, false, false⟩

/-- Pure `z = X^2 Y^2 P` basis state (`P22 = true`, all other 17 bits `false`). -/
def eP22 : State18 :=
  ⟨false, false, false, false, false, false, false, false, true,
   false, false, false, false, false, false, false, false, false⟩

def get18 (s : State18) : Gen → Bool
  | ⟨.P, 0, 0⟩ => s.P00 | ⟨.P, 0, 1⟩ => s.P01 | ⟨.P, 0, 2⟩ => s.P02
  | ⟨.P, 1, 0⟩ => s.P10 | ⟨.P, 1, 1⟩ => s.P11 | ⟨.P, 1, 2⟩ => s.P12
  | ⟨.P, 2, 0⟩ => s.P20 | ⟨.P, 2, 1⟩ => s.P21 | ⟨.P, 2, 2⟩ => s.P22
  | ⟨.R, 0, 0⟩ => s.R00 | ⟨.R, 0, 1⟩ => s.R01 | ⟨.R, 0, 2⟩ => s.R02
  | ⟨.R, 1, 0⟩ => s.R10 | ⟨.R, 1, 1⟩ => s.R11 | ⟨.R, 1, 2⟩ => s.R12
  | ⟨.R, 2, 0⟩ => s.R20 | ⟨.R, 2, 1⟩ => s.R21 | ⟨.R, 2, 2⟩ => s.R22
  | _ => false

def gens18 : List Gen :=
  [⟨.P, 0, 0⟩, ⟨.P, 0, 1⟩, ⟨.P, 0, 2⟩,
   ⟨.P, 1, 0⟩, ⟨.P, 1, 1⟩, ⟨.P, 1, 2⟩,
   ⟨.P, 2, 0⟩, ⟨.P, 2, 1⟩, ⟨.P, 2, 2⟩,
   ⟨.R, 0, 0⟩, ⟨.R, 0, 1⟩, ⟨.R, 0, 2⟩,
   ⟨.R, 1, 0⟩, ⟨.R, 1, 1⟩, ⟨.R, 1, 2⟩,
   ⟨.R, 2, 0⟩, ⟨.R, 2, 1⟩, ⟨.R, 2, 2⟩]

def mBit (b e f : Nat) (gr gc : Gen) : Bool := M_entry b e f gr gc % 2 == 1

def dotGen (b e f : Nat) (gr : Gen) (s : State18) : Bool :=
  gens18.foldl (fun acc gc => xor acc (mBit b e f gr gc && get18 s gc)) false

/-- General-`b` 18-bit mod-2 transition map, derived directly from `M_entry`. -/
def step18 (b e f : Nat) (s : State18) : State18 :=
  ⟨dotGen b e f ⟨.P, 0, 0⟩ s, dotGen b e f ⟨.P, 0, 1⟩ s, dotGen b e f ⟨.P, 0, 2⟩ s,
   dotGen b e f ⟨.P, 1, 0⟩ s, dotGen b e f ⟨.P, 1, 1⟩ s, dotGen b e f ⟨.P, 1, 2⟩ s,
   dotGen b e f ⟨.P, 2, 0⟩ s, dotGen b e f ⟨.P, 2, 1⟩ s, dotGen b e f ⟨.P, 2, 2⟩ s,
   dotGen b e f ⟨.R, 0, 0⟩ s, dotGen b e f ⟨.R, 0, 1⟩ s, dotGen b e f ⟨.R, 0, 2⟩ s,
   dotGen b e f ⟨.R, 1, 0⟩ s, dotGen b e f ⟨.R, 1, 1⟩ s, dotGen b e f ⟨.R, 1, 2⟩ s,
   dotGen b e f ⟨.R, 2, 0⟩ s, dotGen b e f ⟨.R, 2, 1⟩ s, dotGen b e f ⟨.R, 2, 2⟩ s⟩

def applyPath18 (b : Nat) : List (Nat × Nat) → State18 → State18
  | [], s => s
  | (e, f) :: rest, s => applyPath18 b rest (step18 b e f s)

def b2n (x : Bool) : Nat := if x then 1 else 0

theorem b2n_false : b2n false = 0 := rfl
theorem b2n_true : b2n true = 1 := rfl

def proj6 (s : State18) : State6 :=
  ⟨s.P00, s.R00, s.P10, s.P01, s.R01, s.P11⟩

/-- A 2-colour bubble state in `G` (all 6 observable tally bits vanish). -/
def isBubble18 (s : State18) : Prop :=
  s.P00 = false ∧ s.R00 = false ∧ s.P10 = false ∧
  s.P01 = false ∧ s.R01 = false ∧ s.P11 = false

/-- A 1-level-inside bubble state in `G'` (all 6 tally bits and all 4 order-2 `R`-bits vanish). -/
def isBubblePrime18 (s : State18) : Prop :=
  isBubble18 s ∧ s.R02 = false ∧ s.R10 = false ∧ s.R11 = false ∧ s.R12 = false

/-- 3-bit bubble quotient `(P21, P12, P22) = (X^2 Y P, X Y^2 P, X^2 Y^2 P) mod 2`. -/
structure Bubble3 where
  P21 : Bool
  P12 : Bool
  P22 : Bool
  deriving DecidableEq, Repr

def projBubble3 (s : State18) : Bubble3 := ⟨s.P21, s.P12, s.P22⟩

def stepBubble3 (e f : Bool) (u : Bubble3) : Bubble3 :=
  ⟨(!f) && u.P21, (!e) && u.P12, xor u.P22 (xor (f && u.P21) (e && u.P12))⟩

def psi3 (u : Bubble3) : Bool := xor (xor u.P22 u.P21) u.P12

/-- Helper for fast symbolic reduction of `dotGen` via ground support filtering. -/
def filterTrue (p : Gen → Bool) : List Gen → List Gen
  | [] => []
  | x :: xs => if p x then x :: filterTrue p xs else filterTrue p xs

theorem foldl_xor_filter (p : Gen → Bool) (v : Gen → Bool) :
    ∀ (L : List Gen) (acc : Bool),
      L.foldl (fun a g => xor a (p g && v g)) acc =
      (filterTrue p L).foldl (fun a g => xor a (v g)) acc := by
  intro L
  induction L with
  | nil => intro acc; rfl
  | cons x xs ih =>
    intro acc
    simp only [List.foldl, filterTrue]
    cases hp : p x
    · simp only [false_and_left, xor_false_right, ite_false]
      exact ih acc
    · simp only [true_and_left, ite_true, List.foldl]
      exact ih (xor acc (v x))

theorem dotGen_eq_filter (b e f : Nat) (gr : Gen) (s : State18) :
    dotGen b e f gr s =
    (filterTrue (fun gc => mBit b e f gr gc) gens18).foldl (fun a g => xor a (get18 s g)) false :=
  foldl_xor_filter _ _ gens18 false

/-- Consistency check: at `b = 2`, the 6 tally bits of `step18` equal `step6`. -/
theorem step18_b2_proj6 (e f : Bool) (s : State18) :
    proj6 (step18 2 (b2n e) (b2n f) s) = step6 e f (proj6 s) := by
  cases e <;> cases f
  · -- (0, 0)
    have hP00 : filterTrue (fun gc => mBit 2 0 0 ⟨.P, 0, 0⟩ gc) gens18 = [⟨.P, 0, 0⟩, ⟨.P, 1, 1⟩, ⟨.R, 0, 1⟩] := by decide
    have hR00 : filterTrue (fun gc => mBit 2 0 0 ⟨.R, 0, 0⟩ gc) gens18 = [⟨.P, 1, 0⟩, ⟨.R, 0, 0⟩] := by decide
    have hP10 : filterTrue (fun gc => mBit 2 0 0 ⟨.P, 1, 0⟩ gc) gens18 = [⟨.P, 1, 1⟩] := by decide
    have hP01 : filterTrue (fun gc => mBit 2 0 0 ⟨.P, 0, 1⟩ gc) gens18 = [⟨.P, 1, 1⟩, ⟨.R, 0, 1⟩] := by decide
    have hR01 : filterTrue (fun gc => mBit 2 0 0 ⟨.R, 0, 1⟩ gc) gens18 = [] := by decide
    have hP11 : filterTrue (fun gc => mBit 2 0 0 ⟨.P, 1, 1⟩ gc) gens18 = [⟨.P, 1, 1⟩] := by decide
    simp only [proj6, step18, b2n_false, b2n_true, step6, step6_T, step6_S]
    rw [dotGen_eq_filter 2 0 0 ⟨.P, 0, 0⟩ s, hP00,
        dotGen_eq_filter 2 0 0 ⟨.R, 0, 0⟩ s, hR00,
        dotGen_eq_filter 2 0 0 ⟨.P, 1, 0⟩ s, hP10,
        dotGen_eq_filter 2 0 0 ⟨.P, 0, 1⟩ s, hP01,
        dotGen_eq_filter 2 0 0 ⟨.R, 0, 1⟩ s, hR01,
        dotGen_eq_filter 2 0 0 ⟨.P, 1, 1⟩ s, hP11]
    simp only [List.foldl, get18]
    cases s.P00 <;> cases s.R00 <;> cases s.P10 <;> cases s.P01 <;> cases s.R01 <;> cases s.P11 <;> rfl
  · -- (0, 1)
    have hP00 : filterTrue (fun gc => mBit 2 0 1 ⟨.P, 0, 0⟩ gc) gens18 = [⟨.P, 0, 0⟩, ⟨.P, 1, 0⟩, ⟨.P, 1, 1⟩, ⟨.R, 0, 0⟩, ⟨.R, 0, 1⟩] := by decide
    have hR00 : filterTrue (fun gc => mBit 2 0 1 ⟨.R, 0, 0⟩ gc) gens18 = [⟨.P, 1, 0⟩, ⟨.R, 0, 0⟩] := by decide
    have hP10 : filterTrue (fun gc => mBit 2 0 1 ⟨.P, 1, 0⟩ gc) gens18 = [⟨.P, 1, 0⟩, ⟨.P, 1, 1⟩] := by decide
    have hP01 : filterTrue (fun gc => mBit 2 0 1 ⟨.P, 0, 1⟩ gc) gens18 = [⟨.P, 0, 0⟩] := by decide
    have hR01 : filterTrue (fun gc => mBit 2 0 1 ⟨.R, 0, 1⟩ gc) gens18 = [⟨.P, 1, 0⟩, ⟨.R, 0, 0⟩] := by decide
    have hP11 : filterTrue (fun gc => mBit 2 0 1 ⟨.P, 1, 1⟩ gc) gens18 = [] := by decide
    simp only [proj6, step18, b2n_false, b2n_true, step6, step6_T, step6_S]
    rw [dotGen_eq_filter 2 0 1 ⟨.P, 0, 0⟩ s, hP00,
        dotGen_eq_filter 2 0 1 ⟨.R, 0, 0⟩ s, hR00,
        dotGen_eq_filter 2 0 1 ⟨.P, 1, 0⟩ s, hP10,
        dotGen_eq_filter 2 0 1 ⟨.P, 0, 1⟩ s, hP01,
        dotGen_eq_filter 2 0 1 ⟨.R, 0, 1⟩ s, hR01,
        dotGen_eq_filter 2 0 1 ⟨.P, 1, 1⟩ s, hP11]
    simp only [List.foldl, get18]
    cases s.P00 <;> cases s.R00 <;> cases s.P10 <;> cases s.P01 <;> cases s.R01 <;> cases s.P11 <;> rfl
  · -- (1, 0)
    have hP00 : filterTrue (fun gc => mBit 2 1 0 ⟨.P, 0, 0⟩ gc) gens18 = [⟨.P, 0, 0⟩, ⟨.P, 0, 1⟩, ⟨.P, 1, 1⟩, ⟨.R, 0, 1⟩] := by decide
    have hR00 : filterTrue (fun gc => mBit 2 1 0 ⟨.R, 0, 0⟩ gc) gens18 = [⟨.P, 0, 0⟩, ⟨.P, 1, 0⟩, ⟨.R, 0, 0⟩] := by decide
    have hP10 : filterTrue (fun gc => mBit 2 1 0 ⟨.P, 1, 0⟩ gc) gens18 = [⟨.P, 0, 0⟩, ⟨.R, 0, 1⟩] := by decide
    have hP01 : filterTrue (fun gc => mBit 2 1 0 ⟨.P, 0, 1⟩ gc) gens18 = [⟨.P, 0, 1⟩, ⟨.P, 1, 1⟩, ⟨.R, 0, 1⟩] := by decide
    have hR01 : filterTrue (fun gc => mBit 2 1 0 ⟨.R, 0, 1⟩ gc) gens18 = [] := by decide
    have hP11 : filterTrue (fun gc => mBit 2 1 0 ⟨.P, 1, 1⟩ gc) gens18 = [⟨.R, 0, 1⟩] := by decide
    simp only [proj6, step18, b2n_false, b2n_true, step6, step6_T, step6_S]
    rw [dotGen_eq_filter 2 1 0 ⟨.P, 0, 0⟩ s, hP00,
        dotGen_eq_filter 2 1 0 ⟨.R, 0, 0⟩ s, hR00,
        dotGen_eq_filter 2 1 0 ⟨.P, 1, 0⟩ s, hP10,
        dotGen_eq_filter 2 1 0 ⟨.P, 0, 1⟩ s, hP01,
        dotGen_eq_filter 2 1 0 ⟨.R, 0, 1⟩ s, hR01,
        dotGen_eq_filter 2 1 0 ⟨.P, 1, 1⟩ s, hP11]
    simp only [List.foldl, get18]
    cases s.P00 <;> cases s.R00 <;> cases s.P10 <;> cases s.P01 <;> cases s.R01 <;> cases s.P11 <;> rfl
  · -- (1, 1)
    have hP00 : filterTrue (fun gc => mBit 2 1 1 ⟨.P, 0, 0⟩ gc) gens18 = [⟨.P, 0, 1⟩, ⟨.P, 1, 0⟩, ⟨.P, 1, 1⟩, ⟨.R, 0, 0⟩, ⟨.R, 0, 1⟩] := by decide
    have hR00 : filterTrue (fun gc => mBit 2 1 1 ⟨.R, 0, 0⟩ gc) gens18 = [⟨.P, 0, 0⟩, ⟨.P, 1, 0⟩, ⟨.R, 0, 0⟩] := by decide
    have hP10 : filterTrue (fun gc => mBit 2 1 1 ⟨.P, 1, 0⟩ gc) gens18 = [⟨.P, 0, 0⟩, ⟨.R, 0, 0⟩, ⟨.R, 0, 1⟩] := by decide
    have hP01 : filterTrue (fun gc => mBit 2 1 1 ⟨.P, 0, 1⟩ gc) gens18 = [⟨.P, 0, 0⟩] := by decide
    have hR01 : filterTrue (fun gc => mBit 2 1 1 ⟨.R, 0, 1⟩ gc) gens18 = [⟨.P, 0, 0⟩, ⟨.P, 1, 0⟩, ⟨.R, 0, 0⟩] := by decide
    have hP11 : filterTrue (fun gc => mBit 2 1 1 ⟨.P, 1, 1⟩ gc) gens18 = [⟨.P, 0, 0⟩] := by decide
    simp only [proj6, step18, b2n_false, b2n_true, step6, step6_T, step6_S]
    rw [dotGen_eq_filter 2 1 1 ⟨.P, 0, 0⟩ s, hP00,
        dotGen_eq_filter 2 1 1 ⟨.R, 0, 0⟩ s, hR00,
        dotGen_eq_filter 2 1 1 ⟨.P, 1, 0⟩ s, hP10,
        dotGen_eq_filter 2 1 1 ⟨.P, 0, 1⟩ s, hP01,
        dotGen_eq_filter 2 1 1 ⟨.R, 0, 1⟩ s, hR01,
        dotGen_eq_filter 2 1 1 ⟨.P, 1, 1⟩ s, hP11]
    simp only [List.foldl, get18]
    cases s.P00 <;> cases s.R00 <;> cases s.P10 <;> cases s.P01 <;> cases s.R01 <;> cases s.P11 <;> rfl

/-- For `b = 2`, every 2-colour bubble maps in one step into `G'` (killing all 4 order-2 `R`-bits). -/
theorem step18_b2_bubble_to_prime (e f : Bool) (s : State18) (hb : isBubble18 s) :
    isBubblePrime18 (step18 2 (b2n e) (b2n f) s) := by
  have h6 : proj6 (step18 2 (b2n e) (b2n f) s) = zero6 := by
    rw [step18_b2_proj6]
    rcases hb with ⟨h1, h2, h3, h4, h5, h6⟩
    have hs : proj6 s = zero6 := State6.mk_eq h1 h2 h3 h4 h5 h6
    rw [hs]
    cases e <;> cases f <;> rfl
  have hbub : isBubble18 (step18 2 (b2n e) (b2n f) s) :=
    ⟨congrArg State6.P h6, congrArg State6.R h6, congrArg State6.XP h6,
     congrArg State6.YP h6, congrArg State6.YR h6, congrArg State6.XYP h6⟩
  rcases hb with ⟨hP00, hR00, hP10, hP01, hR01, hP11⟩
  refine ⟨hbub, ?_, ?_, ?_, ?_⟩
  · cases e <;> cases f
    · have hf : filterTrue (fun gc => mBit 2 0 0 ⟨.R, 0, 2⟩ gc) gens18 = [⟨.P, 1, 1⟩, ⟨.R, 0, 1⟩] := by decide
      change dotGen 2 0 0 ⟨.R, 0, 2⟩ s = false; rw [dotGen_eq_filter, hf]; simp only [List.foldl, get18, hP11, hR01]; rfl
    · have hf : filterTrue (fun gc => mBit 2 0 1 ⟨.R, 0, 2⟩ gc) gens18 = [⟨.P, 1, 1⟩, ⟨.R, 0, 1⟩] := by decide
      change dotGen 2 0 1 ⟨.R, 0, 2⟩ s = false; rw [dotGen_eq_filter, hf]; simp only [List.foldl, get18, hP11, hR01]; rfl
    · have hf : filterTrue (fun gc => mBit 2 1 0 ⟨.R, 0, 2⟩ gc) gens18 = [⟨.P, 0, 1⟩, ⟨.P, 1, 1⟩, ⟨.R, 0, 1⟩] := by decide
      change dotGen 2 1 0 ⟨.R, 0, 2⟩ s = false; rw [dotGen_eq_filter, hf]; simp only [List.foldl, get18, hP01, hP11, hR01]; rfl
    · have hf : filterTrue (fun gc => mBit 2 1 1 ⟨.R, 0, 2⟩ gc) gens18 = [⟨.P, 0, 1⟩, ⟨.P, 1, 1⟩, ⟨.R, 0, 1⟩] := by decide
      change dotGen 2 1 1 ⟨.R, 0, 2⟩ s = false; rw [dotGen_eq_filter, hf]; simp only [List.foldl, get18, hP01, hP11, hR01]; rfl
  · cases e <;> cases f
    · have hf : filterTrue (fun gc => mBit 2 0 0 ⟨.R, 1, 0⟩ gc) gens18 = [⟨.P, 1, 0⟩] := by decide
      change dotGen 2 0 0 ⟨.R, 1, 0⟩ s = false; rw [dotGen_eq_filter, hf]; simp only [List.foldl, get18, hP10]; rfl
    · have hf : filterTrue (fun gc => mBit 2 0 1 ⟨.R, 1, 0⟩ gc) gens18 = [⟨.P, 1, 0⟩] := by decide
      change dotGen 2 0 1 ⟨.R, 1, 0⟩ s = false; rw [dotGen_eq_filter, hf]; simp only [List.foldl, get18, hP10]; rfl
    · have hf : filterTrue (fun gc => mBit 2 1 0 ⟨.R, 1, 0⟩ gc) gens18 = [⟨.R, 0, 0⟩] := by decide
      change dotGen 2 1 0 ⟨.R, 1, 0⟩ s = false; rw [dotGen_eq_filter, hf]; simp only [List.foldl, get18, hR00]; rfl
    · have hf : filterTrue (fun gc => mBit 2 1 1 ⟨.R, 1, 0⟩ gc) gens18 = [⟨.R, 0, 0⟩] := by decide
      change dotGen 2 1 1 ⟨.R, 1, 0⟩ s = false; rw [dotGen_eq_filter, hf]; simp only [List.foldl, get18, hR00]; rfl
  · cases e <;> cases f
    · have hf : filterTrue (fun gc => mBit 2 0 0 ⟨.R, 1, 1⟩ gc) gens18 = [] := by decide
      change dotGen 2 0 0 ⟨.R, 1, 1⟩ s = false; rw [dotGen_eq_filter, hf]; rfl
    · have hf : filterTrue (fun gc => mBit 2 0 1 ⟨.R, 1, 1⟩ gc) gens18 = [⟨.P, 1, 0⟩] := by decide
      change dotGen 2 0 1 ⟨.R, 1, 1⟩ s = false; rw [dotGen_eq_filter, hf]; simp only [List.foldl, get18, hP10]; rfl
    · have hf : filterTrue (fun gc => mBit 2 1 0 ⟨.R, 1, 1⟩ gc) gens18 = [] := by decide
      change dotGen 2 1 0 ⟨.R, 1, 1⟩ s = false; rw [dotGen_eq_filter, hf]; rfl
    · have hf : filterTrue (fun gc => mBit 2 1 1 ⟨.R, 1, 1⟩ gc) gens18 = [⟨.R, 0, 0⟩] := by decide
      change dotGen 2 1 1 ⟨.R, 1, 1⟩ s = false; rw [dotGen_eq_filter, hf]; simp only [List.foldl, get18, hR00]; rfl
  · cases e <;> cases f
    · have hf : filterTrue (fun gc => mBit 2 0 0 ⟨.R, 1, 2⟩ gc) gens18 = [⟨.P, 1, 1⟩] := by decide
      change dotGen 2 0 0 ⟨.R, 1, 2⟩ s = false; rw [dotGen_eq_filter, hf]; simp only [List.foldl, get18, hP11]; rfl
    · have hf : filterTrue (fun gc => mBit 2 0 1 ⟨.R, 1, 2⟩ gc) gens18 = [⟨.P, 1, 1⟩] := by decide
      change dotGen 2 0 1 ⟨.R, 1, 2⟩ s = false; rw [dotGen_eq_filter, hf]; simp only [List.foldl, get18, hP11]; rfl
    · have hf : filterTrue (fun gc => mBit 2 1 0 ⟨.R, 1, 2⟩ gc) gens18 = [⟨.R, 0, 1⟩] := by decide
      change dotGen 2 1 0 ⟨.R, 1, 2⟩ s = false; rw [dotGen_eq_filter, hf]; simp only [List.foldl, get18, hR01]; rfl
    · have hf : filterTrue (fun gc => mBit 2 1 1 ⟨.R, 1, 2⟩ gc) gens18 = [⟨.R, 0, 1⟩] := by decide
      change dotGen 2 1 1 ⟨.R, 1, 2⟩ s = false; rw [dotGen_eq_filter, hf]; simp only [List.foldl, get18, hR01]; rfl

/-- **Derivation of `stepBubble3` from `M_entry`:** for `b = 2`, on `G'` (`isBubblePrime18`),
    the `(P21, P12, P22)` projection of `step18 2` equals `stepBubble3`. -/
theorem step18_b2_derives_stepBubble3 (e f : Bool) (s : State18) (hp : isBubblePrime18 s) :
    projBubble3 (step18 2 (b2n e) (b2n f) s) = stepBubble3 e f (projBubble3 s) := by
  rcases hp with ⟨⟨hP00, hR00, hP10, hP01, hR01, hP11⟩, hR02, hR10, hR11, hR12⟩
  cases e <;> cases f
  · -- (0, 0)
    have h21 : filterTrue (fun gc => mBit 2 0 0 ⟨.P, 2, 1⟩ gc) gens18 = [⟨.P, 2, 1⟩, ⟨.R, 1, 1⟩] := by decide
    have h12 : filterTrue (fun gc => mBit 2 0 0 ⟨.P, 1, 2⟩ gc) gens18 = [⟨.P, 1, 2⟩] := by decide
    have h22 : filterTrue (fun gc => mBit 2 0 0 ⟨.P, 2, 2⟩ gc) gens18 = [⟨.P, 1, 1⟩, ⟨.P, 2, 2⟩, ⟨.R, 1, 2⟩] := by decide
    simp only [projBubble3, step18, b2n_false, b2n_true, stepBubble3]
    rw [dotGen_eq_filter 2 0 0 ⟨.P, 2, 1⟩ s, h21,
        dotGen_eq_filter 2 0 0 ⟨.P, 1, 2⟩ s, h12,
        dotGen_eq_filter 2 0 0 ⟨.P, 2, 2⟩ s, h22]
    simp only [List.foldl, get18, hP11, hR11, hR12]
    cases s.P21 <;> cases s.P12 <;> cases s.P22 <;> rfl
  · -- (0, 1)
    have h21 : filterTrue (fun gc => mBit 2 0 1 ⟨.P, 2, 1⟩ gc) gens18 = [⟨.P, 1, 0⟩] := by decide
    have h12 : filterTrue (fun gc => mBit 2 0 1 ⟨.P, 1, 2⟩ gc) gens18 = [⟨.P, 1, 1⟩, ⟨.P, 1, 2⟩] := by decide
    have h22 : filterTrue (fun gc => mBit 2 0 1 ⟨.P, 2, 2⟩ gc) gens18 = [⟨.P, 1, 1⟩, ⟨.P, 2, 1⟩, ⟨.P, 2, 2⟩, ⟨.R, 1, 1⟩, ⟨.R, 1, 2⟩] := by decide
    simp only [projBubble3, step18, b2n_false, b2n_true, stepBubble3]
    rw [dotGen_eq_filter 2 0 1 ⟨.P, 2, 1⟩ s, h21,
        dotGen_eq_filter 2 0 1 ⟨.P, 1, 2⟩ s, h12,
        dotGen_eq_filter 2 0 1 ⟨.P, 2, 2⟩ s, h22]
    simp only [List.foldl, get18, hP10, hP11, hR11, hR12]
    cases s.P21 <;> cases s.P12 <;> cases s.P22 <;> rfl
  · -- (1, 0)
    have h21 : filterTrue (fun gc => mBit 2 1 0 ⟨.P, 2, 1⟩ gc) gens18 = [⟨.P, 1, 1⟩, ⟨.P, 2, 1⟩, ⟨.R, 1, 1⟩] := by decide
    have h12 : filterTrue (fun gc => mBit 2 1 0 ⟨.P, 1, 2⟩ gc) gens18 = [⟨.P, 0, 1⟩, ⟨.R, 0, 2⟩] := by decide
    have h22 : filterTrue (fun gc => mBit 2 1 0 ⟨.P, 2, 2⟩ gc) gens18 = [⟨.P, 1, 1⟩, ⟨.P, 1, 2⟩, ⟨.P, 2, 2⟩, ⟨.R, 1, 2⟩] := by decide
    simp only [projBubble3, step18, b2n_false, b2n_true, stepBubble3]
    rw [dotGen_eq_filter 2 1 0 ⟨.P, 2, 1⟩ s, h21,
        dotGen_eq_filter 2 1 0 ⟨.P, 1, 2⟩ s, h12,
        dotGen_eq_filter 2 1 0 ⟨.P, 2, 2⟩ s, h22]
    simp only [List.foldl, get18, hP01, hP11, hR02, hR11, hR12]
    cases s.P21 <;> cases s.P12 <;> cases s.P22 <;> rfl
  · -- (1, 1)
    have h21 : filterTrue (fun gc => mBit 2 1 1 ⟨.P, 2, 1⟩ gc) gens18 = [⟨.P, 1, 0⟩] := by decide
    have h12 : filterTrue (fun gc => mBit 2 1 1 ⟨.P, 1, 2⟩ gc) gens18 = [⟨.P, 0, 1⟩, ⟨.R, 0, 1⟩, ⟨.R, 0, 2⟩] := by decide
    have h22 : filterTrue (fun gc => mBit 2 1 1 ⟨.P, 2, 2⟩ gc) gens18 = [⟨.P, 1, 2⟩, ⟨.P, 2, 1⟩, ⟨.P, 2, 2⟩, ⟨.R, 1, 1⟩, ⟨.R, 1, 2⟩] := by decide
    simp only [projBubble3, step18, b2n_false, b2n_true, stepBubble3]
    rw [dotGen_eq_filter 2 1 1 ⟨.P, 2, 1⟩ s, h21,
        dotGen_eq_filter 2 1 1 ⟨.P, 1, 2⟩ s, h12,
        dotGen_eq_filter 2 1 1 ⟨.P, 2, 2⟩ s, h22]
    simp only [List.foldl, get18, hP10, hP01, hR01, hR02, hR11, hR12]
    cases s.P21 <;> cases s.P12 <;> cases s.P22 <;> rfl

theorem psi3_invariant (e f : Bool) (u : Bubble3) :
    psi3 (stepBubble3 e f u) = psi3 u := by
  cases e <;> cases f <;> cases u with | mk a b c =>
  cases a <;> cases b <;> cases c <;> rfl

/-- Full `b = 2` fate-law conservation on `State18`: along ANY finite path inside `G'`
    (i.e. starting from any 1-level-inside child of a 2-colour bubble), `psi3` is strictly conserved. -/
def applyPathBool (w : List (Bool × Bool)) (s : State18) : State18 :=
  match w with
  | [] => s
  | (e, f) :: rest => applyPathBool rest (step18 2 (b2n e) (b2n f) s)

theorem b2_Gprime_psi3_conserved (w : List (Bool × Bool)) :
    ∀ s : State18, isBubblePrime18 s →
      psi3 (projBubble3 (applyPathBool w s)) = psi3 (projBubble3 s) := by
  induction w with
  | nil => intro s _; rfl
  | cons ef rest ih =>
    intro s hp
    rcases ef with ⟨e, f⟩
    have hp' : isBubblePrime18 (step18 2 (b2n e) (b2n f) s) :=
      step18_b2_bubble_to_prime e f s hp.1
    rw [applyPathBool, ih _ hp', step18_b2_derives_stepBubble3 e f s hp, psi3_invariant]

/-- Constructive `b = 6` blank-page witness checkpoints (each single step checked by `decide`). -/
def b6_s1     : State18 := ⟨false, true, false, true, false, false, false, true, false, true, true, false, true, true, false, true, true, false⟩
def b6_bub    : State18 := ⟨false, false, true, false, false, false, true, true, false, false, false, false, true, true, true, false, false, false⟩
def b6_gp     : State18 := ⟨false, false, true, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false⟩
def b6_gpFlip : State18 := ⟨false, false, false, false, false, true, false, false, true, false, false, false, false, false, false, false, false, false⟩
def b6_z0_1   : State18 := ⟨false, false, true, false, false, true, false, false, true, false, false, false, false, false, false, false, false, false⟩

theorem b6_step_s1     : step18 6 2 1 blank18 = b6_s1     := by decide
theorem b6_step_bub    : step18 6 1 1 b6_s1   = b6_bub    := by decide
theorem b6_step_gp     : step18 6 1 0 b6_bub  = b6_gp     := by decide
theorem b6_step_gpFlip : step18 6 2 0 b6_gp   = b6_gpFlip := by decide
theorem b6_step_z1     : step18 6 0 0 b6_bub  = eP22      := by decide
theorem b6_step_z0_0   : step18 6 2 0 b6_bub  = b6_gpFlip := by decide
theorem b6_step_z0_1   : step18 6 0 0 b6_gpFlip = b6_z0_1 := by decide
theorem b6_step_z0_2   : step18 6 1 2 b6_z0_1 = zero18    := by decide

/-- From the actual blank page `blank18` at `b = 6`, path `[(2,1), (1,1)]` reaches a genuine
    2-colour bubble `b6_bub`. -/
theorem b6_blank_reaches_bubble :
    applyPath18 6 [(2, 1), (1, 1)] blank18 = b6_bub ∧ isBubble18 b6_bub := by
  refine ⟨?_, ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩⟩
  simp only [applyPath18, b6_step_s1, b6_step_bub]

/-- Inside that real `b = 6` bubble, child `(1,0)` lies in `G'` (`isBubblePrime18`) and its
    child `(2,0)` flips `psi3` from `true` to `false`. -/
theorem b6_blank_bubble_breaks_psi3_in_Gprime :
    applyPath18 6 [(2, 1), (1, 1), (1, 0)] blank18 = b6_gp ∧
    isBubblePrime18 b6_gp ∧
    psi3 (projBubble3 (step18 6 2 0 b6_gp)) ≠ psi3 (projBubble3 b6_gp) := by
  refine ⟨?_, ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, rfl, rfl, rfl, rfl⟩, ?_⟩
  · simp only [applyPath18, b6_step_s1, b6_step_bub, b6_step_gp]
  · rw [b6_step_gpFlip]; decide

theorem get18_zero18 : ∀ g : Gen, get18 zero18 g = false
  | ⟨.P, 0, 0⟩ => rfl | ⟨.P, 0, 1⟩ => rfl | ⟨.P, 0, 2⟩ => rfl
  | ⟨.P, 1, 0⟩ => rfl | ⟨.P, 1, 1⟩ => rfl | ⟨.P, 1, 2⟩ => rfl
  | ⟨.P, 2, 0⟩ => rfl | ⟨.P, 2, 1⟩ => rfl | ⟨.P, 2, 2⟩ => rfl
  | ⟨.R, 0, 0⟩ => rfl | ⟨.R, 0, 1⟩ => rfl | ⟨.R, 0, 2⟩ => rfl
  | ⟨.R, 1, 0⟩ => rfl | ⟨.R, 1, 1⟩ => rfl | ⟨.R, 1, 2⟩ => rfl
  | ⟨.R, 2, 0⟩ => rfl | ⟨.R, 2, 1⟩ => rfl | ⟨.R, 2, 2⟩ => rfl
  | ⟨.P, 0, _ + 3⟩ => rfl | ⟨.P, 1, _ + 3⟩ => rfl | ⟨.P, 2, _ + 3⟩ => rfl
  | ⟨.P, _ + 3, _⟩ => rfl
  | ⟨.R, 0, _ + 3⟩ => rfl | ⟨.R, 1, _ + 3⟩ => rfl | ⟨.R, 2, _ + 3⟩ => rfl
  | ⟨.R, _ + 3, _⟩ => rfl

/-- `zero18` is a global fixed point of `step18 b e f` for all `b, e, f`. -/
theorem step18_zero18_fixed (b e f : Nat) : step18 b e f zero18 = zero18 := by
  have hz : ∀ gr, dotGen b e f gr zero18 = false := by
    intro gr
    unfold dotGen
    have hfold : ∀ (L : List Gen),
        L.foldl (fun acc gc => xor acc (mBit b e f gr gc && get18 zero18 gc)) false = false := by
      intro L
      induction L with
      | nil => rfl
      | cons x xs ih =>
        simp only [List.foldl, get18_zero18, and_false_right, xor_false_right] at ih ⊢
        exact ih
    exact hfold gens18
  unfold step18
  simp only [hz]
  rfl

/-- Inside the real `b = 6` bubble `b6_bub`, path `[(2,0), (0,0), (1,2)]` reaches `zero18`
    (where `z = P22 = false` on every descendant forever) and path `[(0,0)]` reaches `eP22`
    (where `z = P22 = true` on every descendant forever, proved below in `step18_eP22_fixed`). -/
theorem b6_blank_bubble_splits_fates :
    applyPath18 6 [(2, 0), (0, 0), (1, 2)] b6_bub = zero18 ∧
    applyPath18 6 [(0, 0)] b6_bub = eP22 :=
  ⟨by simp only [applyPath18, b6_step_z0_0, b6_step_z0_1, b6_step_z0_2],
   by simp only [applyPath18, b6_step_z1]⟩

/-! ## 5. Deficit valuation, Theorem 3 tight-image rule, and `Phi_K` invariance (Open Question 4) -/

/-- Triangular number `tri n = n(n-1)/2`. -/
def tri (n : Nat) : Nat := n * (n - 1) / 2

theorem even_mul_pred (n : Nat) : (n * (n - 1)) % 2 = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    cases n with
    | zero => rfl
    | succ k =>
      have h1 : (k + 2) * (k + 1) = (k + 1) * k + 2 * (k + 1) := by
        rw [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.add_mul, Nat.one_mul]
      have h2 : (k + 1) * k % 2 = 0 := by
        rw [show k + 1 - 1 = k by omega] at ih
        exact ih
      rw [show k + 1 + 1 - 1 = k + 1 by omega]
      change ((k + 2) * (k + 1)) % 2 = 0
      rw [h1]
      omega

theorem two_mul_tri (n : Nat) : 2 * tri n = n * (n - 1) := by
  unfold tri
  have h := even_mul_pred n
  omega

theorem tri_succ (n : Nat) : tri (n + 1) = tri n + n := by
  have h1 := two_mul_tri (n + 1)
  have h2 := two_mul_tri n
  cases n with
  | zero => rfl
  | succ k =>
    have h3 : (k + 2) * (k + 1) = (k + 1) * k + 2 * (k + 1) := by
      rw [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.add_mul, Nat.one_mul]
    rw [show k + 1 + 1 - 1 = k + 1 by omega] at h1
    rw [show k + 1 - 1 = k by omega] at h2
    change 2 * tri (k + 1 + 1) = (k + 2) * (k + 1) at h1
    omega

theorem tri_mono {a b : Nat} (h : a ≤ b) : tri a ≤ tri b := by
  induction b with
  | zero =>
    have : a = 0 := by omega
    subst this; exact Nat.le_refl 0
  | succ b ih =>
    by_cases h' : a ≤ b
    · have := ih h'; rw [tri_succ]; omega
    · have : a = b + 1 := by omega
      subst this; exact Nat.le_refl _

/-- Repaired monotonicity of `a(a-1)/2` without external library lemmas. -/
theorem deficit_mono_left {a1 a2 : Nat} (h : a1 ≤ a2) :
    a1 * (a1 - 1) / 2 ≤ a2 * (a2 - 1) / 2 :=
  tri_mono h

theorem tri_step_le {a u : Nat} (hu : u ≤ a) : tri (u + 1) ≤ tri a + (2 * u - a) := by
  by_cases h : u = a
  · subst h; rw [tri_succ]; omega
  · have := tri_mono (show u + 1 ≤ a by omega); omega

theorem tri_zero_le {a u s : Nat} (hu : u ≤ a) : tri u ≤ tri a + (2 * u - a - s) := by
  have := tri_mono hu; omega

theorem tri_R_le {a u : Nat} (hu : u ≤ a) : tri (u + 1) ≤ tri (a + 1) + (2 * u - a) := by
  have := tri_mono (show u + 1 ≤ a + 1 by omega); omega

theorem tri_R_s1_le {a u : Nat} (hu : u ≤ a) : tri u ≤ tri (a + 1) + (2 * u - a - 1) := by
  have := tri_mono (show u ≤ a + 1 by omega); omega

theorem tri_step_lt_of_not_tight {a u : Nat} (ha : 2 ≤ a) (hu : u ≤ a)
    (hnt : ¬ tight1D a u) : tri (u + 1) + 1 ≤ tri a + (2 * u - a) := by
  by_cases h1 : u = a
  · subst h1
    exfalso; apply hnt
    by_cases ha2 : u = 2
    · exact Or.inl ⟨ha2, Or.inr ha2⟩
    · exact Or.inr ⟨by omega, rfl⟩
  · by_cases h2 : u + 1 = a
    · have ha3 : 3 ≤ a := by
        by_cases ha2 : a = 2
        · exfalso; apply hnt; exact Or.inl ⟨ha2, Or.inl (by omega)⟩
        · omega
      rw [h2]; omega
    · have hle : tri (u + 1) ≤ tri (a - 1) := tri_mono (by omega)
      have hsucc : tri a = tri (a - 1) + (a - 1) := by
        have := tri_succ (a - 1); rw [show a - 1 + 1 = a by omega] at this; exact this
      omega

theorem tri_zero_shift_lt {a u s : Nat} (ha : 2 ≤ a) (hu : u ≤ a) (hs : s ≤ 1) :
    tri u + 1 ≤ tri a + (2 * u - a - s) := by
  by_cases h : u = a
  · subst h; omega
  · have hle : tri u ≤ tri (a - 1) := tri_mono (by omega)
    have hsucc : tri a = tri (a - 1) + (a - 1) := by
      have := tri_succ (a - 1); rw [show a - 1 + 1 = a by omega] at this; exact this
    omega

theorem tri_R_lt {a u : Nat} (ha : 1 ≤ a) (hu : u ≤ a) :
    tri (u + 1) + 1 ≤ tri (a + 1) + (2 * u - a) := by
  by_cases h : u = a
  · subst h; omega
  · have hle : tri (u + 1) ≤ tri a := tri_mono (by omega)
    have hs := tri_succ a; omega

theorem tri_R_s1_lt {a u : Nat} (ha : 1 ≤ a) (hu : u ≤ a) :
    tri u + 1 ≤ tri (a + 1) + (2 * u - a - 1) := by
  have hle : tri u ≤ tri a := tri_mono hu
  rw [tri_succ]; omega

theorem tri_tight_eq {a u : Nat} (ht : tight1D a u) :
    tri (u + 1) = tri a + (2 * u - a) := by
  rcases ht with ⟨rfl, rfl | rfl⟩ | ⟨_, rfl⟩
  · decide
  · decide
  · rw [tri_succ]; omega

/-- Deficit `d(P, a, c) = a(a-1)/2 + c(c-1)/2`, `d(R, a, c) = a(a+1)/2 + c(c-1)/2`. -/
def deficit (g : Gen) : Nat :=
  match g.typ with
  | .P => tri g.a + tri g.c
  | .R => tri (g.a + 1) + tri g.c

def deficitP (a c : Nat) : Nat := a * (a - 1) / 2 + c * (c - 1) / 2

theorem deficit_P_eq (a c : Nat) : deficit ⟨.P, a, c⟩ = deficitP a c := rfl

/-- Generic divisibility helper for one `termVal` given pure-`Nat` axis bounds. -/
theorem pow2_dvd_termVal {b : Nat} (hb : b % 2 = 0) (e f : Nat) (row col : Gen)
    (coeff sx sy : Nat) (styp : GenType) (da dc k : Nat)
    (hsx : sx = 0 ∨ sx = 1) (hsy : sy = 0 ∨ sy = 1)
    (hbound : col.typ = styp → da ≤ col.a → dc ≤ col.c →
      col.a - da ≤ row.a → col.c - dc ≤ row.c →
      k ≤ (2 * (col.a - da) - row.a - sx) + (2 * (col.c - dc) - row.c - sy)) :
    2 ^ k ∣ termVal b e f row col coeff sx sy styp da dc := by
  unfold termVal
  by_cases hcond : col.typ = styp ∧ da ≤ col.a ∧ dc ≤ col.c
  · simp only [hcond, ite_true]
    rcases hcond with ⟨htyp, hda, hdc⟩
    by_cases hua : col.a - da ≤ row.a
    · by_cases hvc : col.c - dc ≤ row.c
      · have hx : 2 ^ (2 * (col.a - da) - row.a - sx) ∣ cCoeff b row.a sx e (col.a - da) := by
          rcases hsx with rfl | rfl
          · rw [Nat.sub_zero]; exact pow2_dvd_cCoeff_s0 hb row.a e (col.a - da)
          · exact pow2_dvd_cCoeff_s1 hb row.a e (col.a - da)
        have hy : 2 ^ (2 * (col.c - dc) - row.c - sy) ∣ cCoeff b row.c sy f (col.c - dc) := by
          rcases hsy with rfl | rfl
          · rw [Nat.sub_zero]; exact pow2_dvd_cCoeff_s0 hb row.c f (col.c - dc)
          · exact pow2_dvd_cCoeff_s1 hb row.c f (col.c - dc)
        have hxy : 2 ^ ((2 * (col.a - da) - row.a - sx) + (2 * (col.c - dc) - row.c - sy)) ∣
            coeff * cCoeff b row.a sx e (col.a - da) * cCoeff b row.c sy f (col.c - dc) := by
          rw [Nat.pow_add, Nat.mul_assoc]
          exact dvd_mul_left_nat coeff (mul_dvd_mul_nat hx hy)
        exact dvd_trans_nat (pow2_dvd_pow2 (hbound htyp hda hdc hua hvc)) hxy
      · rw [cCoeff_eq_zero_of_lt b row.c sy f (col.c - dc) (by omega), Nat.mul_zero]
        exact dvd_zero_nat _
    · rw [cCoeff_eq_zero_of_lt b row.a sx e (col.a - da) (by omega), Nat.mul_zero, Nat.zero_mul]
      exact dvd_zero_nat _
  · simp only [hcond, ite_false]; exact dvd_zero_nat _

/-- **Lemma `deficit_val`:** for every even `b`, every `(e, f)`, and every pair of generators
    `(row, col)`, `2^(deficit col - deficit row)` divides `M_entry b e f row col`. -/
theorem deficit_val {b : Nat} (hb : b % 2 = 0) (e f : Nat) (row col : Gen) :
    2 ^ (deficit col - deficit row) ∣ M_entry b e f row col := by
  rcases row with ⟨typ, a, c⟩
  rcases col with ⟨styp, α, γ⟩
  cases typ
  · -- row = P(a, c)
    unfold M_entry
    refine dvd_add_nat (dvd_add_nat (dvd_add_nat (dvd_add_nat (dvd_add_nat (dvd_add_nat ?_ ?_) ?_) ?_) ?_) ?_) ?_
    · exact pow2_dvd_termVal hb e f _ _ _ _ _ _ _ _ _ (Or.inl rfl) (Or.inl rfl) fun htyp _ _ hua hvc => by
        subst htyp; unfold deficit; dsimp only at *
        have h1 := tri_zero_le (s := 0) hua; have h2 := tri_zero_le (s := 0) hvc
        try rw [Nat.sub_zero] at h1; try rw [Nat.sub_zero] at h2; omg
    · exact pow2_dvd_termVal hb e f _ _ _ _ _ _ _ _ _ (Or.inl rfl) (Or.inl rfl) fun htyp _ hdc hua hvc => by
        subst htyp; unfold deficit; dsimp only at *
        have h1 := tri_step_le hua; have h2 := tri_step_le hvc
        try rw [show α - 0 = α by omg] at h1; rw [show γ - 1 + 1 = γ by omg] at h2; omg
    · exact pow2_dvd_termVal hb e f _ _ _ _ _ _ _ _ _ (Or.inl rfl) (Or.inl rfl) fun htyp hda hdc hua hvc => by
        subst htyp; unfold deficit; dsimp only at *
        have h1 := tri_step_le hua; have h2 := tri_step_le hvc
        rw [show α - 1 + 1 = α by omg] at h1; rw [show γ - 1 + 1 = γ by omg] at h2; omg
    · exact pow2_dvd_termVal hb e f _ _ _ _ _ _ _ _ _ (Or.inr rfl) (Or.inl rfl) fun htyp _ hdc hua hvc => by
        subst htyp; unfold deficit; dsimp only at *
        have h1 := tri_zero_le (s := 1) hua; have h2 := tri_step_le hvc
        try rw [show α - 0 = α by omg] at h1; rw [show γ - 1 + 1 = γ by omg] at h2; omg
    · exact pow2_dvd_termVal hb e f _ _ _ _ _ _ _ _ _ (Or.inl rfl) (Or.inr rfl) fun htyp _ _ hua hvc => by
        subst htyp; unfold deficit; dsimp only at *
        have h1 := tri_step_le hua; have h2 := tri_zero_le (s := 1) hvc
        try rw [show α - 0 = α by omg] at h1; try rw [show γ - 0 = γ by omg] at h2; omg
    · exact pow2_dvd_termVal hb e f _ _ _ _ _ _ _ _ _ (Or.inl rfl) (Or.inr rfl) fun htyp hda _ hua hvc => by
        subst htyp; unfold deficit; dsimp only at *
        have h1 := tri_step_le hua; have h2 := tri_zero_le (s := 1) hvc
        rw [show α - 1 + 1 = α by omg] at h1; try rw [show γ - 0 = γ by omg] at h2; omg
    · exact pow2_dvd_termVal hb e f _ _ _ _ _ _ _ _ _ (Or.inr rfl) (Or.inr rfl) fun htyp _ _ hua hvc => by
        subst htyp; unfold deficit; dsimp only at *
        have h1 := tri_zero_le (s := 1) hua; have h2 := tri_zero_le (s := 1) hvc
        try rw [show α - 0 = α by omg] at h1; try rw [show γ - 0 = γ by omg] at h2; omg
  · -- row = R(a, c)
    unfold M_entry
    refine dvd_add_nat (dvd_add_nat ?_ ?_) ?_
    · exact pow2_dvd_termVal hb e f _ _ _ _ _ _ _ _ _ (Or.inl rfl) (Or.inl rfl) fun htyp _ _ hua hvc => by
        subst htyp; unfold deficit; dsimp only at *
        have h1 := tri_R_le hua; have h2 := tri_zero_le (s := 0) hvc
        try rw [show α - 0 = α by omg] at h1; try rw [show γ - 0 = γ by omg] at h2; omg
    · exact pow2_dvd_termVal hb e f _ _ _ _ _ _ _ _ _ (Or.inl rfl) (Or.inl rfl) fun htyp hda _ hua hvc => by
        subst htyp; unfold deficit; dsimp only at *
        have h1 := tri_R_le hua; have h2 := tri_zero_le (s := 0) hvc
        rw [show α - 1 + 1 = α by omg] at h1; try rw [show γ - 0 = γ by omg] at h2; omg
    · exact pow2_dvd_termVal hb e f _ _ _ _ _ _ _ _ _ (Or.inr rfl) (Or.inl rfl) fun htyp _ _ hua hvc => by
        subst htyp; unfold deficit; dsimp only at *
        have h1 := tri_R_s1_le hua; have h2 := tri_zero_le (s := 0) hvc
        try rw [show α - 0 = α by omg] at h1; try rw [show γ - 0 = γ by omg] at h2; omg

/-- Rescaled mod-2 entry `M̃_{e,f}[row, col]` on `K_K`. -/
def rescaledBit (b e f : Nat) (row col : Gen) : Bool :=
  if deficit row ≤ deficit col then
    (M_entry b e f row col / 2 ^ (deficit col - deficit row)) % 2 == 1
  else false

/-- Every `R`-row with `deficit ≥ 1` vanishes identically mod 2 on `K_K`. -/
theorem rescaledBit_R_eq_false {b : Nat} (hb : b % 2 = 0) (e f a c : Nat)
    (hd : 1 ≤ deficit ⟨.R, a, c⟩) (col : Gen) :
    rescaledBit b e f ⟨.R, a, c⟩ col = false := by
  unfold rescaledBit
  by_cases hle : deficit ⟨.R, a, c⟩ ≤ deficit col
  · simp only [hle, ite_true]
    have ha_or_c : 1 ≤ a ∨ 2 ≤ c := by
      unfold deficit at hd
      by_cases ha : 1 ≤ a
      · exact Or.inl ha
      · right
        have ha0 : a = 0 := by omg
        subst ha0
        by_cases hc : 2 ≤ c
        · exact hc
        · cases c with
          | zero =>
            change 1 ≤ tri 1 + tri 0 at hd
            exact absurd hd (by decide)
          | succ c' =>
            have hc0 : c' = 0 := by omg
            subst hc0
            change 1 ≤ tri 1 + tri 1 at hd
            exact absurd hd (by decide)
    have hdiv : 2 ^ (deficit col - deficit ⟨.R, a, c⟩ + 1) ∣ M_entry b e f ⟨.R, a, c⟩ col := by
      rcases col with ⟨styp, α, γ⟩
      unfold M_entry
      refine dvd_add_nat (dvd_add_nat ?_ ?_) ?_
      · exact pow2_dvd_termVal hb e f _ _ _ _ _ _ _ _ _ (Or.inl rfl) (Or.inl rfl) fun htyp _ _ hua hvc => by
          subst htyp; unfold deficit at hle ⊢; dsimp only at *
          rcases ha_or_c with ha | hc
          · have h1 := tri_R_lt ha hua; have h2 := tri_zero_le (s := 0) hvc
            try rw [show α - 0 = α by omg] at h1; try rw [show γ - 0 = γ by omg] at h2; omg
          · have h1 := tri_R_le hua; have h2 := tri_zero_shift_lt hc hvc (s := 0) (by omg)
            try rw [show α - 0 = α by omg] at h1; try rw [show γ - 0 = γ by omg] at h2; omg
      · exact pow2_dvd_termVal hb e f _ _ _ _ _ _ _ _ _ (Or.inl rfl) (Or.inl rfl) fun htyp hda _ hua hvc => by
          subst htyp; unfold deficit at hle ⊢; dsimp only at *
          rcases ha_or_c with ha | hc
          · have h1 := tri_R_lt ha hua; have h2 := tri_zero_le (s := 0) hvc
            rw [show α - 1 + 1 = α by omg] at h1; try rw [show γ - 0 = γ by omg] at h2; omg
          · have h1 := tri_R_le hua; have h2 := tri_zero_shift_lt hc hvc (s := 0) (by omg)
            rw [show α - 1 + 1 = α by omg] at h1; try rw [show γ - 0 = γ by omg] at h2; omg
      · exact pow2_dvd_termVal hb e f _ _ _ _ _ _ _ _ _ (Or.inr rfl) (Or.inl rfl) fun htyp _ _ hua hvc => by
          subst htyp; unfold deficit at hle ⊢; dsimp only at *
          rcases ha_or_c with ha | hc
          · have h1 := tri_R_s1_lt ha hua; have h2 := tri_zero_le (s := 0) hvc
            try rw [show α - 0 = α by omg] at h1; try rw [show γ - 0 = γ by omg] at h2; omg
          · have h1 := tri_R_s1_le hua; have h2 := tri_zero_shift_lt hc hvc (s := 0) (by omg)
            try rw [show α - 0 = α by omg] at h1; try rw [show γ - 0 = γ by omg] at h2; omg
    have hm := div_pow2_mod2_zero hdiv
    rw [hm]; rfl
  · simp only [hle, ite_false]

/-- Predicate stating that `(α, γ)` lies in the 4-branch tight image of `(a, c)` under Theorem 3. -/
def inTightImage (a c α γ : Nat) : Prop :=
  (a = 2 ∧ c = 2 ∧ (α = 2 ∨ α = 3) ∧ (γ = 2 ∨ γ = 3)) ∨
  (a = 2 ∧ c ≥ 3 ∧ (α = 2 ∨ α = 3) ∧ γ = c + 1) ∨
  (a ≥ 3 ∧ c = 2 ∧ α = a + 1 ∧ (γ = 2 ∨ γ = 3)) ∨
  (a ≥ 3 ∧ c ≥ 3 ∧ α = a + 1 ∧ γ = c + 1)

theorem inTightImage_iff_tight1D {a c α γ : Nat} (ha : 2 ≤ a) (hc : 2 ≤ c) :
    inTightImage a c α γ ↔ (1 ≤ α ∧ 1 ≤ γ ∧ tight1D a (α - 1) ∧ tight1D c (γ - 1)) := by
  constructor
  · intro h
    rcases h with ⟨rfl, rfl, h1, h2⟩ | ⟨rfl, hc3, h1, rfl⟩ | ⟨ha3, rfl, rfl, h2⟩ | ⟨ha3, hc3, rfl, rfl⟩
    · refine ⟨by omg, by omg, Or.inl ⟨rfl, by omg⟩, Or.inl ⟨rfl, by omg⟩⟩
    · refine ⟨by omg, by omg, Or.inl ⟨rfl, by omg⟩, Or.inr ⟨hc3, by omg⟩⟩
    · refine ⟨by omg, by omg, Or.inr ⟨ha3, by omg⟩, Or.inl ⟨rfl, by omg⟩⟩
    · refine ⟨by omg, by omg, Or.inr ⟨ha3, by omg⟩, Or.inr ⟨hc3, by omg⟩⟩
  · rintro ⟨hα, hγ, ht1, ht2⟩
    rcases ht1 with ⟨rfl, h1⟩ | ⟨ha3, h1⟩ <;> rcases ht2 with ⟨rfl, h2⟩ | ⟨hc3, h2⟩
    · exact Or.inl ⟨rfl, rfl, by omg, by omg⟩
    · exact Or.inr (Or.inl ⟨rfl, hc3, by omg, by omg⟩)
    · exact Or.inr (Or.inr (Or.inl ⟨ha3, rfl, by omg, by omg⟩))
    · exact Or.inr (Or.inr (Or.inr ⟨ha3, hc3, by omg, by omg⟩))

/-- **Theorem 3 tight-image parity rule**, derived directly from `M_entry` for all `b % 4 = 2`,
    all `e, f`, all `a ≥ 2, c ≥ 2`, and all `col`. -/
theorem rescaledBit_P_tight {b : Nat} (hb : b % 4 = 2) (e f a c : Nat)
    (ha : 2 ≤ a) (hc : 2 ≤ c) (col : Gen) :
    rescaledBit b e f ⟨.P, a, c⟩ col = true ↔
      match col.typ with
      | .P => inTightImage a c col.a col.c
      | .R => inTightImage a c (col.a + 1) col.c := by
  have hb2 : b % 2 = 0 := by omg
  have hbeta_odd : (b - 1) % 2 = 1 := by omg
  rcases col with ⟨styp, α, γ⟩
  -- For any `hle : deficit ⟨.P, a, c⟩ ≤ deficit ⟨styp, α, γ⟩`, the 5 non-tight P-terms
  -- are always divisible by `2^(shift + 1)`.
  have h5 : ∀ (hle : deficit ⟨.P, a, c⟩ ≤ deficit ⟨styp, α, γ⟩),
      let shift := deficit ⟨styp, α, γ⟩ - deficit ⟨.P, a, c⟩
      2 ^ (shift + 1) ∣ termVal b e f ⟨.P, a, c⟩ ⟨styp, α, γ⟩ 1 0 0 .P 0 0 ∧
      2 ^ (shift + 1) ∣ termVal b e f ⟨.P, a, c⟩ ⟨styp, α, γ⟩ (b - 1) 1 0 .P 0 1 ∧
      2 ^ (shift + 1) ∣ termVal b e f ⟨.P, a, c⟩ ⟨styp, α, γ⟩ 1 0 1 .R 0 0 ∧
      2 ^ (shift + 1) ∣ termVal b e f ⟨.P, a, c⟩ ⟨styp, α, γ⟩ (b - 1) 0 1 .P 1 0 ∧
      2 ^ (shift + 1) ∣ termVal b e f ⟨.P, a, c⟩ ⟨styp, α, γ⟩ 1 1 1 .P 0 0 := by
    intro hle
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · exact pow2_dvd_termVal hb2 e f _ _ _ _ _ _ _ _ _ (Or.inl rfl) (Or.inl rfl) fun htyp _ _ hua hvc => by
        subst htyp; unfold deficit at hle ⊢; dsimp only at *
        have h1 := tri_zero_shift_lt ha hua (s := 0) (by omg); have h2 := tri_zero_le (s := 0) hvc
        try rw [show α - 0 = α by omg] at h1; try rw [show γ - 0 = γ by omg] at h2; omg
    · exact pow2_dvd_termVal hb2 e f _ _ _ _ _ _ _ _ _ (Or.inr rfl) (Or.inl rfl) fun htyp _ hdc hua hvc => by
        subst htyp; unfold deficit at hle ⊢; dsimp only at *
        have h1 := tri_zero_shift_lt ha hua (s := 1) (by omg); have h2 := tri_step_le hvc
        try rw [show α - 0 = α by omg] at h1; rw [show γ - 1 + 1 = γ by omg] at h2; omg
    · exact pow2_dvd_termVal hb2 e f _ _ _ _ _ _ _ _ _ (Or.inl rfl) (Or.inr rfl) fun htyp _ _ hua hvc => by
        subst htyp; unfold deficit at hle ⊢; dsimp only at *
        have h1 := tri_step_le hua; have h2 := tri_zero_shift_lt hc hvc (s := 1) (by omg)
        try rw [show α - 0 = α by omg] at h1; try rw [show γ - 0 = γ by omg] at h2; omg
    · exact pow2_dvd_termVal hb2 e f _ _ _ _ _ _ _ _ _ (Or.inl rfl) (Or.inr rfl) fun htyp hda _ hua hvc => by
        subst htyp; unfold deficit at hle ⊢; dsimp only at *
        have h1 := tri_step_le hua; have h2 := tri_zero_shift_lt hc hvc (s := 1) (by omg)
        rw [show α - 1 + 1 = α by omg] at h1; try rw [show γ - 0 = γ by omg] at h2; omg
    · exact pow2_dvd_termVal hb2 e f _ _ _ _ _ _ _ _ _ (Or.inr rfl) (Or.inr rfl) fun htyp _ _ hua hvc => by
        subst htyp; unfold deficit at hle ⊢; dsimp only at *
        have h1 := tri_zero_shift_lt ha hua (s := 1) (by omg); have h2 := tri_zero_le (s := 1) hvc
        try rw [show α - 0 = α by omg] at h1; try rw [show γ - 0 = γ by omg] at h2; omg
  cases styp
  · -- col = P(α, γ)
    rw [inTightImage_iff_tight1D ha hc]
    by_cases ht : 1 ≤ α ∧ 1 ≤ γ ∧ tight1D a (α - 1) ∧ tight1D c (γ - 1)
    · rcases ht with ⟨hα, hγ, ht1, ht2⟩
      have heq1 := tri_tight_eq ht1
      have heq2 := tri_tight_eq ht2
      rw [show α - 1 + 1 = α by omg] at heq1
      rw [show γ - 1 + 1 = γ by omg] at heq2
      have hle : deficit ⟨.P, a, c⟩ ≤ deficit ⟨.P, α, γ⟩ := by unfold deficit; omg
      have hshift : deficit ⟨.P, α, γ⟩ - deficit ⟨.P, a, c⟩ =
          (2 * (α - 1) - a) + (2 * (γ - 1) - c) := by unfold deficit; omg
      rcases h5 hle with ⟨d1, d4, d5, d6, d7⟩
      have d2 : termVal b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ (b - 1) 0 0 .R 0 1 = 0 := by
        unfold termVal; split <;> first | (rename_i h; cases h.1; done) | rfl
      rcases cCoeff_tight_factor hb e ht1 with ⟨qx, hqx, hqx_odd⟩
      rcases cCoeff_tight_factor hb f ht2 with ⟨qy, hqy, hqy_odd⟩
      obtain ⟨sh, hsh⟩ : ∃ sh, sh = deficit ⟨.P, α, γ⟩ - deficit ⟨.P, a, c⟩ := ⟨_, rfl⟩
      rw [← hsh] at hshift d1 d4 d5 d6 d7
      have hother : 2 ^ (sh + 1) ∣
          (termVal b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ 1 0 0 .P 0 0 +
           termVal b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ (b - 1) 0 0 .R 0 1 +
           termVal b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ (b - 1) 1 0 .P 0 1 +
           termVal b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ 1 0 1 .R 0 0 +
           termVal b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ (b - 1) 0 1 .P 1 0 +
           termVal b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ 1 1 1 .P 0 0) := by
        rw [d2]; exact dvd_add_nat (dvd_add_nat (dvd_add_nat (dvd_add_nat (dvd_add_nat d1 (dvd_zero_nat _)) d4) d5) d6) d7
      rcases hother with ⟨rest, hrest⟩
      have ht3 : termVal b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ ((b - 1) * (b - 1)) 0 0 .P 1 1 =
          2 ^ sh * (((b - 1) * (b - 1)) * (qx * qy)) := by
        unfold termVal
        have hcond : GenType.P = GenType.P ∧ 1 ≤ α ∧ 1 ≤ γ := ⟨rfl, hα, hγ⟩
        dsimp only
        rw [if_pos hcond, hqx, hqy, hshift, Nat.pow_add, mul_rearrange]
      have hM : M_entry b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ =
          2 ^ sh * (((b - 1) * (b - 1)) * (qx * qy) + 2 * rest) := by
        have hre : M_entry b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ =
            termVal b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ ((b - 1) * (b - 1)) 0 0 .P 1 1 +
            (termVal b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ 1 0 0 .P 0 0 +
             termVal b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ (b - 1) 0 0 .R 0 1 +
             termVal b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ (b - 1) 1 0 .P 0 1 +
             termVal b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ 1 0 1 .R 0 0 +
             termVal b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ (b - 1) 0 1 .P 1 0 +
             termVal b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ 1 1 1 .P 0 0) := by
          unfold M_entry; omg
        rw [hre, ht3, hrest, Nat.pow_succ, Nat.mul_assoc (2 ^ sh) 2 rest, ← Nat.mul_add]
      have hodd : (((b - 1) * (b - 1)) * (qx * qy) + 2 * rest) % 2 = 1 := by
        have hq : (((b - 1) * (b - 1)) * (qx * qy)) % 2 = 1 :=
          mul_odd (mul_odd hbeta_odd hbeta_odd) (mul_odd hqx_odd hqy_odd)
        omg
      have hbit : rescaledBit b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ = true := by
        unfold rescaledBit
        simp only [hle, ite_true]
        rw [← hsh]
        rw [hM, mul_div_cancel_pow2, hodd]; rfl
      exact ⟨fun _ => ⟨hα, hγ, ht1, ht2⟩, fun _ => hbit⟩
    · -- Not tight: `rescaledBit = false`
      have hbit : rescaledBit b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ = false := by
        unfold rescaledBit
        by_cases hle : deficit ⟨.P, a, c⟩ ≤ deficit ⟨.P, α, γ⟩
        · simp only [hle, ite_true]
          rcases h5 hle with ⟨d1, d4, d5, d6, d7⟩
          have hz2 : termVal b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ (b - 1) 0 0 .R 0 1 = 0 := by
            unfold termVal; split <;> first | (rename_i h; cases h.1; done) | rfl
          have d2 : 2 ^ (deficit ⟨.P, α, γ⟩ - deficit ⟨.P, a, c⟩ + 1) ∣
              termVal b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ (b - 1) 0 0 .R 0 1 := by
            rw [hz2]; exact dvd_zero_nat _
          have d3 : 2 ^ (deficit ⟨.P, α, γ⟩ - deficit ⟨.P, a, c⟩ + 1) ∣
              termVal b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ ((b - 1) * (b - 1)) 0 0 .P 1 1 := by
            exact pow2_dvd_termVal hb2 e f _ _ _ _ _ _ _ _ _ (Or.inl rfl) (Or.inl rfl) fun _ hda hdc hua hvc => by
              unfold deficit at hle ⊢
              by_cases ht1 : tight1D a (α - 1)
              · have hnt2 : ¬ tight1D c (γ - 1) := fun ht2 => ht ⟨hda, hdc, ht1, ht2⟩
                have h1 := tri_step_le hua; have h2 := tri_step_lt_of_not_tight hc hvc hnt2
                rw [show α - 1 + 1 = α by omg] at h1; rw [show γ - 1 + 1 = γ by omg] at h2; omg
              · have h1 := tri_step_lt_of_not_tight ha hua ht1; have h2 := tri_step_le hvc
                rw [show α - 1 + 1 = α by omg] at h1; rw [show γ - 1 + 1 = γ by omg] at h2; omg
          have hdiv : 2 ^ (deficit ⟨.P, α, γ⟩ - deficit ⟨.P, a, c⟩ + 1) ∣
              M_entry b e f ⟨.P, a, c⟩ ⟨.P, α, γ⟩ := by
            unfold M_entry
            exact dvd_add_nat (dvd_add_nat (dvd_add_nat (dvd_add_nat (dvd_add_nat (dvd_add_nat d1 d2) d3) d4) d5) d6) d7
          rw [div_pow2_mod2_zero hdiv]; rfl
        · simp only [hle, ite_false]
      rw [hbit]; exact ⟨fun h => Bool.noConfusion h, fun h => False.elim (ht h)⟩
  · -- col = R(α, γ)
    dsimp only
    rw [inTightImage_iff_tight1D ha hc]
    have hiff : (1 ≤ α + 1 ∧ 1 ≤ γ ∧ tight1D a (α + 1 - 1) ∧ tight1D c (γ - 1)) ↔
        (1 ≤ γ ∧ tight1D a α ∧ tight1D c (γ - 1)) := by
      rw [show α + 1 - 1 = α by omg]
      exact ⟨fun ⟨_, h2, h3, h4⟩ => ⟨h2, h3, h4⟩, fun ⟨h2, h3, h4⟩ => ⟨by omg, h2, h3, h4⟩⟩
    refine Iff.trans (b := 1 ≤ γ ∧ tight1D a α ∧ tight1D c (γ - 1)) ?_ hiff.symm
    by_cases ht : 1 ≤ γ ∧ tight1D a α ∧ tight1D c (γ - 1)
    · rcases ht with ⟨hγ, ht1, ht2⟩
      have heq1 := tri_tight_eq ht1
      have heq2 := tri_tight_eq ht2
      rw [show γ - 1 + 1 = γ by omg] at heq2
      have hle : deficit ⟨.P, a, c⟩ ≤ deficit ⟨.R, α, γ⟩ := by unfold deficit; omg
      have hshift : deficit ⟨.R, α, γ⟩ - deficit ⟨.P, a, c⟩ =
          (2 * α - a) + (2 * (γ - 1) - c) := by unfold deficit; omg
      rcases h5 hle with ⟨d1, d4, d5, d6, d7⟩
      have d3 : termVal b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ ((b - 1) * (b - 1)) 0 0 .P 1 1 = 0 := by
        unfold termVal; split <;> first | (rename_i h; cases h.1; done) | rfl
      rcases cCoeff_tight_factor hb e ht1 with ⟨qx, hqx, hqx_odd⟩
      rcases cCoeff_tight_factor hb f ht2 with ⟨qy, hqy, hqy_odd⟩
      obtain ⟨sh, hsh⟩ : ∃ sh, sh = deficit ⟨.R, α, γ⟩ - deficit ⟨.P, a, c⟩ := ⟨_, rfl⟩
      rw [← hsh] at hshift d1 d4 d5 d6 d7
      have hother : 2 ^ (sh + 1) ∣
          (termVal b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ 1 0 0 .P 0 0 +
           termVal b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ ((b - 1) * (b - 1)) 0 0 .P 1 1 +
           termVal b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ (b - 1) 1 0 .P 0 1 +
           termVal b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ 1 0 1 .R 0 0 +
           termVal b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ (b - 1) 0 1 .P 1 0 +
           termVal b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ 1 1 1 .P 0 0) := by
        rw [d3]; exact dvd_add_nat (dvd_add_nat (dvd_add_nat (dvd_add_nat (dvd_add_nat d1 (dvd_zero_nat _)) d4) d5) d6) d7
      rcases hother with ⟨rest, hrest⟩
      have ht2_val : termVal b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ (b - 1) 0 0 .R 0 1 =
          2 ^ sh * ((b - 1) * (qx * qy)) := by
        unfold termVal
        have hcond : GenType.R = GenType.R ∧ 0 ≤ α ∧ 1 ≤ γ := ⟨rfl, Nat.zero_le α, hγ⟩
        dsimp only
        rw [if_pos hcond, Nat.sub_zero, hqx, hqy, hshift, Nat.pow_add, mul_rearrange]
      have hM : M_entry b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ =
          2 ^ sh * ((b - 1) * (qx * qy) + 2 * rest) := by
        have hre : M_entry b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ =
            termVal b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ (b - 1) 0 0 .R 0 1 +
            (termVal b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ 1 0 0 .P 0 0 +
             termVal b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ ((b - 1) * (b - 1)) 0 0 .P 1 1 +
             termVal b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ (b - 1) 1 0 .P 0 1 +
             termVal b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ 1 0 1 .R 0 0 +
             termVal b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ (b - 1) 0 1 .P 1 0 +
             termVal b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ 1 1 1 .P 0 0) := by
          unfold M_entry; omg
        rw [hre, ht2_val, hrest, Nat.pow_succ, Nat.mul_assoc (2 ^ sh) 2 rest, ← Nat.mul_add]
      have hodd : ((b - 1) * (qx * qy) + 2 * rest) % 2 = 1 := by
        have hq : ((b - 1) * (qx * qy)) % 2 = 1 :=
          mul_odd hbeta_odd (mul_odd hqx_odd hqy_odd)
        omg
      have hbit : rescaledBit b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ = true := by
        unfold rescaledBit
        simp only [hle, ite_true]
        rw [← hsh]
        rw [hM, mul_div_cancel_pow2, hodd]; rfl
      exact ⟨fun _ => ⟨hγ, ht1, ht2⟩, fun _ => hbit⟩
    · have hbit : rescaledBit b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ = false := by
        unfold rescaledBit
        by_cases hle : deficit ⟨.P, a, c⟩ ≤ deficit ⟨.R, α, γ⟩
        · simp only [hle, ite_true]
          rcases h5 hle with ⟨d1, d4, d5, d6, d7⟩
          have hz3 : termVal b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ ((b - 1) * (b - 1)) 0 0 .P 1 1 = 0 := by
            unfold termVal; split <;> first | (rename_i h; cases h.1; done) | rfl
          have d3 : 2 ^ (deficit ⟨.R, α, γ⟩ - deficit ⟨.P, a, c⟩ + 1) ∣
              termVal b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ ((b - 1) * (b - 1)) 0 0 .P 1 1 := by
            rw [hz3]; exact dvd_zero_nat _
          have d2 : 2 ^ (deficit ⟨.R, α, γ⟩ - deficit ⟨.P, a, c⟩ + 1) ∣
              termVal b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ (b - 1) 0 0 .R 0 1 := by
            exact pow2_dvd_termVal hb2 e f _ _ _ _ _ _ _ _ _ (Or.inl rfl) (Or.inl rfl) fun _ _ hdc hua hvc => by
              unfold deficit at hle ⊢
              rw [Nat.sub_zero] at hua
              by_cases ht1 : tight1D a α
              · have hnt2 : ¬ tight1D c (γ - 1) := fun ht2 => ht ⟨hdc, ht1, ht2⟩
                have h1 := tri_step_le hua; have h2 := tri_step_lt_of_not_tight hc hvc hnt2
                rw [show γ - 1 + 1 = γ by omg] at h2; omg
              · have h1 := tri_step_lt_of_not_tight ha hua ht1; have h2 := tri_step_le hvc
                rw [show γ - 1 + 1 = γ by omg] at h2; omg
          have hdiv : 2 ^ (deficit ⟨.R, α, γ⟩ - deficit ⟨.P, a, c⟩ + 1) ∣
              M_entry b e f ⟨.P, a, c⟩ ⟨.R, α, γ⟩ := by
            unfold M_entry
            exact dvd_add_nat (dvd_add_nat (dvd_add_nat (dvd_add_nat (dvd_add_nat (dvd_add_nat d1 d2) d3) d4) d5) d6) d7
          rw [div_pow2_mod2_zero hdiv]; rfl
        · simp only [hle, ite_false]
      rw [hbit]; exact ⟨fun h => Bool.noConfusion h, fun h => False.elim (ht h)⟩

/-- Now also close `eP22` global fixed-point invariance for ALL `b % 4 = 2` and ALL `e, f : Nat`! -/
theorem step18_eP22_fixed {b : Nat} (hb : b % 4 = 2) (e f : Nat) :
    step18 b e f eP22 = eP22 := by
  have hb2 : b % 2 = 0 := by omg
  have hdot : ∀ gr, dotGen b e f gr eP22 = mBit b e f gr ⟨.P, 2, 2⟩ := by
    intro gr
    unfold dotGen gens18
    simp only [List.foldl, get18, eP22, and_false_right, and_true_right, xor_false_left, xor_false_right]
  have hbit_eq : ∀ gr, deficit gr < 2 → mBit b e f gr ⟨.P, 2, 2⟩ = false := by
    intro gr hlt
    have hd : 2 ^ (deficit ⟨.P, 2, 2⟩ - deficit gr) ∣ M_entry b e f gr ⟨.P, 2, 2⟩ :=
      deficit_val hb2 e f gr ⟨.P, 2, 2⟩
    have hd2 : deficit ⟨.P, 2, 2⟩ = 2 := rfl
    have h2 : 2 ^ 1 ∣ M_entry b e f gr ⟨.P, 2, 2⟩ :=
      dvd_trans_nat (pow2_dvd_pow2 (by rw [hd2]; omg)) hd
    rcases h2 with ⟨k, hk⟩
    have hm : M_entry b e f gr ⟨.P, 2, 2⟩ % 2 = 0 := by rw [hk, Nat.pow_one]; omg
    unfold mBit; rw [hm]; rfl
  have hP22 : mBit b e f ⟨.P, 2, 2⟩ ⟨.P, 2, 2⟩ = true := by
    have ht := (rescaledBit_P_tight hb e f 2 2 (by omg) (by omg) ⟨.P, 2, 2⟩).mpr
      (Or.inl ⟨rfl, rfl, Or.inl rfl, Or.inl rfl⟩)
    have hd0 : deficit ⟨.P, 2, 2⟩ - deficit ⟨.P, 2, 2⟩ = 0 := rfl
    unfold rescaledBit at ht
    simp only [Nat.le_refl, ite_true, hd0, Nat.pow_zero, div_one_nat] at ht
    exact ht
  have hR12 : mBit b e f ⟨.R, 1, 2⟩ ⟨.P, 2, 2⟩ = false := by
    have hr := rescaledBit_R_eq_false hb2 e f 1 2 (by decide) ⟨.P, 2, 2⟩
    have hle : deficit ⟨.R, 1, 2⟩ ≤ deficit ⟨.P, 2, 2⟩ := by decide
    have hd0 : deficit ⟨.P, 2, 2⟩ - deficit ⟨.R, 1, 2⟩ = 0 := rfl
    unfold rescaledBit at hr
    simp only [hle, ite_true, hd0, Nat.pow_zero, div_one_nat] at hr
    exact hr
  have hR2 : ∀ c, c ≤ 2 → mBit b e f ⟨.R, 2, c⟩ ⟨.P, 2, 2⟩ = false := by
    intro c hc
    have hdiv : 2 ^ 1 ∣ M_entry b e f ⟨.R, 2, c⟩ ⟨.P, 2, 2⟩ := by
      unfold M_entry
      refine dvd_add_nat (dvd_add_nat ?_ ?_) ?_
      · have hz : termVal b e f ⟨.R, 2, c⟩ ⟨.P, 2, 2⟩ 1 0 0 .R 0 0 = 0 := by
          unfold termVal; split <;> first | (rename_i h; cases h.1; done) | rfl
        rw [hz]; exact dvd_zero_nat _
      · exact pow2_dvd_termVal hb2 e f _ _ _ _ _ _ _ _ _ (Or.inl rfl) (Or.inl rfl) fun _ _ _ _ hvc => by omg
      · exact pow2_dvd_termVal hb2 e f _ _ _ _ _ _ _ _ _ (Or.inr rfl) (Or.inl rfl) fun _ _ _ _ hvc => by omg
    rcases hdiv with ⟨k, hk⟩
    have hm : M_entry b e f ⟨.R, 2, c⟩ ⟨.P, 2, 2⟩ % 2 = 0 := by rw [hk, Nat.pow_one]; omg
    unfold mBit; rw [hm]; rfl
  unfold step18
  simp only [hdot]
  rw [hbit_eq ⟨.P, 0, 0⟩ (by decide), hbit_eq ⟨.P, 0, 1⟩ (by decide), hbit_eq ⟨.P, 0, 2⟩ (by decide),
      hbit_eq ⟨.P, 1, 0⟩ (by decide), hbit_eq ⟨.P, 1, 1⟩ (by decide), hbit_eq ⟨.P, 1, 2⟩ (by decide),
      hbit_eq ⟨.P, 2, 0⟩ (by decide), hbit_eq ⟨.P, 2, 1⟩ (by decide), hP22,
      hbit_eq ⟨.R, 0, 0⟩ (by decide), hbit_eq ⟨.R, 0, 1⟩ (by decide), hbit_eq ⟨.R, 0, 2⟩ (by decide),
      hbit_eq ⟨.R, 1, 0⟩ (by decide), hbit_eq ⟨.R, 1, 1⟩ (by decide), hR12,
      hR2 0 (by omg), hR2 1 (by omg), hR2 2 (by omg)]
  rfl

/-! ### Exact partition bijection and `Phi_K` invariance for all `b % 4 = 2` and all `K` -/

/-- Unique preimage `(a, c) ∈ Z_{≥ 2}^2` hitting `(α, γ) ∈ Z_{≥ 2}^2` under Theorem 3. -/
def phiPreimage (α γ : Nat) : Nat × Nat :=
  if α ≤ 3 then
    if γ ≤ 3 then (2, 2) else (2, γ - 1)
  else
    if γ ≤ 3 then (α - 1, 2) else (α - 1, γ - 1)

/-- Repaired membership proof (no premature `simp` into `inTightImage`). -/
theorem phiPreimage_mem {α γ : Nat} (hα : α ≥ 2) (hγ : γ ≥ 2) :
    inTightImage (phiPreimage α γ).1 (phiPreimage α γ).2 α γ := by
  by_cases ha : α ≤ 3 <;> by_cases hg : γ ≤ 3
  · simp only [phiPreimage, ha, hg, ite_true, ite_false]
    exact Or.inl ⟨rfl, rfl, by omg, by omg⟩
  · simp only [phiPreimage, ha, hg, ite_true, ite_false]
    exact Or.inr (Or.inl ⟨rfl, by omg, by omg, by omg⟩)
  · simp only [phiPreimage, ha, hg, ite_true, ite_false]
    exact Or.inr (Or.inr (Or.inl ⟨by omg, rfl, by omg, by omg⟩))
  · simp only [phiPreimage, ha, hg, ite_true, ite_false]
    exact Or.inr (Or.inr (Or.inr ⟨by omg, by omg, by omg, by omg⟩))

theorem phiPreimage_unique {a c α γ : Nat} (h : inTightImage a c α γ) :
    (a, c) = phiPreimage α γ := by
  unfold phiPreimage
  rcases h with ⟨rfl, rfl, h1, h2⟩ | ⟨rfl, hc, h1, rfl⟩ | ⟨ha, rfl, rfl, h2⟩ | ⟨ha, hc, rfl, rfl⟩
  · have hα : α ≤ 3 := by omg
    have hγ : γ ≤ 3 := by omg
    simp only [hα, hγ, ite_true, ite_false]
  · have hα : α ≤ 3 := by omg
    have hγ : ¬ (c + 1 ≤ 3) := by omg
    simp only [hα, hγ, ite_true, ite_false]
    rfl
  · have hα : ¬ (a + 1 ≤ 3) := by omg
    have hγ : γ ≤ 3 := by omg
    simp only [hα, hγ, ite_true, ite_false]
    rfl
  · have hα : ¬ (a + 1 ≤ 3) := by omg
    have hγ : ¬ (c + 1 ≤ 3) := by omg
    simp only [hα, hγ, ite_true, ite_false]
    rfl

theorem phiPreimage_ge2 {α γ : Nat} (hα : α ≥ 2) (hγ : γ ≥ 2) :
    2 ≤ (phiPreimage α γ).1 ∧ 2 ≤ (phiPreimage α γ).2 := by
  unfold phiPreimage
  by_cases ha : α ≤ 3 <;> by_cases hg : γ ≤ 3 <;> simp only [ha, hg, ite_true, ite_false] <;> exact ⟨by omg, by omg⟩

theorem phiPreimage_deficit_le {α γ : Nat} (hα : α ≥ 2) (hγ : γ ≥ 2) :
    deficitP (phiPreimage α γ).1 (phiPreimage α γ).2 ≤ deficitP α γ := by
  have h1 : (phiPreimage α γ).1 ≤ α := by unfold phiPreimage; split <;> split <;> omg
  have h2 : (phiPreimage α γ).2 ≤ γ := by unfold phiPreimage; split <;> split <;> omg
  unfold deficitP
  exact Nat.add_le_add (deficit_mono_left h1) (deficit_mono_left h2)

/-- Duplicate-free predicate and finite XOR summation lemmas (core library only). -/
inductive NoDup {α : Type} : List α → Prop where
  | nil : NoDup []
  | cons {x : α} {xs : List α} : x ∉ xs → NoDup xs → NoDup (x :: xs)

theorem NoDup.append {α : Type} {xs ys : List α}
    (hx : NoDup xs) (hy : NoDup ys) (hdisj : ∀ z, z ∈ xs → z ∉ ys) :
    NoDup (xs ++ ys) := by
  induction hx with
  | nil => exact hy
  | cons hmem _ ih =>
    apply NoDup.cons
    · intro h
      rcases List.mem_append.mp h with h1 | h2
      · exact hmem h1
      · exact hdisj _ (List.mem_cons.mpr (Or.inl rfl)) h2
    · exact ih (fun z hz => hdisj z (List.mem_cons.mpr (Or.inr hz)))

theorem foldl_xor_all_false {α : Type} (g : α → Bool) :
    ∀ (L : List α) (acc : Bool), (∀ x, x ∈ L → g x = false) →
      L.foldl (fun a x => xor a (g x)) acc = acc := by
  intro L
  induction L with
  | nil => intro acc _; rfl
  | cons x xs ih =>
    intro acc hall
    simp only [List.foldl, hall x (List.mem_cons.mpr (Or.inl rfl)), xor_false_right]
    exact ih acc (fun y hy => hall y (List.mem_cons.mpr (Or.inr hy)))

theorem foldl_xor_unique_true {α : Type} (g : α → Bool) (x0 : α) :
    ∀ (L : List α) (acc : Bool), NoDup L → x0 ∈ L → g x0 = true →
      (∀ x, x ∈ L → g x = true → x = x0) →
      L.foldl (fun a x => xor a (g x)) acc = xor acc true := by
  intro L
  induction L with
  | nil => intro _ _ hmem _ _; cases hmem
  | cons x xs ih =>
    intro acc hnd hmem hg0 huniq
    cases hnd with
    | cons hnotmem hnd' =>
      rcases List.mem_cons.mp hmem with rfl | htail
      · simp only [List.foldl, hg0]
        apply foldl_xor_all_false
        intro y hy
        cases hgy : g y
        · rfl
        · exfalso
          have := huniq y (List.mem_cons.mpr (Or.inr hy)) hgy
          subst this; exact hnotmem hy
      · have hgx : g x = false := by
          cases hgx : g x
          · rfl
          · exfalso
            have := huniq x (List.mem_cons.mpr (Or.inl rfl)) hgx
            subst this; exact hnotmem htail
        simp only [List.foldl, hgx, xor_false_right]
        exact ih acc hnd' htail hg0 (fun y hy hgy => huniq y (List.mem_cons.mpr (Or.inr hy)) hgy)

/-- Explicit duplicate-free enumeration of all generators with `a < N, c < N`. -/
def genRow (typ : GenType) (a : Nat) : Nat → List Gen
  | 0 => []
  | c + 1 => ⟨typ, a, c⟩ :: genRow typ a c

def genGrid (typ : GenType) (N : Nat) : Nat → List Gen
  | 0 => []
  | a + 1 => genRow typ a N ++ genGrid typ N a

def allGens (N : Nat) : List Gen :=
  genGrid .P N N ++ genGrid .R N N

theorem mem_genRow {typ : GenType} {a M : Nat} {g : Gen} :
    g ∈ genRow typ a M ↔ g.typ = typ ∧ g.a = a ∧ g.c < M := by
  induction M with
  | zero => simp [genRow]
  | succ M ih =>
    simp only [genRow, List.mem_cons, ih]
    rcases g with ⟨gt, ga, gc⟩
    constructor
    · rintro (h | ⟨rfl, rfl, hlt⟩)
      · cases h; exact ⟨rfl, rfl, by omg⟩
      · exact ⟨rfl, rfl, by omg⟩
    · rintro ⟨rfl, rfl, hlt⟩
      by_cases he : gc = M
      · subst he; exact Or.inl rfl
      · exact Or.inr ⟨rfl, rfl, by omg⟩

theorem mem_genGrid {typ : GenType} {M A : Nat} {g : Gen} :
    g ∈ genGrid typ M A ↔ g.typ = typ ∧ g.a < A ∧ g.c < M := by
  induction A with
  | zero => simp [genGrid]
  | succ A ih =>
    simp only [genGrid, List.mem_append, mem_genRow, ih]
    constructor
    · rintro (⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩)
      · exact ⟨h1, by omg, h3⟩
      · exact ⟨h1, by omg, h3⟩
    · rintro ⟨h1, h2, h3⟩
      by_cases he : g.a = A
      · exact Or.inl ⟨h1, he, h3⟩
      · exact Or.inr ⟨h1, by omg, h3⟩

theorem mem_allGens {N : Nat} {g : Gen} :
    g ∈ allGens N ↔ g.a < N ∧ g.c < N := by
  simp only [allGens, List.mem_append, mem_genGrid]
  rcases g with ⟨gt, ga, gc⟩
  cases gt <;> simp

theorem nodup_genRow (typ : GenType) (a M : Nat) : NoDup (genRow typ a M) := by
  induction M with
  | zero => exact NoDup.nil
  | succ M ih =>
    apply NoDup.cons _ ih
    intro h
    have := mem_genRow.mp h
    omg

theorem nodup_genGrid (typ : GenType) (M A : Nat) : NoDup (genGrid typ M A) := by
  induction A with
  | zero => exact NoDup.nil
  | succ A ih =>
    apply NoDup.append (nodup_genRow typ A M) ih
    intro z h1 h2
    have hm1 := mem_genRow.mp h1
    have hm2 := mem_genGrid.mp h2
    omg

theorem nodup_allGens (N : Nat) : NoDup (allGens N) := by
  apply NoDup.append (nodup_genGrid .P N N) (nodup_genGrid .R N N)
  intro z h1 h2
  have hm1 := mem_genGrid.mp h1
  have hm2 := mem_genGrid.mp h2
  rw [hm1.1] at hm2
  cases hm2.1

theorem lt_of_tri_lt {a K : Nat} (h : tri a < K) : a < K + 2 := by
  by_cases ha : a < K + 2
  · exact ha
  · exfalso
    have h1 : tri (K + 2) ≤ tri a := tri_mono (by omg)
    have h2 : tri (K + 2) = tri (K + 1) + (K + 1) := tri_succ (K + 1)
    omg

theorem mem_allGens_of_deficit_lt {K : Nat} {g : Gen} (h : deficit g < K) :
    g ∈ allGens (K + 2) := by
  rw [mem_allGens]
  rcases g with ⟨typ, a, c⟩
  cases typ
  · unfold deficit at h
    exact ⟨lt_of_tri_lt (by omg), lt_of_tri_lt (by omg)⟩
  · unfold deficit at h
    dsimp only at h
    have hc1 : tri c < K := by omega
    have ha0 : tri (a + 1) < K := by omega
    have ha1 := lt_of_tri_lt ha0
    exact ⟨by omg, lt_of_tri_lt hc1⟩

/-- Universal conserved parity `Phi_K` supported on `{(P, a, c), (R, a-1, c) : a, c ≥ 2, d < K}`. -/
def phiK (K : Nat) (g : Gen) : Bool :=
  decide (deficit g < K) &&
  match g.typ with
  | .P => decide (2 ≤ g.a ∧ 2 ≤ g.c)
  | .R => decide (1 ≤ g.a ∧ 2 ≤ g.c)

/-- Left action `(Phi_K · M̃_{e,f})(col)` summed over all active generators with `deficit < K`. -/
def applyPhiK (b e f K : Nat) (col : Gen) : Bool :=
  (allGens (K + 2)).foldl (fun acc row => xor acc (phiK K row && rescaledBit b e f row col)) false

/-- **Universal `Phi_K` Invariance (Open Question 4):**
    For every `b ≡ 2 (mod 4)`, every `K`, every `(e, f)`, and every generator `col`
    with `deficit col < K`, `(Phi_K · M̃_{e,f})(col) = Phi_K(col)` mod 2. -/
theorem phiK_invariant {b : Nat} (hb : b % 4 = 2) (e f K : Nat) (col : Gen)
    (hcol : deficit col < K) :
    applyPhiK b e f K col = phiK K col := by
  have hb2 : b % 2 = 0 := by omg
  unfold applyPhiK
  -- Characterize the exact terms in the sum that equal `true`.
  have hterm : ∀ row : Gen,
      (phiK K row && rescaledBit b e f row col) = true ↔
      (row.typ = .P ∧ 2 ≤ row.a ∧ 2 ≤ row.c ∧ deficit row < K ∧
       match col.typ with
       | .P => inTightImage row.a row.c col.a col.c
       | .R => inTightImage row.a row.c (col.a + 1) col.c) := by
    intro row
    rcases row with ⟨rtyp, ra, rc⟩
    cases rtyp
    · constructor
      · intro h
        have h1 : phiK K ⟨.P, ra, rc⟩ = true := bool_and_eq_true_left h
        have h2 : rescaledBit b e f ⟨.P, ra, rc⟩ col = true := bool_and_eq_true_right h
        unfold phiK at h1
        have hdef : deficit ⟨.P, ra, rc⟩ < K := of_dec_true (bool_and_eq_true_left h1)
        have hac : 2 ≤ ra ∧ 2 ≤ rc := of_dec_true (bool_and_eq_true_right h1)
        exact ⟨rfl, hac.1, hac.2, hdef, (rescaledBit_P_tight hb e f ra rc hac.1 hac.2 col).mp h2⟩
      · rintro ⟨_, ha, hc, hdef, hti⟩
        have h1 : phiK K ⟨.P, ra, rc⟩ = true := by
          unfold phiK
          rw [dec_true hdef, dec_true ⟨ha, hc⟩]; rfl
        have h2 : rescaledBit b e f ⟨.P, ra, rc⟩ col = true :=
          (rescaledBit_P_tight hb e f ra rc ha hc col).mpr hti
        rw [h1, h2]; rfl
    · constructor
      · intro h
        have h1 : phiK K ⟨.R, ra, rc⟩ = true := bool_and_eq_true_left h
        have h2 : rescaledBit b e f ⟨.R, ra, rc⟩ col = true := bool_and_eq_true_right h
        unfold phiK at h1
        have hac : 1 ≤ ra ∧ 2 ≤ rc := of_dec_true (bool_and_eq_true_right h1)
        have hd1 : 1 ≤ deficit ⟨.R, ra, rc⟩ := by
          unfold deficit
          have htri : tri 2 ≤ tri (ra + 1) := tri_mono (by omg)
          have htri2 : tri 2 = 1 := rfl
          omg
        rw [rescaledBit_R_eq_false hb2 e f ra rc hd1 col] at h2
        exact Bool.noConfusion h2
      · rintro ⟨h, _⟩; cases h
  -- Split on whether `col` lies in the support of `phiK K`.
  rcases col with ⟨ctyp, α, γ⟩
  cases ctyp
  · -- col = P(α, γ)
    by_cases hsup : 2 ≤ α ∧ 2 ≤ γ
    · have hphi : phiK K ⟨.P, α, γ⟩ = true := by
        unfold phiK; rw [dec_true hcol, dec_true hsup]; rfl
      rw [hphi]
      let p := phiPreimage α γ
      let row0 : Gen := ⟨.P, p.1, p.2⟩
      have hge2 := phiPreimage_ge2 hsup.1 hsup.2
      have hdef0 : deficit row0 < K := by
        have hle := phiPreimage_deficit_le hsup.1 hsup.2
        unfold deficitP at hle
        change tri p.1 + tri p.2 < K
        exact Nat.lt_of_le_of_lt hle hcol
      have hmem0 : row0 ∈ allGens (K + 2) := mem_allGens_of_deficit_lt hdef0
      have hg0 : (phiK K row0 && rescaledBit b e f row0 ⟨.P, α, γ⟩) = true :=
        (hterm row0).mpr ⟨rfl, hge2.1, hge2.2, hdef0, phiPreimage_mem hsup.1 hsup.2⟩
      have huniq : ∀ row, row ∈ allGens (K + 2) →
          (phiK K row && rescaledBit b e f row ⟨.P, α, γ⟩) = true → row = row0 := by
        intro row _ htr
        rcases (hterm row).mp htr with ⟨htyp, _, _, _, hti⟩
        rcases row with ⟨rtyp, ra, rc⟩
        cases htyp
        have hu := phiPreimage_unique hti
        have h1 : ra = p.1 := congrArg Prod.fst hu
        have h2 : rc = p.2 := congrArg Prod.snd hu
        rw [h1, h2]
      exact foldl_xor_unique_true _ row0 (allGens (K + 2)) false (nodup_allGens _) hmem0 hg0 huniq
    · have hphi : phiK K ⟨.P, α, γ⟩ = false := by
        unfold phiK; rw [dec_true hcol, dec_false hsup]; rfl
      rw [hphi]
      apply foldl_xor_all_false
      intro row _
      cases hg : (phiK K row && rescaledBit b e f row ⟨.P, α, γ⟩)
      · rfl
      · exfalso
        rcases (hterm row).mp hg with ⟨_, _, _, _, hti⟩
        rcases hti with ⟨_, _, h1, h2⟩ | ⟨_, _, h1, h2⟩ | ⟨_, _, h1, h2⟩ | ⟨_, _, h1, h2⟩ <;>
          exact hsup ⟨by omg, by omg⟩
  · -- col = R(α, γ)
    by_cases hsup : 1 ≤ α ∧ 2 ≤ γ
    · have hphi : phiK K ⟨.R, α, γ⟩ = true := by
        unfold phiK; rw [dec_true hcol, dec_true hsup]; rfl
      rw [hphi]
      let p := phiPreimage (α + 1) γ
      let row0 : Gen := ⟨.P, p.1, p.2⟩
      have hge2 := phiPreimage_ge2 (by omg : 2 ≤ α + 1) hsup.2
      have hdef0 : deficit row0 < K := by
        have hle := phiPreimage_deficit_le (by omg : 2 ≤ α + 1) hsup.2
        unfold deficitP at hle
        change tri p.1 + tri p.2 < K
        exact Nat.lt_of_le_of_lt hle hcol
      have hmem0 : row0 ∈ allGens (K + 2) := mem_allGens_of_deficit_lt hdef0
      have hg0 : (phiK K row0 && rescaledBit b e f row0 ⟨.R, α, γ⟩) = true :=
        (hterm row0).mpr ⟨rfl, hge2.1, hge2.2, hdef0, phiPreimage_mem (by omg) hsup.2⟩
      have huniq : ∀ row, row ∈ allGens (K + 2) →
          (phiK K row && rescaledBit b e f row ⟨.R, α, γ⟩) = true → row = row0 := by
        intro row _ htr
        rcases (hterm row).mp htr with ⟨htyp, _, _, _, hti⟩
        rcases row with ⟨rtyp, ra, rc⟩
        cases htyp
        have hu := phiPreimage_unique hti
        have h1 : ra = p.1 := congrArg Prod.fst hu
        have h2 : rc = p.2 := congrArg Prod.snd hu
        rw [h1, h2]
      exact foldl_xor_unique_true _ row0 (allGens (K + 2)) false (nodup_allGens _) hmem0 hg0 huniq
    · have hphi : phiK K ⟨.R, α, γ⟩ = false := by
        unfold phiK; rw [dec_true hcol, dec_false hsup]; rfl
      rw [hphi]
      apply foldl_xor_all_false
      intro row _
      cases hg : (phiK K row && rescaledBit b e f row ⟨.R, α, γ⟩)
      · rfl
      · exfalso
        rcases (hterm row).mp hg with ⟨_, _, _, _, hti⟩
        rcases hti with ⟨_, _, h1, h2⟩ | ⟨_, _, h1, h2⟩ | ⟨_, _, h1, h2⟩ | ⟨_, _, h1, h2⟩ <;>
          exact hsup ⟨by omg, by omg⟩

end ConantExtensions

#print axioms ConantExtensions.step6_linear
#print axioms ConantExtensions.unique_intertwiner_id
#print axioms ConantExtensions.unique_intertwiner_X
#print axioms ConantExtensions.unique_intertwiner_Y
#print axioms ConantExtensions.unique_intertwiner_XY
#print axioms ConantExtensions.vert_edge_P_invariant_complete
#print axioms ConantExtensions.horiz_edge_fixed_complete
#print axioms ConantExtensions.horiz_edge_reset2_complete
#print axioms ConantExtensions.step18_b2_proj6
#print axioms ConantExtensions.step18_b2_derives_stepBubble3
#print axioms ConantExtensions.b2_Gprime_psi3_conserved
#print axioms ConantExtensions.b6_blank_reaches_bubble
#print axioms ConantExtensions.b6_blank_bubble_breaks_psi3_in_Gprime
#print axioms ConantExtensions.b6_blank_bubble_splits_fates
#print axioms ConantExtensions.step18_zero18_fixed
#print axioms ConantExtensions.step18_eP22_fixed
#print axioms ConantExtensions.deficit_val
#print axioms ConantExtensions.rescaledBit_R_eq_false
#print axioms ConantExtensions.rescaledBit_P_tight
#print axioms ConantExtensions.phiK_invariant
