import Flow
open Real Filter Topology
noncomputable section
namespace Atlas
variable {c : Sample} {f g : ℕ → ℝ}

structure Ready (c : Sample) : Prop where
  ok : witness c = true
  pos : 1 ≤ L c
  cap : R c ≤ 8

theorem forwardReady : Ready D1.spec := by
  refine ⟨D1.fit,?_,?_⟩
  · change 1 ≤ (↑(788607386207:ℕ) : ℝ) / 100000000000
    norm_num
  · change (↑(788607386208:ℕ) : ℝ) / 100000000000 ≤ 8
    norm_num

theorem reverseReady : Ready D2.spec := by
  refine ⟨D2.fit,?_,?_⟩
  · change 1 ≤ (↑(800000000000:ℕ) : ℝ) / 100000000000
    norm_num
  · change (↑(800000000000:ℕ) : ℝ) / 100000000000 ≤ 8
    norm_num

theorem mono (p : witness c = true) (h : Below c f g) (t : ℕ) :
    Below c (flow c f t) (flow c g t) := by
  induction t with
  | zero => exact h
  | succ t ih =>
    intro i hi
    rw [flow,flow]
    exact List.sum_le_sum fun j hj => ih j ((line p hi).1 j hj)

theorem ladder (p : Ready c) (t : ℕ) {i : ℕ} (hi : i < c.types.width) :
    L c * U c t i ≤ U c (t+1) i ∧ U c (t+1) i ≤ R c * U c t i := by
  have base (j : ℕ) (h : j < c.types.width) :
      L c * test c j ≤ act c (test c) j ∧ act c (test c) j ≤ R c * test c j := by
    by_cases u : j = c.sink
    · rw [((testGood p.ok) j h).2 u,((positiveAct p.ok (testGood p.ok)) j h).2 u]
      simp
    exact testBounds p.ok ⟨h,u⟩
  have a := mono p.ok (f:=fun j => L c * test c j) (g:=flow c (test c) 1)
    (fun j h => (base j h).1) t i hi
  have b := mono p.ok (g:=fun j => R c * test c j) (f:=flow c (test c) 1)
    (fun j h => (base j h).2) t i hi
  rw [scaleFlow,semigroup,add_comm 1] at a b
  exact ⟨a,b⟩

theorem upos (p : Ready c) (t : ℕ) {i : ℕ} (hi : admissible c i) : 0 < U c t i := by
  induction t with
  | zero => exact testPos p.ok hi
  | succ t ih => exact lt_of_lt_of_le (mul_pos (lt_of_lt_of_le zero_lt_one p.pos) ih) (ladder p t hi.1).1

theorem powerBound (p : Ready c) (t k : ℕ) {i : ℕ} (hi : admissible c i) :
    U c (t+k) i ≤ 8^k * U c t i := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ',mul_assoc]
    exact (ladder p (t+k) hi.1).2.trans
      (mul_le_mul p.cap ih (upos p _ hi).le (by norm_num))

theorem common (p : Ready c) (t : ℕ) {i : ℕ} (hi : admissible c i) :
    U c (t+4) i ≤ 8589934592 * U c t 0 := by
  have a := (originOK p.ok).1
  have u := minor p.ok (positiveFlow p.ok (testGood p.ok) t) a.1 (get 21 c.fromRoot i) 7
  rw [((line p.ok hi.1).2.2 hi.2).1,semigroup] at u
  exact (powerBound p t 4 hi).trans (by
    have w : U c t i ≤ 8^7 * U c t 0 := u.trans (powerBound p t 7 a)
    exact (mul_le_mul_of_nonneg_left w (show (0:ℝ) ≤ 8^4 by norm_num)).trans (by
      rw [← mul_assoc]; norm_num))

def box (c : Sample) (f : ℕ → ℝ) (t : ℕ) (a b : ℝ) :=
  ∀ i < c.types.width, a * U c t i ≤ flow c f t i ∧ flow c f t i ≤ b * U c t i

theorem later (p : Ready c) {a b : ℝ} {t : ℕ} (h : box c f t a b) (k : ℕ) :
    box c f (t+k) a b := by
  intro i hi
  have l := mono p.ok (f:=fun j => a * flow c (test c) t j) (g:=flow c f t)
    (fun j hj => (h j hj).1) k i hi
  have r := mono p.ok (g:=fun j => b * flow c (test c) t j) (f:=flow c f t)
    (fun j hj => (h j hj).2) k i hi
  rw [scaleFlow,semigroup,semigroup] at l r
  exact ⟨l,r⟩
