import Std
namespace AllCuts

/-- H = ((1+λ)^b - 1)/λ. Its higher coefficients and those of
(1+λ)^e may be arbitrary here. Only their first two matter. -/
abbrev Series := Nat → Nat
def prod (f g : Series) (n : Nat) :=
  ((List.range (n+1)).map fun i => f i * g (n-i)).sum
def width (q : Nat) := 4*q+2
def H (q : Nat) (tail : Series) : Series
  | 0 => width q
  | 1 => (2*q+1)*(4*q+1)
  | i+2 => tail i
def E (e : Nat) (tail : Series) : Series
  | 0 => 1
  | 1 => e
  | i+2 => tail i
def powE (q e : Nat) (h d : Series) : Nat → Series
  | 0 => E e d
  | k+1 => prod (H q h) (powE q e h d k)
def betaH (q : Nat) (h : Series) (i : Nat) :=
  if i = 0 then 4*q+1 else H q h i
def wt : Nat → Nat
  | 0 => 0
  | n+1 => wt n + n
def S (q e : Nat) (h d : Series) (a k : Nat) :=
  if k ≤ a then 2^(wt a-wt k)*powE q e h d k (a-k) else 0
def raw (q e : Nat) (h d : Series) (a : Nat) : Nat → Nat
  | 0 => E e d (a+1)
  | k+1 => prod (betaH q h) (powE q e h d k) (a-k)
def J (q e : Nat) (h d : Series) (a k : Nat) :=
  if k ≤ a then 2^(wt a-wt k)*raw q e h d a k
  else if k = a+1 then raw q e h d a k / 2^a else 0

variable (q e : Nat) (h d : Series)
theorem zeroCoeff (k : Nat) : powE q e h d k 0 = width q ^ k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change width q * powE q e h d k 0 + 0 = _
    rw [ih, Nat.pow_succ, Nat.mul_comm, Nat.add_zero]

theorem band (a k : Nat) (hk : a+1 < k) : J q e h d a k = 0 := by
  unfold J
  split
  · omega
  · split <;> omega

theorem superdiag (a : Nat) :
    J q e h d a (a+1) = (4*q+1)*(2*q+1)^a := by
  simp only [J, Nat.not_succ_le_self, ↓reduceIte, raw, Nat.sub_self]
  change ((4*q+1)*powE q e h d a 0 + 0) / 2^a = _
  rw [zeroCoeff, show width q = (2*q+1)*2 by unfold width; omega,
      Nat.mul_pow, Nat.add_zero, ← Nat.mul_assoc, Nat.mul_div_cancel _ (by exact Nat.pow_pos (by decide))]

theorem superOdd (a : Nat) : J q e h d a (a+1) % 2 = 1 := by
  rw [superdiag, Nat.mul_mod, Nat.pow_mod, show (2*q+1)%2=1 by omega,
      Nat.one_pow, Nat.mul_one]
  omega

theorem monoWt {i k : Nat} (h : i ≤ k) : wt i ≤ wt k := by
  induction k with
  | zero => have : i = 0 := by omega
            simp [this]
  | succ k ih =>
    by_cases hi : i = k+1
    · simp [hi]
    · rw [wt]; have := ih (by omega); omega

theorem lower (a k : Nat) (hk : k < a) : 2^(a-1) ∣ J q e h d a k := by
  cases a with
  | zero => omega
  | succ a =>
    rw [J, ite_eq_left (by omega), wt]
    exact Nat.dvd_trans (Nat.pow_dvd_pow 2 (by have := monoWt (show k ≤ a by omega); omega))
      (Nat.dvd_mul_right _ _)

theorem constantDvd (k : Nat) : 2^k ∣ powE q e h d k 0 := by
  rw [zeroCoeff, show width q = 2*(2*q+1) by unfold width; omega, Nat.mul_pow]
  exact Nat.dvd_mul_right _ _

