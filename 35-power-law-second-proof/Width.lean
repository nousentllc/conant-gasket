import Drift
import Conjugacy
import InkSize
import Signal
import Core
open Six Reach ReachBudget Mult Escape Ink Page Ladder
-- Steps 1 and 2: how far out a page after L halvings can carry its norm.
namespace Local
noncomputable section

theorem triTwo (n : ℕ) : 2*tri n + n = n*n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [tri]; nlinarith

theorem rawSize (u : Address) (k : Grid) :
    ‖raw (walk Page.blank u) k‖ ≤ (2:ℝ)^bet k.1 k.2 := by
  have int (p : Pens) (i : Grid) : ‖liftPen p i‖ ≤ 1 := by
    simpa [liftPen] using Padic.norm_int_le_one (p:=2) (p i)
  have one : (1:ℝ) ≤ 2^bet k.1 k.2 := one_le_pow₀ (by norm_num)
  have enc : Encodes (walk Page.blank u) (sums u) := allRecords Formal.substitution u
  rw [(penRaw _ _).mp enc]
  refine (Padic.nonarchimedean _ _).trans (max_le ((int _ _).trans one) ?_)
  apply sumBound _ _ _ (by positivity)
  rintro ⟨i,l⟩ h
  simp only [Ink.box,Finset.mem_product,Finset.mem_range] at h
  rw [norm_mul]
  refine (mul_le_of_le_one_right (norm_nonneg _) (int _ _)).trans ?_
  change ‖coeff (k.1-i,k.2-l)‖ ≤ _
  rcases Nat.eq_zero_or_pos (k.1-i) with z|z
  · rw [z,rawTau.1,norm_zero]; positivity
  · obtain ⟨n,hn⟩ : ∃ n, k.1-i = n+1 := ⟨k.1-i-1,by omega⟩
    rw [hn]
    refine (rawTau.2 n (k.2-l)).trans (pow_le_pow_right₀ (by norm_num) ?_)
    have a : (n+1)*(k.2-l) ≤ k.1*k.2 := Nat.mul_le_mul (by omega) (by omega)
    unfold bet; omega

theorem ground (u : Address) :
    dy (u.length+u.length*u.length+1) ≤ ‖walk Page.blank u‖ := by
  refine le_trans (le_of_eq ?_) ((countFloor u).trans (coord _ _))
  rw [floorIndex,dy,dy,pow_add _ _ 6]; ring

theorem far (L a c : ℕ) (h : 6*(L+1)+4 ≤ max a c) :
    bet a c + out (a,c) + (L+L*L+1) ≤ 6*(L+1) + (tri a+tri c) := by
  have A := triTwo a
  have C := triTwo c
  unfold out rad bet
  simp only
  rcases le_total a c with q|q
  · rw [max_eq_right q] at h ⊢
    obtain ⟨d,rfl⟩ : ∃ d, c = 6*L+10+d := ⟨c-(6*L+10),by omega⟩
    have key : 4*a+2*(6*L+10+d)+a*(6*L+10+d)+2*(6*L+10+d)+2*L+2*(L*L)+2+a+(6*L+10+d) ≤
        12*L+12+a*a+(6*L+10+d)*(6*L+10+d)+10 := by nlinarith [sq_nonneg ((6*L+10+d:ℤ)-2*a+5), sq_nonneg ((a:ℤ)-(6*L+10+d)),sq_nonneg ((6*L+10+d:ℤ)-2*a)]
    omega
  · rw [max_eq_left q] at h ⊢
    obtain ⟨d,rfl⟩ : ∃ d, a = 6*L+10+d := ⟨a-(6*L+10),by omega⟩
    have key : 4*(6*L+10+d)+2*c+(6*L+10+d)*c+2*(6*L+10+d)+2*L+2*(L*L)+2+(6*L+10+d)+c ≤
        12*L+12+(6*L+10+d)*(6*L+10+d)+c*c+10 := by nlinarith [sq_nonneg ((6*L+10+d:ℤ)-2*c+3), sq_nonneg ((6*L+10+d:ℤ)-2*c)]
    omega

theorem wide (u : Address) (g : Grid) :
    ‖walk Page.blank u g‖ * 2^out g ≤ 2^(6*(u.length+1)) * ‖walk Page.blank u‖ := by
  by_cases h : rad g ≤ 6*(u.length+1)+3
  · rw [mul_comm]
    exact mul_le_mul (pow_le_pow_right₀ (by norm_num) (by unfold out; omega)) (coord _ _)
      (norm_nonneg _) (by positivity)
  · refine le_trans ?_ (mul_le_mul_of_nonneg_left (ground u) (by positivity))
    have f := far u.length g.1 g.2 (by unfold rad at h; omega)
    rw [← weighted]
    have r := rawSize u g
    have two (n : ℕ) : (2:ℝ)^n * (1/2)^n = 1 := by rw [← mul_pow]; norm_num
    set N := u.length+u.length*u.length+1
    have e : (2:ℝ)^(bet g.1 g.2)*2^out g*2^N ≤ 2^(6*(u.length+1))*2^wt g := by
      rw [← pow_add,← pow_add,← pow_add]
      exact pow_le_pow_right₀ (by norm_num) f
    have t := mul_le_mul_of_nonneg_right e (show (0:ℝ) ≤ (1/2)^wt g * (1/2)^N by positivity)
    calc _ ≤ (2:ℝ)^(bet g.1 g.2) * (1/2)^wt g * 2^out g := by gcongr
      _ = (2:ℝ)^(bet g.1 g.2)*2^out g*(2^N*(1/2)^N)*(1/2)^wt g := by rw [two]; ring
      _ = (2:ℝ)^(bet g.1 g.2)*2^out g*2^N*((1/2)^wt g * (1/2)^N) := by ring
      _ ≤ _ := t
      _ = 2^(6*(u.length+1))*(2^wt g*(1/2)^wt g)*(1/2)^N := by ring
      _ = _ := by rw [two]; unfold dy; ring
end
end Local
#print axioms Local.wide
