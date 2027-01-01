import Quotient
open Six Reach ReachBudget Mult Escape Page
namespace Bit
noncomputable section

def sew (r : Bool) (a b : Bits) : Address := if r then b.zip a else a.zip b

def near (r : Bool) (x : F) (n t : ℕ) (c : K) (s : S) :=
  ∀ k ≤ 22+t, ‖Q (slice r x n) k - c*s k‖ ≤ ‖c‖ / 4

theorem scaleA (e : Bool) (c : K) (s : S) (k : ℕ) :
    A e (fun i => c*s i) k = c*A e s k := by
  have h (i : ℕ) : action e (fun j => c*s j) i = c*action e s i := by
    simp only [action,Finset.mul_sum,mul_left_comm c]
  simp only [A,Q,h]
  split <;> ring

theorem stepNear {r : Bool} {x : F} {n t : ℕ} {c : K} {s : S}
    (hn : 19 ≤ n) (size : ‖x‖ ≤ 32*‖c‖) (u : near r x (n+1) (t+1) c s)
    (e f : Bool) : near r (op e f x) n t c (A (along r e f) s) := by
  intro k hk
  let d := along r e f
  have pos : 0 ≤ ‖c‖/4 := by positivity
  apply combine _ (A d (Q (slice r x (n+1))) k)
  · apply (transition r e f x n k hn).trans
    norm_num [dy]; linarith
  rw [← scaleA]
  apply Qdiff _ _ pos
  intro i hi
  exact propagate false d _ _ (22+t) i (by simp [edge]; omega) _ pos
    (fun j hj => u _ (by simp [edge] at hj; omega))

theorem track (r : Bool) (n : ℕ) (hn : 19 ≤ n) (a b : Bits) (hb : b.length=a.length)
    (x : F) (s : S) (c : K) (size : ‖x‖ ≤ 32*‖c‖)
    (u : near r x (n+a.length) a.length c s) :
    near r (walk x (sew r a b)) n 0 c (unforced s a) := by
  induction a generalizing b x s with
  | nil =>
    simp only [List.length_nil,List.length_eq_zero_iff] at hb
    subst b
    simpa [sew,walk,unforced] using u
  | cons i a ih =>
    cases b with
    | nil => simp at hb
    | cons j b =>
      simp only [List.length_cons,Nat.succ.injEq] at hb
      have H (e f : Bool) := ih b hb (op e f x) (A (along r e f) s)
        ((concrete e f x).trans size) (stepNear (n:=n+a.length) (by omega) size u e f)
      cases r
      · simpa [sew,walk,unforced,A,along] using H i j
      · simpa [sew,walk,unforced,A,along] using H j i

theorem finish {r : Bool} {n : ℕ} {x : F} {s : S} {c : K}
    (hn : n ≤ 22) (hc : 0 < ‖c‖) (size : ‖x‖ ≤ 32*‖c‖)
    (h : near r x n 0 c s) (i : ℕ) (hi : i ≤ 22) (hit : (1:ℝ)/2 ≤ ‖s i‖) :
    qualifies 22 6 x := by
  have big : ‖c‖/2 ≤ ‖c*s i‖ := by rw [norm_mul]; nlinarith
  have H := protect _ _ _ (h i hi) (by linarith)
  let v := slice r x n
  have B : ‖c‖/2 ≤ max ‖v i‖ ‖v 1‖ := by
    have u : ‖Q v i‖ ≤ max ‖v i‖ ‖v 1‖ := by
      unfold Q
      split
      · rw [norm_zero]; positivity
      apply (Padic.nonarchimedean _ _).trans
      rw [norm_mul,qfactor]
      exact max_le_max le_rfl (mul_le_of_le_one_left (norm_nonneg _)
        (pow_le_one₀ (by norm_num) (by norm_num)))
    exact big.trans (H ▸ u)
  have go (k : ℕ) (hk : k ≤ 22) (low : ‖c‖/2 ≤ ‖v k‖) : qualifies 22 6 x := by
    have val : ‖x‖ * dy 6 ≤ ‖v k‖ := by norm_num [dy]; linarith
    have positive : 0 < ‖v k‖ := by linarith
    cases r
    · exact ⟨k,n,hk,hn,val,positive⟩
    · exact ⟨n,k,hn,hk,val,positive⟩
  exact (le_max_iff.mp B).elim (go i hi) (go 1 (by decide))

-- A finite segment suffices. There is no assumption on coordinates past 22+t.
def PeakAt (r : Bool) (x : F) (t : ℕ) :=
  ∃ (n m : ℕ) (c : K) (s : S), 19 ≤ n ∧ n ≤ 22 ∧ 2 ≤ m ∧ m ≤ 22+t ∧
    normalized s ∧ supB s 1 ∧ ‖s m‖ = 1 ∧ 0 < ‖c‖ ∧ ‖x‖ ≤ 32*‖c‖ ∧
    near r x (n+t) t c s

theorem half {r : Bool} {x : F} {t : ℕ} (H : PeakAt r x t) :
    ∃ U : Finset Bits, U ⊆ paths t ∧ 2^t ≤ 2*U.card ∧
      ∀ a ∈ U, ∀ b ∈ paths t, qualifies 22 6 (walk x (sew r a b)) := by
  classical
  obtain ⟨n,m,c,s,hn,hn',hm,fit,hz,hs,hm',hc,size,h⟩ := H
  refine ⟨goodAt 22 s t, Finset.filter_subset _ _,
    localized (by decide) s hz hs m hm hm' t fit,?_⟩
  intro a ha b hb
  obtain ⟨pa,i,hi,hit⟩ := Finset.mem_filter.mp ha
  have ea := lengthPath pa
  have eb := (lengthPath hb).trans ea.symm
  have tr := track r n hn a b eb x s c size (by rwa [ea])
  exact finish hn' hc ((walkNorm _ x).trans size) tr i hi hit
end
end Bit
