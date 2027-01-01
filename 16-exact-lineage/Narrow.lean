import Squeeze
open Real Filter Topology
noncomputable section
namespace Atlas
variable {c : Sample} {f : ℕ → ℝ} {a b : ℝ} {t : ℕ}

theorem pin (p : Ready c) (h : box c f t a b) (g : Good c f) {i : ℕ} (hi : admissible c i) :
    flow c f t 0 - a * U c t 0 ≤ flow c f (t+4) i - a * U c (t+4) i ∧
    b * U c t 0 - flow c f t 0 ≤ b * U c (t+4) i - flow c f (t+4) i := by
  have z := ((line p.ok hi.1).2.2 hi.2).2.1
  have u := positiveFlow p.ok (testGood p.ok) t
  have v := positiveFlow p.ok g t
  have left : Good c (fun j => flow c f t j - a * flow c (test c) t j) := by
    intro j hj
    exact ⟨sub_nonneg.mpr (h j hj).1, fun e => by dsimp only; rw [(u j hj).2 e,(v j hj).2 e]; ring⟩
  have right : Good c (fun j => b * flow c (test c) t j - flow c f t j) := by
    intro j hj
    exact ⟨sub_nonneg.mpr (h j hj).2, fun e => by dsimp only; rw [(u j hj).2 e,(v j hj).2 e]; ring⟩
  have l := minor p.ok left hi.1 (get 12 c.toRoot i) 4
  have r := minor p.ok right hi.1 (get 12 c.toRoot i) 4
  rw [z,subFlow,scaleFlow,semigroup,semigroup] at l r
  exact ⟨l,r⟩

def ratio (c : Sample) (f : ℕ → ℝ) (t : ℕ) := flow c f t 0 / U c t 0
theorem inBox (p : Ready c) (h : box c f t a b) :
    a ≤ ratio c f t ∧ ratio c f t ≤ b := by
  have u := (originOK p.ok).1
  exact ⟨(le_div_iff₀ (upos p t u)).mpr (h 0 u.1).1,(div_le_iff₀ (upos p t u)).mpr (h 0 u.1).2⟩

def beta : ℝ := 99999999999 / 100000000000
theorem bpos : 0 < beta := by unfold beta; norm_num
theorem bsmall : beta < 1 := by unfold beta; norm_num

theorem narrow (p : Ready c) (h : box c f t a b) (g : Good c f) :
    ∃ x y, box c f (t+4) x y ∧ y-x ≤ (b-a) * beta^4 := by
  have w := (inBox p h).1.trans (inBox p h).2
  let d := (b-a)/17179869184
  have step : b-a-d ≤ (b-a)*beta^4 := by
    rw [show b-a-d=(b-a)*(1-1/17179869184) by dsimp [d]; ring]
    exact mul_le_mul_of_nonneg_left (by unfold beta; norm_num) (sub_nonneg.mpr w)
  have bound (i : ℕ) (hi : admissible c i) : d * U c (t+4) i ≤ (b-a) * U c t 0 / 2 := by
    have u := mul_le_mul_of_nonneg_left (common p t hi) (sub_nonneg.mpr w)
    dsimp [d]; linarith only [u]
  have l := later p h 4
  have zero (i : ℕ) (hi : i < c.types.width) (e : i = c.sink) :
      flow c f (t+4) i = 0 ∧ U c (t+4) i = 0 :=
    ⟨(positiveFlow p.ok g _ i hi).2 e,(positiveFlow p.ok (testGood p.ok) _ i hi).2 e⟩
  by_cases u : (b-a)*U c t 0/2 ≤ flow c f t 0 - a*U c t 0
  · refine ⟨a+d,b,?_,by linarith only [step]⟩
    intro i hi
    refine ⟨?_,(l i hi).2⟩
    by_cases e : i = c.sink
    · rw [(zero i hi e).1,(zero i hi e).2,mul_zero]
    · linarith only [u,bound i ⟨hi,e⟩,(pin p h g ⟨hi,e⟩).1]
  · refine ⟨a,b-d,?_,by linarith only [step]⟩
    intro i hi
    refine ⟨(l i hi).1,?_⟩
    by_cases e : i = c.sink
    · rw [(zero i hi e).1,(zero i hi e).2,mul_zero]
    · linarith only [u,bound i ⟨hi,e⟩,(pin p h g ⟨hi,e⟩).2]

theorem envelope (p : Ready c) (h : box c f 0 a b) (g : Good c f) (n : ℕ) :
    ∃ x y, box c f n x y ∧ y-x ≤ (2*(b-a))*beta^n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases u : n < 4
    · refine ⟨a,b,by simpa using later p h n,?_⟩
      have w := (inBox p h).1.trans (inBox p h).2
      have l := pow_le_pow_of_le_one bpos.le bsmall.le (show n ≤ 4 by omega)
      have t : 1 ≤ 2*beta^n := by
        have z : 1 ≤ 2*beta^4 := by unfold beta; norm_num
        linarith
      linarith only [mul_le_mul_of_nonneg_left t (sub_nonneg.mpr w)]
    obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le (Nat.le_of_not_lt u)
    obtain ⟨x,y,v,w⟩ := ih m (by omega)
    obtain ⟨i,j,z,k⟩ := narrow p v g
    rw [add_comm 4,pow_add,← mul_assoc]
    exact ⟨i,j,z,k.trans (mul_le_mul_of_nonneg_right w (pow_nonneg bpos.le _))⟩
