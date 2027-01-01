import JetConv
open Reach ReachBudget Six Escape Mult Fast
namespace Jet
noncomputable section
set_option maxHeartbeats 800000

theorem halfDiff {b : ℝ} {u v : K} (h : ‖u-v‖ ≤ b) :
    ‖u/2 - v/2‖ ≤ 2*b := by
  rw [← sub_div,norm_div,normTwo]; linarith

theorem forceDiff (r e : Bool) {b : ℝ} {u v : Line} {k : ℕ} (p : 0 ≤ b)
    (h : ∀ i, i ≤ k+1 → ‖u i - v i‖ ≤ b) :
    ‖force r e u k - force r e v k‖ ≤ 2*b := by
  have g := bdiff (P e) p h
  apply nearby (g.trans (by linarith))
  cases r
  · simp only [extra,Bool.false_eq_true,↓reduceIte,← Finset.sum_sub_distrib]
    apply sumBound _ _ _ (by positivity)
    intro j hj
    have t := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
    rw [← mul_sub,norm_mul]
    apply (mul_le_of_le_one_left (norm_nonneg _) (edgeUnit k j t)).trans
    exact (bdiff (J e) (k:=j) p (fun i hi => h i (by omega))).trans (by linarith)
  · exact halfDiff g

def tracks (q a : ℕ) (M : ℝ) (r : Bool) (x : F) (v : Vec) :=
  ∀ k, k+a ≤ 7 → ‖scaled r x q k - pair v k‖ ≤ 2^a * M / 16384

theorem trackNext {q a : ℕ} {M : ℝ} {r : Bool} {x : F} {v : Vec}
    (p : 0 ≤ M) (h : tracks (q+1) a M r x v) (env : envelope x (2^a*M))
    (hq : 22 ≤ q) (e : Bool) :
    tracks q (a+1) M r (pureStep e e x) (advance r e v) := by
  intro k hk
  rw [← halfPair]
  apply combine _ (band (J e) (scaled r x (q+1)) k / 2) _ _
  · have w := jLead r e (J e) (by positivity) env q k hq (by omega)
    have eq : tens r (J e) (J e) x = pureStep e e x := by cases r <;> rfl
    rw [eq] at w
    apply w.trans
    rw [pow_succ]
    have : 0 ≤ 2^a*M := by positivity
    norm_num [dy]; linarith
  · have g := bdiff (J e) (k:=k) (by positivity : 0 ≤ 2^a*M/16384)
      (fun i hi => h i (by omega))
    apply (halfDiff g).trans
    rw [pow_succ]; exact le_of_eq (by ring)

theorem closeNext {q a : ℕ} {M : ℝ} {r : Bool} {x : F} {v : Vec}
    (p : 0 ≤ M) (h : tracks q a M r x v) (env : envelope x (2^a*M))
    (hq : 23 ≤ q) (ha : a ≤ 3) (e : Bool) (k : ℕ) (hk : k+a ≤ 6) :
    ‖slice r (leak e e x) q k - force r e (pair v) k‖ ≤ M/1024 := by
  have b : 2^a*M ≤ 8*M := by
    apply mul_le_mul_of_nonneg_right _ p
    exact (pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 2) ha).trans (by norm_num)
  apply combine _ (force r e (scaled r x q) k) _ _
  · apply (localForce r e (by positivity) env q k hq (by omega)).trans
    norm_num [dy]; linarith
  · apply (forceDiff r e (by positivity : 0 ≤ 2^a*M/16384)
      (fun i hi => h i (by omega))).trans
    linarith

theorem seed {R n : ℕ} (hR : 26 ≤ R) (hn : R ≤ n)
    (x : F) (r : Bool) : tracks n 0 (cap R x) r (initial R x) (vecAt R x r n) := by
  intro k hk
  have p := (least R x).1
  have z : scaled r (initial R x) n k = pair (vecAt R x r n) k := by
    rw [scaled,both]
    by_cases h : R < n <;>
      norm_num [linePart,show ¬R < k by omega,eta,pair,vecAt,h] 
    ring
  rw [z,sub_self,norm_zero]
  exact div_nonneg (mul_nonneg (by positivity) p) (by norm_num)
end
end Jet
