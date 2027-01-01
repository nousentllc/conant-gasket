/-!
# The bubbles in the Conant gasket persist

Lean 4, core library only (no Mathlib).  Coordinates: `x` runs right, `y` runs down.
`v x y` : the unit piece of the vertical line `x` between heights `y` and `y+1` is drawn.
`h x y` : the unit piece of the horizontal line `y` between columns `x` and `x+1` is drawn.
-/
namespace Conant

/-- Running parity of `f 0, …, f n`: is the number of `true`s odd? -/
def par (f : Nat → Bool) : Nat → Bool
  | 0 => f 0
  | n+1 => xor (par f n) (f (n+1))

structure Pic where
  v : Nat → Nat → Bool
  h : Nat → Nat → Bool

/-- The empty page: only the left and top edges of the frame. -/
def start : Pic := ⟨fun x _ => x == 0, fun _ y => y == 0⟩

/-- Old horizontal lines on the grid twice as fine. -/
def oldH (s : Pic) (x y : Nat) : Bool := y % 2 == 0 && s.h (x/2) (y/2)

/-- Vertical stage.  Old lines are kept.  A new ray at odd `x` comes down from the top; the pen is
down exactly when the number of drawn horizontals met so far, the frame included, is odd. -/
def stageV (s : Pic) (x y : Nat) : Bool :=
  if x % 2 = 0 then s.v (x/2) (y/2) else par (fun k => oldH s x k) y

/-- Horizontal stage, run after the vertical one: a new ray at odd `y` comes in from the left. -/
def stageH (s : Pic) (x y : Nat) : Bool :=
  if y % 2 = 0 then s.h (x/2) (y/2) else par (fun k => stageV s k y) x

def step (s : Pic) : Pic := ⟨stageV s, stageH s⟩

/-- The drawing after `2n` of Conant's stages, on a grid of `2^n` by `2^n` cells. -/
def pic : Nat → Pic
  | 0 => start
  | n+1 => step (pic n)

/-! ## Parity sums -/

theorem par_congr {f g : Nat → Bool} {n : Nat} (h : ∀ k, k ≤ n → f k = g k) : par f n = par g n := by
  induction n with
  | zero => exact h 0 (Nat.le_refl 0)
  | succ n ih =>
    simp only [par]; rw [ih (fun k hk => h k (Nat.le_succ_of_le hk)), h (n+1) (Nat.le_refl _)]

