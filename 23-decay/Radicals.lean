import Operators
open Six ReachBudget
namespace Mult
noncomputable section

def D (n : ℕ) (f : ℕ → ℕ → K) := ∑ i ∈ Finset.range (n+1), f i (n-i)
theorem db (n m : ℕ) (f : ℕ → ℕ → K)
    (h : ∀ i j, i+j=n → ‖f i j‖ ≤ (2:ℝ)^m) : ‖D n f‖ ≤ (2:ℝ)^m := by
  apply sumBound _ _ _ (by positivity)
  intro i hi
  have := Finset.mem_range.mp hi
  exact h _ _ (by omega)
theorem dc (n : ℕ) (f g : ℕ → ℕ → K)
    (h : ∀ i j, i+j=n → f i j = g i j) : D n f = D n g := by
  apply Finset.sum_congr rfl
  intro i hi
  have := Finset.mem_range.mp hi
  exact h _ _ (by omega)
theorem mb {a b : K} {u v m : ℕ} (x : ‖a‖ ≤ (2:ℝ)^u) (y : ‖b‖ ≤ (2:ℝ)^v)
    (h : u+v ≤ m) : ‖a*b‖ ≤ (2:ℝ)^m := by
  rw [norm_mul]
  exact (mul_le_mul x y (norm_nonneg _) (by positivity)).trans (by
    rw [← pow_add]
    exact pow_le_pow_right₀ (by norm_num) h)

def iter {α : Type} (F : (α → K) → α → K) : ℕ → α → K
  | 0 => fun _ => 0
  | n+1 => F (iter F n)
def fix {α : Type} (r : α → ℕ) (F : (α → K) → α → K) (a : α) :=
  iter F (r a+1) a
def Triangular {α : Type} (r : α → ℕ) (F : (α → K) → α → K) :=
  ∀ a x y, (∀ b, r b < r a → x b = y b) → F x a = F y a
theorem stable {α : Type} {r : α → ℕ} {F : (α → K) → α → K}
    (h : Triangular r F) (n : ℕ) (a : α) (ha : r a < n) :
    iter F n a = F (fix r F) a := by
  induction n using Nat.strong_induction_on generalizing a with
  | ind n ih =>
    cases n with
    | zero => omega
    | succ n =>
      rw [iter]
      apply h
      intro b hb
      exact (ih n (by omega) b (by omega)).trans
        (ih (r b+1) (by omega) b (by omega)).symm

theorem equation {α : Type} {r : α → ℕ} {F : (α → K) → α → K}
    (h : Triangular r F) (a : α) : fix r F a = F (fix r F) a :=
  stable h _ _ (by omega)

def rtStep (t : ℕ → K) : ℕ → K
  | 0 => 0
  | 1 => 1/2
  | n+2 => -(D n fun i j => t (i+1)*t (j+1))/2
def root := fix id rtStep
theorem rootEq (n : ℕ) : root n = rtStep root n := by
  apply equation (r:=id) (F:=rtStep)
  intro a x y h
  simp only [id_eq] at h
  match a with
  | 0 | 1 => rfl
  | n+2 =>
    simp only [rtStep]
    congr 2
    apply dc
    intro i j hij
    rw [h (i+1) (by omega), h (j+1) (by omega)]

theorem rootB (n : ℕ) : ‖root n‖ ≤ (2:ℝ)^(2*n-1) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    rw [rootEq]
    match n with
    | 0 => norm_num [rtStep]
    | 1 => norm_num [rtStep, norm_div, normTwo]
    | n+2 =>
      rw [rtStep, norm_div, norm_neg, normTwo, div_div_eq_mul_div, div_one,
        show 2*(n+2)-1 = (2*n+2)+1 by omega,pow_succ]
      apply mul_le_mul_of_nonneg_right _ (by norm_num)
      apply db
      intro i j hij
      exact mb (ih (i+1) (by omega)) (ih (j+1) (by omega)) (by omega)

def epsStep (a : ℕ → K) : ℕ → K
  | 0 => 0
  | 1 => 1
  | n+2 => -(D n fun i j => a (i+1)*root (j+1))
def eps := fix id epsStep
theorem epsEq (n : ℕ) : eps n = epsStep eps n := by
  apply equation (r:=id) (F:=epsStep)
  intro a x y h
  simp only [id_eq] at h
  match a with
  | 0 | 1 => rfl
  | n+2 =>
    simp only [epsStep]
    congr 1
    apply dc
    intro i j hij
    rw [h (i+1) (by omega)]

theorem epsB (n : ℕ) : ‖eps n‖ ≤ (2:ℝ)^(2*n-3) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    rw [epsEq]
    match n with
    | 0 => norm_num [epsStep]
    | 1 => norm_num [epsStep]
    | n+2 =>
      rw [epsStep, norm_neg]
      apply db
      intro i j hij
      exact mb (ih (i+1) (by omega)) (rootB (j+1)) (by omega)
end
end Mult
