import Attainment
open Reach Six Escape Page Filter Mult
namespace Fast
noncomputable section

theorem strictEnv {R : ℕ} {x : F} {B : ℝ} (p : 0 < B)
    (h : ∀ r n, R < n → ∀ k < 2, ‖slice r x n k‖ / 2^n < B) :
    ∃ b, 0 ≤ b ∧ b < B ∧ envelope (initial R x) b := by
  have hh := Metric.tendsto_nhds.mp (zero_at_infty x) (B/2) (by positivity)
  rw [cocompact_eq_cofinite, eventually_cofinite] at hh
  obtain ⟨m,hm⟩ := (hh.image rad).bddAbove
  let s := Finset.univ (α := Bool) ×ˢ (Finset.range (m+1) ×ˢ Finset.range 2)
  let v (a : Bool × ℕ × ℕ) :=
    if R < a.2.1 then ‖slice a.1 x a.2.1 a.2.2‖ / 2^a.2.1 else 0
  obtain ⟨a,ha,high⟩ := Finset.exists_max_image s v ⟨(false,0,0),by simp [s]⟩
  let b := max (B/2) (v a)
  have hb : 0 ≤ b := (show 0 ≤ B/2 by positivity).trans (le_max_left _ _)
  refine ⟨b,hb,max_lt (by linarith) ?_,?_⟩
  · unfold v
    split
    · exact h _ _ (by assumption) _ (Finset.mem_range.mp
        (Finset.mem_product.mp (Finset.mem_product.mp ha).2).2)
    · exact p
  have sm (r : Bool) (n : ℕ) (hn : R < n) (k : ℕ) (hk : k < 2) :
      ‖slice r x n k‖ ≤ 2^n*b := by
    rw [mul_comm,← div_le_iff₀ (by positivity)]
    by_cases u : n ≤ m
    · have t := high (r,n,k) (by simp [s,hk,u])
      exact (show ‖slice r x n k‖ / 2^n ≤ v a by simpa [v,hn] using t).trans (le_max_right _ _)
    apply (div_le_self (norm_nonneg _) (one_le_pow₀ (by norm_num))).trans
    apply le_trans _ (le_max_left _ _)
    by_contra! bad
    have z : rad (point r n k) ≤ m := hm ⟨_,by simpa [slice] using bad.le,rfl⟩
    cases r <;> simp [point,rad] at z <;> omega
  have est (r : Bool) (n k j : ℕ) (h : n ≤ j) : ‖linePart R r x n k‖ ≤ 2^j*b := by
    by_cases u : R < n
    · exact (lineEst R r x n k (by positivity) (sm r n u)).trans
        ((mul_le_of_le_one_left (by positivity)
          (pow_le_one₀ (by norm_num) (by norm_num))).trans (raiseEnv _ _ h _ hb))
    simp only [linePart,u,↓reduceIte,norm_zero]
    positivity
  rintro ⟨i,j⟩
  change ‖slice true (initial R x) i j‖ ≤ 2^(max i j)*b
  rw [both]
  exact (Padic.nonarchimedean _ _).trans
    (max_le (est _ _ _ _ (le_max_left _ _)) (est _ _ _ _ (le_max_right _ _)))

theorem same {u v : K} {M : ℝ} (h : ‖u-v‖ < M) (hv : ‖v‖ = M) : ‖u‖ = M := by
  have t := Padic.nonarchimedean (u-v) v
  rw [sub_add_cancel,hv,max_eq_right h.le] at t
  have g := Padic.nonarchimedean (v-u) u
  rw [sub_add_cancel,norm_sub_rev,hv] at g
  exact le_antisymm t ((le_max_iff.mp g).resolve_left (not_le.mpr h))

theorem shiftHigh {z : F} {M : ℝ} (p : 0 < M) (u : ‖z‖ ≤ M)
    (r e : Bool) (n k : ℕ) (hn : 19 ≤ n) (hk : 3 ≤ k)
    (h : ‖Q (slice r z (n+1)) (k+1)‖ = M) :
    ‖Q (slice r (op e e z) n) k‖ = M := by
  apply same _ h
  apply lt_of_le_of_lt _ (show M/2 < M by linarith)
  apply combine _ (Bit.A (along r e e) (Q (slice r z (n+1))) k)
  · apply (Bit.transition r e e z n k hn).trans
    norm_num [dy]; linarith
  exact qShift _ _ M p.le (qBound _ M (fun _ => (coord z _).trans u)) _ hk

def pair : Address := [(false,false),(true,true)]

theorem mixedPair : killing pair := by
  intro r d
  cases r <;> cases d <;> simp [has,pair,along]

theorem highSignal {R : ℕ} {x : F} {a : Grid} (hR : 24 ≤ R) (top : topAt R x a)
    (bad : ¬light R x ‖x a‖) {b : ℝ} (hb : 0 ≤ b) (sm : b < cap R x/4)
    (env : envelope (initial R x) b) (r : Bool) (n k : ℕ)
    (hn : R < n+2) (hk : 3 ≤ k) (edgeK : edge r (n+2) (k+2))
    (big : ‖Q (slice r x (n+2)) (k+2)‖ = cap R x) : SignalAt R x := by
  let M := cap R x
  let H := initial R x
  let z := x-H
  have strong := sharp bad
  have p : 0 < M := (norm_nonneg _).trans_lt strong
  have l := (least R x).2
  have size : ‖z‖ ≤ M := residualNorm (by omega) p.le l
    (fun i hi => (top.2 i hi).trans strong.le)
  have seed : ‖Q (slice r z (n+2)) (k+2)‖ = M := by
    have t := Bit.Qdiff (slice r z (n+2)) (Q (slice r x (n+2))) (mul_nonneg (dypos R).le p.le)
      (k+2) (fun i hi => crossTail (by omega) p.le l r _ _ hn (by unfold edge at *; omega))
    have qq (u : Line) : Q (Q u) (k+2) = Q u (k+2) := by simp [Q]
    rw [qq] at t
    apply same _ big
    exact t.trans_lt (mul_lt_of_lt_one_left p
      (pow_lt_one₀ (by norm_num) (by norm_num) (by omega)))
  have first := shiftHigh p size r false (n+1) (k+1) (by omega) (by omega) seed
  have next : ‖Q (slice r (walk z pair) n) k‖ = M :=
    shiftHigh p ((concrete false false z).trans size) r true n k (by omega) hk first
  have f := propagation pair H H b hb env (by simpa using hb)
  rw [show pureWalk H pair = 0 from killed R x pair mixedPair,sub_zero] at f
  have g : ‖walk x pair - walk z pair‖ ≤ 4*b := by
    have eq : walk z pair = walk x pair - walk H pair := by
      simp only [z,pair,walk,map_sub]
    rw [eq,sub_sub_cancel]
    norm_num [pair] at f ⊢
    exact f
  have out : ‖Q (slice r (walk x pair) n) k‖ = M := by
    apply same _ next
    apply lt_of_le_of_lt _ (show 4*b < M by unfold M; linarith)
    apply Bit.Qdiff _ _ (by positivity)
    exact fun i _ => (coord (walk x pair - walk z pair) _).trans g
  refine ⟨pair,mixedPair,by decide,r,n,k,by omega,by unfold edge at edgeK; omega,?_⟩
  rw [out]
  change M ≤ 2*M
  linarith
end
end Fast