theorem xor4 (a b c d : Bool) : xor (xor a b) (xor c d) = xor (xor a c) (xor b d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem par_xor (f g : Nat → Bool) (n : Nat) :
    par (fun k => xor (f k) (g k)) n = xor (par f n) (par g n) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [par, ih]; exact xor4 _ _ _ _

theorem par_false (n : Nat) : par (fun _ => false) n = false := by
  induction n with
  | zero => rfl
  | succ n ih => simp [par, ih]

/-- Sum over complete pairs. -/
theorem par_odd (f : Nat → Bool) (q : Nat) :
    par f (2*q+1) = par (fun k => xor (f (2*k)) (f (2*k+1))) q := by
  induction q with
  | zero => rfl
  | succ q ih =>
    have e : par f (2*(q+1)+1) = xor (xor (par f (2*q+1)) (f (2*(q+1)))) (f (2*(q+1)+1)) := rfl
    rw [e, ih]; simp only [par]
    cases par (fun k => xor (f (2*k)) (f (2*k+1))) q <;> simp

theorem par_even (f : Nat → Bool) (q : Nat) :
    par f (2*q) = xor (par f (2*q+1)) (f (2*q+1)) := by
  simp only [par]; cases par f (2*q) <;> cases f (2*q+1) <;> rfl

/-- Exchange of summation order. -/
theorem par_swap (f : Nat → Nat → Bool) (p q : Nat) :
    par (fun l => par (fun k => f l k) q) p = par (fun k => par (fun l => f l k) p) q := by
  induction p with
  | zero => rfl
  | succ p ih => simp only [par]; rw [ih, ← par_xor]

/-! ## The six parities -/

def P (s : Pic) (x y : Nat) : Bool := par (fun k => s.h x k) y
def R (s : Pic) (x y : Nat) : Bool := par (fun k => s.v k y) x
def Q (s : Pic) (x y : Nat) : Bool := par (fun l => P s l y) x
def W (s : Pic) (x y : Nat) : Bool := par (fun k => R s x k) y
def A (s : Pic) (x y : Nat) : Bool := par (fun k => P s x k) y
def B (s : Pic) (x y : Nat) : Bool := par (fun l => A s l y) x

theorem sumQ (s : Pic) (p q : Nat) : par (fun k => Q s p k) q = B s p q := by
  simp only [Q, B, A]; exact (par_swap (fun l k => P s l k) p q).symm

theorem div_even (q : Nat) : 2*q/2 = q := by omega
theorem div_odd (q : Nat) : (2*q+1)/2 = q := by omega
theorem mod_even (q : Nat) : 2*q%2 = 0 := by omega
theorem mod_odd (q : Nat) : (2*q+1)%2 = 1 := by omega

/-- A new vertical ray carries the parity `P` of its old cell. -/
theorem newV (s : Pic) (x y : Nat) : par (fun k => oldH s x k) y = P s (x/2) (y/2) := by
  have odd : ∀ q, par (fun k => oldH s x k) (2*q+1) = P s (x/2) q := by
    intro q; rw [par_odd]; unfold P; apply par_congr; intro k _
    simp [oldH, mod_even, mod_odd, div_even]
  rcases Nat.mod_two_eq_zero_or_one y with h | h
  · have e : y = 2*(y/2) := by omega
    rw [e, par_even, odd, div_even]; simp [oldH, mod_odd]
  · have e : y = 2*(y/2)+1 := by omega
    rw [e, odd, div_odd]

theorem v_even (s : Pic) (p y : Nat) : (step s).v (2*p) y = s.v p (y/2) := by
  simp [step, stageV, mod_even, div_even]
theorem v_odd (s : Pic) (p y : Nat) : (step s).v (2*p+1) y = P s p (y/2) := by
  simp [step, stageV, mod_odd, newV, div_odd]

theorem R_odd (s : Pic) (p y : Nat) : R (step s) (2*p+1) y = xor (R s p (y/2)) (Q s p (y/2)) := by
  unfold R Q; rw [par_odd, ← par_xor]; apply par_congr; intro k _; rw [v_even, v_odd]
theorem R_even (s : Pic) (p y : Nat) :
    R (step s) (2*p) y = xor (xor (R s p (y/2)) (Q s p (y/2))) (P s p (y/2)) := by
  rw [← R_odd]; unfold R; rw [par_even, v_odd]

theorem h_even (s : Pic) (x q : Nat) : (step s).h x (2*q) = s.h (x/2) q := by
  simp [step, stageH, mod_even, div_even]
theorem h_odd (s : Pic) (x q : Nat) : (step s).h x (2*q+1) = R (step s) x (2*q+1) := by
  simp [step, stageH, mod_odd, R]

/-- `T s x q`: the colour of the new horizontal under row `q`, over fine column `x`. -/
def T (s : Pic) (x q : Nat) : Bool := R (step s) x (2*q+1)

theorem R_row (s : Pic) (x q : Nat) : R (step s) x (2*q) = T s x q := by
  unfold T R; apply par_congr; intro k _
  simp only [step, stageV]; rw [newV, newV, div_even, div_odd]

theorem T_odd (s : Pic) (p q : Nat) : T s (2*p+1) q = xor (R s p q) (Q s p q) := by
  unfold T; rw [R_odd, div_odd]
theorem T_even (s : Pic) (p q : Nat) : T s (2*p) q = xor (xor (R s p q) (Q s p q)) (P s p q) := by
  unfold T; rw [R_even, div_odd]

/-- Column sums of `T`. -/
theorem sumT_odd (s : Pic) (p q : Nat) : par (fun k => T s (2*p+1) k) q = xor (W s p q) (B s p q) := by
  rw [← sumQ]; unfold W; rw [← par_xor]; apply par_congr; intro k _; rw [T_odd]
theorem sumT_even (s : Pic) (p q : Nat) :
    par (fun k => T s (2*p) k) q = xor (xor (W s p q) (B s p q)) (A s p q) := by
  rw [← sumQ]; unfold W A; rw [← par_xor, ← par_xor]; apply par_congr; intro k _; rw [T_even]

theorem P_odd (s : Pic) (x q : Nat) :
    P (step s) x (2*q+1) = xor (P s (x/2) q) (par (fun k => T s x k) q) := by
  unfold P; rw [par_odd, ← par_xor]; apply par_congr; intro k _; rw [h_even, h_odd]; rfl
theorem P_even (s : Pic) (x q : Nat) :
    P (step s) x (2*q) = xor (P (step s) x (2*q+1)) (T s x q) := by
  unfold P; rw [par_even, h_odd]; rfl

theorem W_odd (s : Pic) (x q : Nat) : W (step s) x (2*q+1) = false := by
  unfold W; rw [par_odd, ← par_false q]; apply par_congr; intro k _; rw [R_row]; unfold T; simp
theorem W_even (s : Pic) (x q : Nat) : W (step s) x (2*q) = T s x q := by
  have := W_odd s x q
  unfold W at *; rw [par_even, this]; unfold T; simp

theorem A_odd (s : Pic) (x q : Nat) : A (step s) x (2*q+1) = par (fun k => T s x k) q := by
  unfold A; rw [par_odd]; apply par_congr; intro k _; rw [P_even]
  cases P (step s) x (2*k+1) <;> simp
theorem A_even (s : Pic) (x q : Nat) : A (step s) x (2*q) = P s (x/2) q := by
  have h1 := A_odd s x q
  have h2 := P_odd s x q
  unfold A at *; rw [par_even, h1, h2]; cases P s (x/2) q <;> simp

/-- All six parities of a cell are even. -/
def Zero (s : Pic) (x y : Nat) : Prop :=
  P s x y = false ∧ R s x y = false ∧ Q s x y = false ∧
  W s x y = false ∧ A s x y = false ∧ B s x y = false

theorem T_zero {s : Pic} {p q : Nat} (z : Zero s p q) (x : Nat) (hx : x/2 = p) : T s x q = false := by
  obtain ⟨hP, hR, hQ, _, _, _⟩ := z
  rcases Nat.mod_two_eq_zero_or_one x with h | h
  · have e : x = 2*p := by omega
    rw [e, T_even, hP, hR, hQ]; rfl
  · have e : x = 2*p+1 := by omega
    rw [e, T_odd, hR, hQ]; rfl
theorem sumT_zero {s : Pic} {p q : Nat} (z : Zero s p q) (x : Nat) (hx : x/2 = p) :
    par (fun k => T s x k) q = false := by
  obtain ⟨_, _, _, hW, hA, hB⟩ := z
  rcases Nat.mod_two_eq_zero_or_one x with h | h
  · have e : x = 2*p := by omega
    rw [e, sumT_even, hW, hA, hB]; rfl
  · have e : x = 2*p+1 := by omega
    rw [e, sumT_odd, hW, hB]; rfl

/-- Sum of `P'` over a pair of columns, and the last two parities. -/
theorem Q_oo (s : Pic) (p q : Nat) : Q (step s) (2*p+1) (2*q+1) = B s p q := by
  unfold Q B; rw [par_odd]; apply par_congr; intro l _
  rw [P_odd, P_odd, sumT_even, sumT_odd, div_even, div_odd]
  cases P s l q <;> cases W s l q <;> cases B s l q <;> cases A s l q <;> rfl
theorem Q_oe (s : Pic) (p q : Nat) : Q (step s) (2*p+1) (2*q) = xor (B s p q) (Q s p q) := by
  unfold Q B; rw [par_odd, ← par_xor]; apply par_congr; intro l _
  rw [P_even, P_even, P_odd, P_odd, sumT_even, sumT_odd, div_even, div_odd, T_even, T_odd]
  cases P s l q <;> cases W s l q <;> cases B s l q <;> cases A s l q <;> cases R s l q <;>
    cases Q s l q <;> rfl
theorem B_oo (s : Pic) (p q : Nat) : B (step s) (2*p+1) (2*q+1) = B s p q := by
  show _ = par (fun l => A s l q) p
  unfold B; rw [par_odd]; apply par_congr; intro l _
  rw [A_odd, A_odd, sumT_even, sumT_odd]
  cases W s l q <;> cases B s l q <;> cases A s l q <;> rfl
theorem B_oe (s : Pic) (p q : Nat) : B (step s) (2*p+1) (2*q) = false := by
  unfold B; rw [par_odd, ← par_false p]; apply par_congr; intro l _
  rw [A_even, A_even, div_even, div_odd]; simp

/-- **Persistence step**: a cell with six even parities passes them to all four children. -/
theorem zero_step {s : Pic} {p q : Nat} (z : Zero s p q) (x y : Nat) (hx : x/2 = p) (hy : y/2 = q) :
    Zero (step s) x y := by
  have hT := T_zero z
  have hS := sumT_zero z
  obtain ⟨hP, hR, hQ, hW, hA, hB⟩ := z
  have P1 : ∀ x, x/2 = p → P (step s) x (2*q+1) = false := by
    intro x hx; rw [P_odd, hx, hP, hS x hx]; rfl
  have P0 : ∀ x, x/2 = p → P (step s) x (2*q) = false := by
    intro x hx; rw [P_even, P1 x hx, hT x hx]; rfl
  have A1 : ∀ x, x/2 = p → A (step s) x (2*q+1) = false := by
    intro x hx; rw [A_odd, hS x hx]
  have A0 : ∀ x, x/2 = p → A (step s) x (2*q) = false := by
    intro x hx; rw [A_even, hx, hP]
  have o : (2*p+1)/2 = p := div_odd p
  have Q1 : ∀ x, x/2 = p → Q (step s) x (2*q+1) = false := by
    intro x hx
    rcases Nat.mod_two_eq_zero_or_one x with h | h
    · have e : x = 2*p := by omega
      have h1 := Q_oo s p q; have h2 := P1 (2*p+1) o
      unfold Q at *; rw [e, par_even, h1, h2, hB]; rfl
    · have e : x = 2*p+1 := by omega
      rw [e, Q_oo, hB]
  have Q0 : ∀ x, x/2 = p → Q (step s) x (2*q) = false := by
    intro x hx
    rcases Nat.mod_two_eq_zero_or_one x with h | h
    · have e : x = 2*p := by omega
      have h1 := Q_oe s p q; have h2 := P0 (2*p+1) o
      rw [hB, hQ] at h1
      unfold Q at *; rw [e, par_even, h1, h2]; rfl
    · have e : x = 2*p+1 := by omega
      rw [e, Q_oe, hB, hQ]; rfl
  have B1 : ∀ x, x/2 = p → B (step s) x (2*q+1) = false := by
    intro x hx
    rcases Nat.mod_two_eq_zero_or_one x with h | h
    · have e : x = 2*p := by omega
      have h1 := B_oo s p q; have h2 := A1 (2*p+1) o
      rw [hB] at h1
      unfold B at *; rw [e, par_even, h1, h2]; rfl
    · have e : x = 2*p+1 := by omega
      rw [e, B_oo, hB]
  have B0 : ∀ x, x/2 = p → B (step s) x (2*q) = false := by
    intro x hx
    rcases Nat.mod_two_eq_zero_or_one x with h | h
    · have e : x = 2*p := by omega
      have h1 := B_oe s p q; have h2 := A0 (2*p+1) o
      unfold B at *; rw [e, par_even, h1, h2]; rfl
    · have e : x = 2*p+1 := by omega
      rw [e, B_oe]
  rcases Nat.mod_two_eq_zero_or_one y with h | h
  · have e : y = 2*q := by omega
    subst e
    exact ⟨P0 x hx, by rw [R_row]; exact hT x hx, Q0 x hx, by rw [W_even]; exact hT x hx, A0 x hx, B0 x hx⟩
  · have e : y = 2*q+1 := by omega
    subst e
    exact ⟨P1 x hx, hT x hx, Q1 x hx, W_odd s x q, A1 x hx, B1 x hx⟩

theorem zero_forever {n p q : Nat} (z : Zero (pic n) p q) :
    ∀ m x y, x / 2^m = p → y / 2^m = q → Zero (pic (n+m)) x y := by
  intro m; induction m with
  | zero => intro x y hx hy; simp at hx hy; subst hx; subst hy; exact z
  | succ m ih =>
    intro x y hx hy
    refine zero_step (ih (x/2) (y/2) ?_ ?_) x y rfl rfl
    · rw [Nat.div_div_eq_div_mul, Nat.mul_comm, ← Nat.pow_succ]; exact hx
    · rw [Nat.div_div_eq_div_mul, Nat.mul_comm, ← Nat.pow_succ]; exact hy

/-- **Persistence.**  If the six parities of a cell are even at level `n`, then at every later level
no unit piece of any line is drawn strictly inside that cell. -/
theorem never_crossed {n p q : Nat} (z : Zero (pic n) p q) :
    ∀ m x y, x / 2^m = p → y / 2^m = q →
      (x % 2^m ≠ 0 → (pic (n+m)).v x y = false) ∧ (y % 2^m ≠ 0 → (pic (n+m)).h x y = false) := by
  intro m; induction m with
  | zero => intro x y _ _; simp [Nat.mod_one]
  | succ m ih =>
    intro x y hx hy
    have ex : x/2 / 2^m = p := by
      rw [Nat.div_div_eq_div_mul, Nat.mul_comm, ← Nat.pow_succ]; exact hx
    have ey : y/2 / 2^m = q := by
      rw [Nat.div_div_eq_div_mul, Nat.mul_comm, ← Nat.pow_succ]; exact hy
    have z' := zero_forever z m (x/2) (y/2) ex ey
    have ih' := ih (x/2) (y/2) ex ey
    have half : ∀ t, 2*t % 2^(m+1) = 2*(t % 2^m) := by
      intro t; rw [Nat.pow_succ, Nat.mul_comm (2^m) 2, Nat.mul_mod_mul_left]
    constructor
    · intro hne
      rcases Nat.mod_two_eq_zero_or_one x with h | h
      · have e : x = 2*(x/2) := by omega
        have : x/2 % 2^m ≠ 0 := by intro c; apply hne; rw [e, half, c]
        show (step (pic (n+m))).v x y = false
        rw [e, v_even]; exact ih'.1 this
      · have e : x = 2*(x/2)+1 := by omega
        show (step (pic (n+m))).v x y = false
        rw [e, v_odd]; exact z'.1
    · intro hne
      rcases Nat.mod_two_eq_zero_or_one y with h | h
      · have e : y = 2*(y/2) := by omega
        have : y/2 % 2^m ≠ 0 := by intro c; apply hne; rw [e, half, c]
        show (step (pic (n+m))).h x y = false
        rw [e, h_even]; exact ih'.2 this
      · have e : y = 2*(y/2)+1 := by omega
        show (step (pic (n+m))).h x y = false
        rw [e, h_odd]; exact T_zero z' x rfl

/-! ## Conant's two large bubbles, after stage 6 -/

theorem zero_B1 : Zero (pic 3) 5 3 := by unfold Zero; decide +kernel
theorem zero_B2 : Zero (pic 3) 6 7 := by unfold Zero; decide +kernel

/-- `B₁ = [5/8, 6/8] × [3/8, 4/8]`: no vertical and no horizontal piece ever lies inside it. -/
theorem B1_persists (m x y : Nat) :
    (5*2^m < x → x < 6*2^m → 3*2^m ≤ y → y < 4*2^m → (pic (3+m)).v x y = false) ∧
    (5*2^m ≤ x → x < 6*2^m → 3*2^m < y → y < 4*2^m → (pic (3+m)).h x y = false) := by
  have pos : 0 < 2^m := Nat.two_pow_pos m
  have dv : ∀ a t, a*2^m ≤ t → t < (a+1)*2^m → t / 2^m = a := by
    intro a t h1 h2; exact Nat.div_eq_of_lt_le h1 h2
  have md : ∀ a t, a*2^m < t → t < (a+1)*2^m → t % 2^m ≠ 0 := by
    intro a t h1 h2 c
    have d := dv a t (Nat.le_of_lt h1) h2
    have := Nat.div_add_mod t (2^m); rw [d, c, Nat.mul_comm] at this; omega
  constructor
  · intro a b c d
    exact (never_crossed zero_B1 m x y (dv 5 x (Nat.le_of_lt a) b) (dv 3 y c d)).1 (md 5 x a b)
  · intro a b c d
    exact (never_crossed zero_B1 m x y (dv 5 x a b) (dv 3 y (Nat.le_of_lt c) d)).2 (md 3 y c d)

/-- `B₂ = [6/8, 7/8] × [7/8, 1]`. -/
theorem B2_persists (m x y : Nat) :
    (6*2^m < x → x < 7*2^m → 7*2^m ≤ y → y < 8*2^m → (pic (3+m)).v x y = false) ∧
    (6*2^m ≤ x → x < 7*2^m → 7*2^m < y → y < 8*2^m → (pic (3+m)).h x y = false) := by
  have dv : ∀ a t, a*2^m ≤ t → t < (a+1)*2^m → t / 2^m = a := by
    intro a t h1 h2; exact Nat.div_eq_of_lt_le h1 h2
  have md : ∀ a t, a*2^m < t → t < (a+1)*2^m → t % 2^m ≠ 0 := by
    intro a t h1 h2 c
    have d := dv a t (Nat.le_of_lt h1) h2
    have := Nat.div_add_mod t (2^m); rw [d, c, Nat.mul_comm] at this; omega
  constructor
  · intro a b c d
    exact (never_crossed zero_B2 m x y (dv 6 x (Nat.le_of_lt a) b) (dv 7 y c d)).1 (md 6 x a b)
  · intro a b c d
    exact (never_crossed zero_B2 m x y (dv 6 x a b) (dv 7 y (Nat.le_of_lt c) d)).2 (md 7 y c d)

/-! ## The same pen with thirds: no bubble at all -/
namespace Thirds

def oldH (s : Pic) (x y : Nat) : Bool := y % 3 == 0 && s.h (x/3) (y/3)
def stageV (s : Pic) (x y : Nat) : Bool :=
  if x % 3 = 0 then s.v (x/3) (y/3) else par (fun k => oldH s x k) y
def stageH (s : Pic) (x y : Nat) : Bool :=
  if y % 3 = 0 then s.h (x/3) (y/3) else par (fun k => stageV s k y) x
def step (s : Pic) : Pic := ⟨stageV s, stageH s⟩
def pic : Nat → Pic
  | 0 => start
  | n+1 => step (pic n)

theorem par_three (f : Nat → Bool) (h : ∀ k, f (3*k+1) = f (3*k+2)) (q : Nat) :
    par f (3*q) = par (fun k => f (3*k)) q := by
  induction q with
  | zero => rfl
  | succ q ih =>
    have e : par f (3*(q+1)) = xor (xor (xor (par f (3*q)) (f (3*q+1))) (f (3*q+2))) (f (3*(q+1))) := rfl
    rw [e, ih, h q]; simp only [par]
    cases par (fun k => f (3*k)) q <;> cases f (3*q+2) <;> simp

theorem split3 (y : Nat) : y = 3*(y/3) ∨ y = 3*(y/3)+1 ∨ y = 3*(y/3)+2 := by omega

theorem newV (s : Pic) (x y : Nat) : par (fun k => oldH s x k) y = P s (x/3) (y/3) := by
  have b : ∀ k, oldH s x (3*k+1) = false := by intro k; simp [oldH, show (3*k+1)%3 = 1 by omega]
  have c : ∀ k, oldH s x (3*k+2) = false := by intro k; simp [oldH, show (3*k+2)%3 = 2 by omega]
  have z : ∀ q, par (fun k => oldH s x k) (3*q) = P s (x/3) q := by
    intro q; rw [par_three _ (fun k => by rw [b, c])]; unfold P; apply par_congr; intro k _
    simp [oldH, show 3*k%3 = 0 by omega, show 3*k/3 = k by omega]
  rcases split3 y with h | h | h
  · generalize y/3 = q at h ⊢; subst h; exact z q
  · generalize y/3 = q at h ⊢; subst h; simp only [par]; rw [z, b]; simp
  · generalize y/3 = q at h ⊢; subst h; simp only [par]; rw [z, b, c]; simp

theorem v0 (s : Pic) (p y : Nat) : stageV s (3*p) y = s.v p (y/3) := by
  simp [stageV, show 3*p%3 = 0 by omega, show 3*p/3 = p by omega]
theorem v1 (s : Pic) (p y : Nat) : stageV s (3*p+1) y = P s p (y/3) := by
  simp [stageV, show (3*p+1)%3 = 1 by omega, newV, show (3*p+1)/3 = p by omega]
theorem v2 (s : Pic) (p y : Nat) : stageV s (3*p+2) y = P s p (y/3) := by
  simp [stageV, show (3*p+2)%3 = 2 by omega, newV, show (3*p+2)/3 = p by omega]

theorem R0 (s : Pic) (p y : Nat) : R (step s) (3*p) y = R s p (y/3) := by
  show par (fun k => stageV s k y) (3*p) = _
  rw [par_three _ (fun k => by rw [v1, v2])]; unfold R; apply par_congr; intro k _; rw [v0]
theorem R1 (s : Pic) (p y : Nat) : R (step s) (3*p+1) y = xor (R s p (y/3)) (P s p (y/3)) := by
  show xor (R (step s) (3*p) y) (stageV s (3*p+1) y) = _; rw [R0, v1]
theorem R2 (s : Pic) (p y : Nat) : R (step s) (3*p+2) y = R s p (y/3) := by
  show xor (R (step s) (3*p+1) y) (stageV s (3*p+2) y) = _; rw [R1, v2]; simp

theorem R_row (s : Pic) (x y : Nat) : R (step s) x y = R (step s) x (3*(y/3)) := by
  rcases split3 x with h | h | h <;> rw [h] <;> simp only [R0, R1, R2, show 3*(y/3)/3 = y/3 by omega]

theorem P0 (s : Pic) (x q : Nat) : P (step s) x (3*q) = P s (x/3) q := by
  have a : ∀ k, (step s).h x (3*k+1) = R (step s) x (3*k+1) := by
    intro k; simp [step, stageH, show (3*k+1)%3 = 1 by omega, R]
  have b : ∀ k, (step s).h x (3*k+2) = R (step s) x (3*k+2) := by
    intro k; simp [step, stageH, show (3*k+2)%3 = 2 by omega, R]
  unfold P
  rw [par_three _ (fun k => by
    rw [a, b, R_row s x (3*k+1), R_row s x (3*k+2), show (3*k+1)/3 = k by omega, show (3*k+2)/3 = k by omega])]
  apply par_congr; intro k _; simp [step, stageH, show 3*k%3 = 0 by omega, show 3*k/3 = k by omega]
theorem P1 (s : Pic) (x q : Nat) : P (step s) x (3*q+1) = xor (P s (x/3) q) (R (step s) x (3*q)) := by
  have a : (step s).h x (3*q+1) = R (step s) x (3*q) := by
    have h1 := R_row s x (3*q+1)
    rw [show (3*q+1)/3 = q by omega] at h1
    rw [← h1]; simp [step, stageH, show (3*q+1)%3 = 1 by omega, R]
  show xor (P (step s) x (3*q)) ((step s).h x (3*q+1)) = _; rw [P0, a]
theorem P2 (s : Pic) (x q : Nat) : P (step s) x (3*q+2) = P s (x/3) q := by
  have a : (step s).h x (3*q+2) = R (step s) x (3*q) := by
    have h1 := R_row s x (3*q+2)
    rw [show (3*q+2)/3 = q by omega] at h1
    rw [← h1]; simp [step, stageH, show (3*q+2)%3 = 2 by omega, R]
  show xor (P (step s) x (3*q+1)) ((step s).h x (3*q+2)) = _; rw [P1, a]; simp

/-- The two parities of a cell are never both even. -/
theorem alive : ∀ n p q, (P (pic n) p q || R (pic n) p q) = true := by
  intro n; induction n with
  | zero =>
    intro p q
    have : ∀ q, par (fun k => k == 0) q = true := by
      intro q; induction q with
      | zero => rfl
      | succ q ih => simp [par, ih]
    simp [P, pic, start, this]
  | succ n ih =>
    intro x y
    have key := ih (x/3) (y/3)
    show (P (step (pic n)) x y || R (step (pic n)) x y) = true
    have r := R_row (pic n) x y
    have hp : P (step (pic n)) x y = P (pic n) (x/3) (y/3) ∨
        P (step (pic n)) x y = xor (P (pic n) (x/3) (y/3)) (R (step (pic n)) x (3*(y/3))) := by
      rcases split3 y with h | h | h
      · left; have := P0 (pic n) x (y/3); rw [← h] at this; exact this
      · right; have := P1 (pic n) x (y/3); rw [← h] at this; exact this
      · left; have := P2 (pic n) x (y/3); rw [← h] at this; exact this
    have hr : R (step (pic n)) x y = R (pic n) (x/3) (y/3) ∨
        R (step (pic n)) x y = xor (R (pic n) (x/3) (y/3)) (P (pic n) (x/3) (y/3)) := by
      rcases split3 x with h | h | h
      · left; have := R0 (pic n) (x/3) y; rw [← h] at this; exact this
      · right; have := R1 (pic n) (x/3) y; rw [← h] at this; exact this
      · left; have := R2 (pic n) (x/3) y; rw [← h] at this; exact this
    rw [← r] at hp
    revert key
    rcases hp with hp | hp <;> rcases hr with hr | hr <;> rw [hp, hr] <;>
      cases P (pic n) (x/3) (y/3) <;> cases R (pic n) (x/3) (y/3) <;> simp

/-- **No bubbles with thirds.**  At every level every cell is crossed at the very next level. -/
theorem every_cell_crossed (n p q : Nat) :
    (pic (n+1)).v (3*p+1) (3*q) = true ∨ (pic (n+1)).h (3*p) (3*q+1) = true := by
  have key := alive n p q
  have hv : (pic (n+1)).v (3*p+1) (3*q) = P (pic n) p q := by
    show stageV (pic n) (3*p+1) (3*q) = _; rw [v1, show 3*q/3 = q by omega]
  have hh : (pic (n+1)).h (3*p) (3*q+1) = R (pic n) p q := by
    have : (pic (n+1)).h (3*p) (3*q+1) = R (step (pic n)) (3*p) (3*q+1) := by
      simp [pic, step, stageH, show (3*q+1)%3 = 1 by omega, R]
    rw [this, R0, show (3*q+1)/3 = q by omega]
  rw [hv, hh]; revert key; cases P (pic n) p q <;> simp

end Thirds
end Conant

#print axioms Conant.B1_persists
#print axioms Conant.B2_persists
#print axioms Conant.Thirds.every_cell_crossed
