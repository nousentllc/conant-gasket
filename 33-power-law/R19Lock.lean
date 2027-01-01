import R19Half
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six FixedTrial
open R18
namespace Sprint
noncomputable section
set_option maxHeartbeats 2400000
set_option maxRecDepth 4096

def selected (i : ℕ) := i=10 ∨ i=11 ∨ i=14 ∨ i=15
instance (i : ℕ) : Decidable (selected i) := by unfold selected; infer_instance
theorem endpoints (i : Fin 16) : R18.Path (2^i.val) kill (if selected i.val then 5988 else 0) := by
  fin_cases i
  · exact (link c1_0 (link c1_0 (link c1_2 (link c4353_1 (link c19_1 (link c13090_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact (link c2_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact (link c4_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact (link c8_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact (link c16_0 (link c4368_0 (link c4368_2 (link c4368_1 (link c13105_1 (link c13107_3 (link c51_0 (link c4386_2 (done 0)))))))))
  · exact (link c32_0 (link c51_0 (link c4386_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact (link c64_0 (link c102_0 (link c85_2 (link c17_1 (link c13090_1 (link c17_3 (link c51_0 (link c4386_2 (done 0)))))))))
  · exact (link c128_0 (link c68_0 (link c102_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact (link c256_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact (link c512_0 (link c816_0 (link c4627_2 (link c802_1 (link c17_1 (link c13090_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact (link c1024_0 (link c1632_0 (link c1285_2 (link c5991_1 (link c1812_1 (link c13633_3 (link c13428_0 (link c5157_2 (done 5988)))))))))
  · exact (link c2048_0 (link c1088_0 (link c1542_2 (link c1365_1 (link c13364_1 (link c13648_3 (link c13383_0 (link c1287_2 (done 5988)))))))))
  · exact (link c4096_0 (link c0_0 (link c0_2 (link c0_1 (link c0_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact (link c8192_0 (link c768_0 (link c816_2 (link c4643_1 (link c2_1 (link c0_3 (link c0_0 (link c0_2 (done 0)))))))))
  · exact (link c16384_0 (link c1536_0 (link c1360_2 (link c6006_1 (link c13366_1 (link c13648_3 (link c13383_0 (link c1287_2 (done 5988)))))))))
  · exact (link c32768_0 (link c1024_0 (link c1632_2 (link c1365_1 (link c13364_1 (link c13648_3 (link c13383_0 (link c1287_2 (done 5988)))))))))
def charge (x : F) : K := x (2,2)+x (2,3)+x (3,2)+x (3,3)
theorem bits : ∀ i : Fin 16, let m := 2^i.val
    mask m 2 2 + mask m 2 3 + mask m 3 2 + mask m 3 3 =
    if selected i.val then 4 else 0 := by decide +kernel
def project (k : Grid) (x : F) : K := if mask 5988 k.1 k.2 = 4 then charge x else 0
theorem basisResidue (i : Fin 16) (k : Grid) :
    ‖walk (block (2^i.val)) kill k - project k (block (2^i.val))‖ ≤ dy 3 := by
  have e : project k (block (2^i.val)) = block (if selected i.val then 5988 else 0) k := by
    simp only [project,charge,atBlock,← Int.cast_add]
    rw [bits i]
    by_cases a : selected i.val
    · rw [ite_eq_left a,ite_eq_left a]
      have z : mask 5988 k.1 k.2 = 4 ∨ mask 5988 k.1 k.2 = 0 := by
        unfold mask; split <;> omega
      rcases z with z | z <;> simp [z]
    · simp [a,mask]
  rw [e]
  exact (coord (walk (block (2^i.val)) kill - block (if selected i.val then 5988 else 0)) k).trans (endpoints i)

theorem residue (x : F) (v : ℕ) (h : Tail x v 0) (k₀ : Grid) (n : ℕ)
    (cut : ∀ k, rad k ≤ 3 → n ≤ 4*k.1+k.2 → x k = 0) :
    ‖walk x kill k₀ - project k₀ x‖ ≤ dy (v+1) := by
  induction n generalizing x with
  | zero =>
    have b : ‖x‖ ≤ dy (v+1) := by
      apply (bound _ _ (dypos _).le).mpr
      intro k
      by_cases a : rad k ≤ 3
      · rw [cut k a (Nat.zero_le _),norm_zero]; exact (dypos _).le
      exact (h k).trans (down (by omega))
    have z : project k₀ x = 0 := by
      simp [project,charge,cut (2,2) (by decide) (by decide),cut (2,3) (by decide) (by decide),
        cut (3,2) (by decide) (by decide),cut (3,3) (by decide) (by decide)]
    rw [z,sub_zero]
    exact (coord _ _).trans ((walkNorm _ x).trans b)
  | succ n ih =>
    by_cases hn : n < 16
    · let p : Grid := (n/4,n%4)
      have hp : rad p ≤ 3 := by unfold rad p; dsimp; omega
      have ix : 4*p.1+p.2=n := by unfold p; dsimp; omega
      let b := block (2^n)
      have ab (k : Grid) : b k = if k=p then 4 else 0 := by
        simpa only [ix] using atom p hp k
      let c := x p / 4
      let y := c • b
      have yk (k : Grid) : y k = if k=p then x p else 0 := by
        change c*b k = _
        rw [ab]
        split
        · exact div_mul_cancel₀ _ (by norm_num)
        · exact mul_zero _
      have g : Tail (x-y) v 0 := by
        intro k
        change ‖x k-y k‖ ≤ _
        rw [yk]
        split
        · subst k; rw [sub_self,norm_zero]; exact (dypos _).le
        · rw [sub_zero]; exact h k
      have r := ih (x-y) g (by
        intro k hk le
        change x k-y k=0
        rw [yk]
        split
        · subst k; exact sub_self _
        · rename_i ne
          have e : n ≠ 4*k.1+k.2 := by
            intro e; apply ne; unfold rad at hk; apply Prod.ext <;> unfold p <;> dsimp <;> omega
          rw [cut k hk (by omega),sub_zero])
      have t : ‖walk y kill k₀ - project k₀ y‖ ≤ dy (v+1) := by
        have l : project k₀ y = c * project k₀ b := by
          unfold project charge y
          split <;> simp [mul_add]
        rw [l,show walk y kill k₀ = c * walk b kill k₀ by unfold y; rw [wscale]; rfl,
          ← mul_sub,norm_mul]
        have e := basisResidue ⟨n,hn⟩ k₀
        change ‖walk b kill k₀ - project k₀ b‖ ≤ dy 3 at e
        have f : ‖x p‖ ≤ dy v := by simpa [Nat.sub_eq_zero_of_le hp] using h p
        apply (mul_le_mul_of_nonneg_left e (norm_nonneg c)).trans
        unfold c
        rw [norm_div,norm4]
        unfold dy at *
        rw [pow_succ _ v]
        rw [show ‖x p‖ / ((1:ℝ)/2)^2 * (1/2)^3 = ‖x p‖*(1/2) by ring]
        exact mul_le_mul_of_nonneg_right f (by norm_num)
      have m := (Padic.nonarchimedean _ _).trans (max_le r t)
      have l : project k₀ (x-y) = project k₀ x - project k₀ y := by
        unfold project charge
        split <;> simp; abel
      rw [l,wsub] at m
      change ‖(walk x kill k₀ - walk y kill k₀ - _) + _‖ ≤ _ at m
      convert m using 2
      abel
    · exact ih x h (by intro k hk le; unfold rad at hk; omega)

theorem low (x : F) (v : ℕ) (h : Tail x v 0) :
    ‖charge x‖ ≤ dy (v+1) ↔ ‖walk x kill‖ ≤ dy (v+1) := by
  have b (k : Grid) := residue x v h k 16 (by intro i hi le; unfold rad at hi; omega)
  constructor
  · intro a
    apply (bound _ _ (dypos _).le).mpr
    intro k
    have z : ‖project k x‖ ≤ dy (v+1) := by
      unfold project; split
      · exact a
      · rw [norm_zero]; exact (dypos _).le
    have y := (Padic.nonarchimedean _ _).trans (max_le (b k) z)
    rwa [sub_add_cancel] at y
  intro a
  have t := subB ((coord _ (0,2)).trans a) (b (0,2))
  rw [sub_sub_cancel,project,ite_eq_left (by decide)] at t
  exact t

theorem stable (x : F) (v : ℕ) (h : Tail x v 0) (w : Address) : Tail (walk x w) v 0 := by
  induction w generalizing x with
  | nil => exact h
  | cons d w ih => exact ih _ (transfer d.1 d.2 h)

theorem conserved (x : F) (v : ℕ) (h : Tail x v 0) (w : Address) :
    ‖charge (walk x w)‖ ≤ dy (v+1) ↔ ‖charge x‖ ≤ dy (v+1) := by
  rw [low _ _ (stable x v h w),low x v h]
  have a := invariant x v h w
  constructor
  · intro b
    have c := subF b a
    rwa [sub_sub_cancel] at c
  intro b
  have c := addBound _ _ _ a b
  rwa [sub_add_cancel] at c

theorem lock (u : Address) (s : pot u = 0) (odd : ¬ ‖charge (X u)‖ ≤ dy (val u+1))
    (w : Address) : val (u++w) = val u ∧ pot (u++w) = 0 := by
  have t := minimal u
  rw [s] at t
  have a : val (u++w) = val u := by
    have b := valMono u w
    by_contra ne
    apply odd
    apply (low _ _ t).mpr
    have c : ‖walk (X u) w‖ ≤ dy (val u+1) := by
      unfold X; rw [← Escape.join, value]; exact down (by omega)
    have e := subF ((walkNorm kill _).trans c) (invariant _ _ t w)
    rwa [sub_sub_cancel] at e
  refine ⟨a,Nat.eq_zero_of_le_zero (smallPot _ _ ?_)⟩
  rw [a,X,Escape.join]; exact stable _ _ t w

theorem force (u : Address) (s : pot u = 0) (even : ‖charge (X u)‖ ≤ dy (val u+1)) :
    val u < val (u++kill) := by
  have t := minimal u
  rw [s] at t
  have y : dy (val (u++kill)) ≤ dy (val u+1) := by
    rw [← value,X,Escape.join]; exact (low _ _ t).mp even
  by_contra! g
  exact (strictDy _).not_ge ((down g).trans y)
#print axioms Sprint.lock
#print axioms Sprint.force
