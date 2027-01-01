import R19Explicit
import Digits
open Six Reach ReachBudget Mult
namespace Sharp
noncomputable section
set_option maxHeartbeats 1600000
def loss (n : ℕ) := if 4 ≤ n then n-2 else 0
def fee (n : ℕ) := cost n - if 4 ≤ n then 1 else 0
theorem balance (n : ℕ) : fee n + loss n = tri n := by
  have := Mult.balance n
  have := Mult.epsCost n
  unfold fee loss; split_ifs <;> omega
theorem together (a b : ℕ) : fee a + fee b ≤ fee (a+b) := by
  have := Mult.together a b
  by_cases h : a ≤ 3 ∧ b ≤ 3
  · exact (by decide +kernel : ∀ i j : Fin 4, fee i.val + fee j.val ≤ fee (i.val+j.val))
      ⟨a,by omega⟩ ⟨b,by omega⟩
  have ha := Mult.epsCost a
  have hb := Mult.epsCost b
  unfold fee; split_ifs <;> omega
theorem offset (a k : ℕ) (ha : 2 ≤ a) :
    fee a + tri k + k ≤ fee (a+k) := by
  induction k with
  | zero => simp [tri]
  | succ k ih =>
    by_cases z : a+k = 3
    · have : a=2 ∨ a=3 := by omega
      rcases this with rfl|rfl
      · rw [show k=1 by omega]; decide
      · rw [show k=0 by omega]; decide
    change fee a + tri (k+1) + (k+1) ≤ fee ((a+k)+1)
    unfold fee at *
    rw [tri,cost]
    have h0 := Mult.epsCost (a+k)
    split_ifs at ih ⊢ <;> omega
theorem epsBound (n : ℕ) : ‖eps n‖ ≤ (2:ℝ)^fee n := by
  by_cases h : n=4
  · subst n
    rw [Cal.e4,show fee 4=4 by decide,show (16:K)=2^4 by norm_num,norm_div,norm_neg,norm_pow,normTwo]
    have t : ‖(5:K)‖ ≤ 1 := by simpa using Padic.norm_int_le_one (p:=2) 5
    rw [div_le_iff₀ (by norm_num)]; norm_num; exact t
  apply (epsB n).trans
  apply pow_le_pow_right₀ (by norm_num)
  have := Mult.epsCost n
  cases n with
  | zero => decide
  | succ n =>
    have := Mult.epsCost n
    unfold fee; rw [cost]; split_ifs <;> omega
theorem pay (a i k : ℕ) (ha : 2 ≤ a) (hi : i ≤ k) (hp : i = 0 → k = 0) :
    fee a + (fee i + (2*k-i)) ≤ fee (a+k) := by
  have H := offset a k ha
  have B := balance i
  by_cases h : i=0
  · subst i; have e := hp rfl; subst k; simp [fee,cost]
  have D : tri i + (k-i) ≤ tri k := by
    clear H B; induction k with
    | zero => omega
    | succ k ih =>
      by_cases hh : i = k+1
      · rw [hh]; simp
      · rw [tri]; specialize ih (by omega) (by omega); omega
  omega

def controlled (X : Series) := ∀ i j, ‖X (i,j)‖ ≤ (2:ℝ)^(fee i+fee j)

theorem shifted (X : Series) (hx : controlled X) (p s k m : ℕ)
    (hp : 2 ≤ p) (hs : 2 ≤ s) :
    ‖sub X k m‖ ≤ (2:ℝ)^(fee (p+k)+fee (s+m)-(fee p+fee s)) := by
  apply sumBound _ _ _ (by positivity)
  intro i hi
  apply sumBound _ _ _ (by positivity)
  intro j hj
  have hik := Finset.mem_range.mp hi
  have hjm := Finset.mem_range.mp hj
  by_cases a : i = 0 ∧ k ≠ 0
  · simp [a.1,H,a.2]
  by_cases b : j = 0 ∧ m ≠ 0
  · simp [b.1,H,b.2]
  have P := pay p i k hp (by omega) (by omega)
  have S := pay s j m hs (by omega) (by omega)
  exact mb (mb (hx i j) (hbound i k) le_rfl) (hbound j m) (by omega)
theorem preserve (X : Series) (h : controlled X) : controlled (step X) := by
  intro x y
  simp only [step]
  split
  · rw [norm_zero]; positivity
  cases y with
  | zero => simpa [fee,cost] using epsBound x
  | succ y =>
    rw [norm_neg]
    apply db
    intro j z hj
    apply (Padic.nonarchimedean _ _).trans
    apply max_le
    · apply db
      intro i p hip
      have A := together i p
      have B := together (j+1) z
      rw [hip] at A
      rw [show j+1+z=y+1 by omega] at B
      exact mb (mb (epsBound _) (epsBound _) le_rfl) (h p z) (by omega)
    · apply db
      intro p k hpk
      apply db
      intro s m hsm
      unfold corr
      split
      · rename_i hc
        have A := together (j+1) s
        have B := together p k
        have C := together (j+1+s) m
        rw [hpk] at B
        rw [show j+1+s+m = y+1 by omega] at C
        have U := shifted X h p (j+1+s) k m hc.1 (by omega)
        rw [hpk, show j+1+s+m = y+1 by omega] at U
        exact mb (epsBound _) (mb (h _ _) U le_rfl) (by omega)
      · rw [mul_zero, norm_zero]; positivity

theorem majorant : controlled coeff := by
  have h (n : ℕ) : controlled (iter step n) := by
    induction n with
    | zero => intro i j; simp [iter]
    | succ n ih => exact preserve _ ih
  intro i j
  exact h (j+1) i j

theorem decays (p : Grid) : ‖sc p‖ ≤ dy (loss p.1+loss p.2) := by
  rcases p with ⟨i,j⟩
  rw [sc,norm_mul,norm_pow,normTwo]
  have hm := mul_le_mul_of_nonneg_right (majorant i j)
    (by positivity : (0:ℝ) ≤ (1/2)^wt (i,j))
  apply hm.trans
  have w : wt (i,j) = (fee i+fee j) + (loss i+loss j) := by
    change tri i + tri j = _
    have := balance i
    have := balance j
    omega
  rw [w, pow_add (1/2:ℝ), ← mul_assoc, ← mul_pow, show (2:ℝ)*(1/2)=1 by norm_num, one_pow, one_mul]
  exact le_rfl

#print axioms Sharp.decays