theorem linearDvd (k : Nat) : 2^(k-1) ∣ powE q e h d k 1 := by
  induction k with
  | zero => exact Nat.one_dvd _
  | succ k ih =>
    change 2^k ∣ width q * powE q e h d k 1 +
      ((2*q+1)*(4*q+1)*powE q e h d k 0 + 0)
    rw [Nat.add_zero]
    apply Nat.dvd_add
    · have hd : 2 ∣ width q := ⟨2*q+1, by unfold width; omega⟩
      apply Nat.dvd_trans _ (Nat.mul_dvd_mul hd ih)
      rw [Nat.mul_comm, ← Nat.pow_succ]
      exact Nat.pow_dvd_pow _ (by omega)
    · exact Nat.dvd_mul_left_of_dvd (constantDvd q e h d k) _

theorem diagonal (a : Nat) : 2^(a-2) ∣ J q e h d a a := by
  cases a with
  | zero => exact Nat.one_dvd _
  | succ k =>
    rw [J, ite_eq_left (by omega), Nat.sub_self, Nat.pow_zero, Nat.one_mul,
        raw, Nat.add_sub_cancel_left]
    change 2^(k-1) ∣ (4*q+1)*powE q e h d k 1 +
      ((2*q+1)*(4*q+1)*powE q e h d k 0 + 0)
    rw [Nat.add_zero]
    exact Nat.dvd_add (Nat.dvd_mul_left_of_dvd (linearDvd q e h d k) _)
      (Nat.dvd_mul_left_of_dvd (Nat.dvd_trans (Nat.pow_dvd_pow _ (by omega))
        (constantDvd q e h d k)) _)

theorem substitution (a k : Nat) (ha : 3 ≤ a) (hk : k ≤ a) :
    2^a ∣ S q e h d a k := by
  rw [S, ite_eq_left hk]
  by_cases he : k = a
  · subst k
    rw [Nat.sub_self, Nat.sub_self]
    exact Nat.dvd_mul_left_of_dvd (constantDvd q e h d a) _
  by_cases hn : a = k+1
  · subst a
    rw [wt, Nat.add_sub_cancel_left, Nat.add_sub_cancel_left]
    apply Nat.dvd_trans _ (Nat.mul_dvd_mul (Nat.dvd_refl (2^k)) (linearDvd q e h d k))
    rw [← Nat.pow_add]
    exact Nat.pow_dvd_pow _ (by omega)
  · obtain ⟨i,rfl⟩ : ∃ i, a=i+2 := ⟨a-2,by omega⟩
    rw [wt,wt]
    have := monoWt (show k ≤ i by omega)
    exact Nat.dvd_trans (Nat.pow_dvd_pow 2 (by omega)) (Nat.dvd_mul_right _ _)

theorem rowTwo (k : Nat) : J q e h d 2 k % 2 = if k=2 ∨ k=3 then 1 else 0 := by
  by_cases hl : k < 2
  · have ht : 2 ∣ J q e h d 2 k := lower q e h d 2 k hl
    rw [Nat.mod_eq_zero_of_dvd ht, ite_eq_right (by omega)]
  by_cases he : k = 2
  · subst k
    rw [J, ite_eq_left (by decide), Nat.sub_self, Nat.pow_zero, Nat.one_mul, raw]
    change ((4*q+1)*(width q*e+((2*q+1)*(4*q+1)*1+0))+
      ((2*q+1)*(4*q+1)*(width q*1+0)+0))%2 = 1
    have hw : width q % 2 = 0 := by unfold width; omega
    simp [Nat.add_mod, Nat.mul_mod, hw]
  by_cases ht : k = 3
  · subst k; exact superOdd q e h d 2
  rw [band q e h d 2 k (by omega), ite_eq_right (by omega)]
end AllCuts
#print axioms AllCuts.band
#print axioms AllCuts.superdiag
#print axioms AllCuts.superOdd
#print axioms AllCuts.lower
#print axioms AllCuts.diagonal
#print axioms AllCuts.substitution
#print axioms AllCuts.rowTwo
