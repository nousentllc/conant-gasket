import Threshold
open Reach Six Mult Escape Page
namespace Fast
noncomputable section

-- The model takes digits in reverse order. Only pure evolution is needed
-- to compute the inhomogeneous term. The seed is the exterior Q-line.
def model (R : ℕ) (x : F) (r : Bool) : Address → ℕ → Line
  | [], n => Q (slice r x n)
  | d::w, n => fun k =>
    action (along r d.1 d.2) (model R x r w (n+1)) k +
    slice r (leak d.1 d.2 (pureWalk (initial R x) w.reverse)) n k

theorem snoc (x : F) (w : Address) (d : Bool × Bool) :
    walk x (w ++ [d]) = op d.1 d.2 (walk x w) ∧
    pureWalk x (w ++ [d]) = pureStep d.1 d.2 (pureWalk x w) := by
  induction w generalizing x with
  | nil => exact ⟨rfl,rfl⟩
  | cons a w ih => exact ⟨(ih (op a.1 a.2 x)).1,(ih (pureStep a.1 a.2 x)).2⟩

theorem tracking {R : ℕ} {x : F} {M : ℝ} (hR : 5 ≤ R) (p : 0 ≤ M)
    (l : light R x M) (core : ∀ i, rad i ≤ R → ‖x i‖ ≤ M)
    (r : Bool) (w : Address) (n : ℕ) (hn : 19 ≤ n)
    (start : R < n+w.length) (len : w.length ≤ 4) :
    ∀ k, edge r n k →
      ‖slice r (walk x w.reverse - pureWalk (initial R x) w.reverse) n k -
        model R x r w n k‖ ≤ M/16 := by
  induction w generalizing n with
  | nil =>
    intro k hk
    have h := crossTail hR p l r n k (by simpa using start) hk
    have t : dy R ≤ dy 5 := pow_le_pow_of_le_one (by norm_num) (by norm_num) hR
    apply h.trans
    apply (mul_le_mul_of_nonneg_right t p).trans
    norm_num [dy]; linarith
  | cons d w ih =>
    intro k hk
    simp only [List.length_cons] at start len
    let z := walk x w.reverse - pureWalk (initial R x) w.reverse
    have size : ‖z‖ ≤ 8*M := by
      apply (propagation w.reverse x _ M p (envInitial p l) (residualNorm hR p l core)).trans
      apply mul_le_mul_of_nonneg_right _ p
      rw [List.length_reverse]
      exact (pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 2) (show w.length ≤ 3 by omega)).trans
        (by norm_num)
    have proj := (boundary r d.1 d.2 z n k 7 (by omega)).trans
      (show dy 7 * ‖z‖ ≤ M/16 by norm_num [dy]; linarith)
    have t := combine _ _ _ _ proj
      (propagate r _ _ (model R x r w (n+1)) n k hk _ (by positivity)
        (ih (n+1) (by omega) (by omega) (by omega)))
    rw [List.reverse_cons,(snoc _ _ _).1,(snoc _ _ _).2,exactSplit,model]
    change ‖slice r (op d.1 d.2 z) n k + slice r _ n k - (_ + _)‖ ≤ _
    rw [add_sub_add_right_eq_sub]
    exact t

theorem trackedQ {R : ℕ} {x : F} {M : ℝ} (hR : 5 ≤ R) (p : 0 ≤ M)
    (l : light R x M) (core : ∀ i, rad i ≤ R → ‖x i‖ ≤ M)
    (r : Bool) (w : Address) (kill : killing w) (n k : ℕ) (hn : 19 ≤ n)
    (start : R < n+w.length) (len : w.length ≤ 4) (hk : edge r n k) :
    ‖Q (slice r (walk x w) n) k - Q (model R x r w.reverse n) k‖ ≤ M/16 := by
  have h := tracking hR p l core r w.reverse n hn (by simpa) (by simpa)
  rw [List.reverse_reverse,killed R x w kill,sub_zero] at h
  apply Bit.Qdiff _ _ (by positivity)
  intro i hi
  apply h
  unfold edge at *
  cases r <;> simp at * <;> omega

def ModelHit (R : ℕ) (x : F) :=
  ∃ w : Address, killing w ∧ w.length ≤ 4 ∧
    ∃ r n k, 22 ≤ n ∧ R < n+w.length ∧ edge r n k ∧
      cap R x ≤ 2*‖Q (model R x r w.reverse n) k‖

theorem modelSignal {R : ℕ} {x : F} {a : Grid} (hR : 5 ≤ R) (top : topAt R x a)
    (bad : ¬light R x ‖x a‖) (s : ModelHit R x) : SignalAt R x := by
  obtain ⟨w,hw,len,r,n,k,hn,start,hk,h⟩ := s
  have strong := sharp bad
  have p := (norm_nonneg _).trans_lt strong
  have q := trackedQ hR p.le (least R x).2
    (fun i hi => (top.2 i hi).trans strong.le) r w hw n k (by omega) start len hk
  let u := Q (slice r (walk x w) n) k
  let v := Q (model R x r w.reverse n) k
  have t : ‖v‖ ≤ max ‖u‖ (cap R x/16) := by
    have j := (Padic.nonarchimedean u (v-u)).trans
      (max_le_max le_rfl (show ‖v-u‖ ≤ cap R x/16 by rw [norm_sub_rev]; exact q))
    simpa using j
  refine ⟨w,hw,len,r,n,k,hn,by unfold edge at hk; omega,?_⟩
  change cap R x ≤ 2*‖v‖ at h
  change cap R x ≤ 2*‖u‖
  rcases le_max_iff.mp t with t|t <;> linarith

def ModelHits (R : ℕ) := ∀ v : Address, ∀ a, topAt R (walk blank v) a →
    ¬light R (walk blank v) ‖walk blank v a‖ → ModelHit R (walk blank v)

theorem reduction (s : ∃ R ≥ 22, ModelHits R) : ∃ R ≥ 22, Signals R := by
  obtain ⟨R,hR,h⟩ := s
  exact ⟨R,hR,fun v a top bad => modelSignal (by omega) top bad (h v a top bad)⟩
end
end Fast
