import Multiplier
import Sharp
import Mathlib.Tactic.Ring
namespace Line
open Six Reach ReachBudget Mult
noncomputable section

def mag (a b : K) := max ‖a‖ ‖b‖
def base (e : Bool) (k : ℕ) : K :=
  if e then (if k ≤ 1 then 1 else 0) else (-1:K)^k * (k+1 : ℕ)
def correction (e : Bool) (k : ℕ) : K :=
  if e then eps k else -(D k fun i j => eps i * (-1:K)^j)
def basis (r e : Bool) (k : ℕ) : K :=
  (if r then (3/2:K)*base e k else base e k + correction e k) * 2^tri k
def force (r e : Bool) (a b : K) (k : ℕ) : K :=
  Q (basis r e) k * (if e then a else b)
def update (e : Bool) (a b : K) : K × K :=
  if e then (a/2,0) else (0,-b/2)

theorem baseBound (e : Bool) (k : ℕ) : ‖base e k‖ ≤ 1 := by
  unfold base
  split
  · split <;> simp
  rw [norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul]
  simpa using Padic.norm_int_le_one (p:=2) (k+1:ℕ)

theorem corrBound (e : Bool) (k : ℕ) : ‖correction e k‖ ≤ (2:ℝ)^tri k := by
  unfold correction
  split
  · exact (epsBound k).trans (pow_le_pow_right₀ (by norm_num) (by have := balance k; omega))
  rw [norm_neg]
  apply db
  intro i j hij
  rw [norm_mul, norm_pow, norm_neg, norm_one, one_pow, mul_one]
  have H := mono i k (by omega)
  exact (epsBound i).trans (pow_le_pow_right₀ (by norm_num) (by have := balance i; omega))

theorem basisBound (r e : Bool) : supB (basis r e) 2 := by
  intro k
  have h : (1:ℝ) ≤ 2^tri k := one_le_pow₀ (by norm_num)
  have b := baseBound e k
  unfold basis
  rw [norm_mul,norm_pow,normTwo,one_div,inv_pow,← div_eq_mul_inv]
  apply (div_le_iff₀ (by positivity)).mpr
  split
  · rw [norm_mul,norm_div,normTwo]
    have g : ‖(3:K)‖ ≤ 1 := by simpa using Padic.norm_int_le_one (p:=2) 3
    have H := mul_le_of_le_one_right (by positivity : 0 ≤ ‖(3:K)‖ / (1/2)) b
    linarith
  · exact (Padic.nonarchimedean _ _).trans (max_le (by linarith) (by linarith [corrBound e k]))

theorem forceBound (r e : Bool) (a b : K) : supB (force r e a b) (2*mag a b) := by
  intro k
  rw [force,norm_mul]
  apply mul_le_mul (qBound _ _ (basisBound r e) k) _ (norm_nonneg _) (by norm_num)
  unfold mag
  split
  · exact le_max_left _ _
  · exact le_max_right _ _

def advance (r e : Bool) (s : ℕ → K) (a b : K) (k : ℕ) : K :=
  Q (action e s) k + force r e a b k
def truncate (x : I → K) (i : ℕ) : K :=
  if i < 2 then 0 else if h : i-2 < 6 then x ⟨i-2, by omega⟩ else 0
end
end Line
