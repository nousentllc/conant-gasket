import R18Basis
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six FixedTrial
namespace R18
noncomputable section
set_option maxHeartbeats 2400000
set_option maxRecDepth 4096
theorem atom (p : Grid) (hp : rad p ≤ 3) (k : Grid) :
    block (2^(4*p.1+p.2)) k = if k=p then 4 else 0 := by
  rw [atBlock]
  unfold rad at hp
  by_cases h : k.1 < 4 ∧ k.2 < 4
  · have a := rowMask ⟨p.1,by omega⟩ ⟨p.2,by omega⟩ ⟨k.1,h.1⟩ ⟨k.2,h.2⟩
    simp only at a
    rw [a]
    simp [Prod.ext_iff]
  have ne : k ≠ p := by intro e; subst k; omega
  simp [mask,h,ne]

theorem norm4 : ‖(4:K)‖ = dy 2 := by
  rw [show (4:K) = 2^2 by norm_num,norm_pow,normTwo]; rfl

theorem peel (x : F) (v : ℕ) (h : Tail x v 0) (d : Digit) (n : ℕ)
    (cut : ∀ k, rad k ≤ 3 → n ≤ 4*k.1+k.2 → x k = 0) :
    ‖diff d x‖ ≤ dy (v+1) := by
  induction n generalizing x with
  | zero =>
    have b : ‖x‖ ≤ dy (v+1) := by
      apply (bound _ _ (dypos _).le).mpr
      intro k
      by_cases a : rad k ≤ 3
      · rw [cut k a (Nat.zero_le _),norm_zero]; exact (dypos _).le
      exact (h k).trans (down (by omega))
    exact subF ((walkNorm _ x).trans b) ((walkNorm _ x).trans b)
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
      have t : ‖diff d y‖ ≤ dy (v+1) := by
        change ‖diff d (c • b)‖ ≤ _
        rw [diff,wscale,wscale]
        apply (bound _ _ (dypos _).le).mpr
        intro i
        change ‖c * walk b (d::kill) i - c * walk b kill i‖ ≤ _
        rw [← mul_sub,norm_mul]
        have e : ‖walk b (d::kill) i - walk b kill i‖ ≤ dy 3 :=
          (coord (diff d b) i).trans (basis ⟨n,hn⟩ d)
        have f : ‖x p‖ ≤ dy v := by simpa [Nat.sub_eq_zero_of_le hp] using h p
        apply (mul_le_mul_of_nonneg_left e (norm_nonneg c)).trans
        unfold c
        rw [norm_div,norm4]
        unfold dy at *
        rw [pow_succ _ v]
        rw [show ‖x p‖ / ((1:ℝ)/2)^2 * (1/2)^3 = ‖x p‖*(1/2) by ring]
        exact mul_le_mul_of_nonneg_right f (by norm_num)
      have m := addBound _ _ _ r t
      unfold diff at *
      rw [wsub,wsub] at m
      convert m using 2
      abel
    · exact ih x h (by intro k hk le; unfold rad at hk; omega)

theorem invariant (x : F) (v : ℕ) (h : Tail x v 0) (w : Address) :
    ‖walk (walk x w) kill - walk x kill‖ ≤ dy (v+1) := by
  induction w generalizing x with
  | nil => rw [walk,sub_self,norm_zero]; exact (dypos _).le
  | cons d w ih =>
    have b := peel x v h d 16 (by intro k hk le; unfold rad at hk; omega)
    have a := ih _ (transfer d.1 d.2 h)
    unfold diff at b
    rw [walk] at b
    have c := addBound _ _ _ a b
    rw [sub_add_sub_cancel] at c
    exact c

theorem reach (u : Address) (k : ℕ) (e : Live (B k) u) :
    ∃ w : Address, ‖walk (X u) w‖ ≤ dy (k+1) := by
  obtain ⟨a,ha,ca⟩ := e
  rw [Formal.events] at ha
  obtain ⟨t,ht⟩ := Set.mem_iUnion.mp ha
  have r := Page.increasing (k+1) (Nat.le_add_right t u.length) ht
  change ‖orbit a (t+u.length)‖ ≤ dy (k+1) at r
  rw [wordState] at r
  obtain ⟨w,hw⟩ := nest a (Nat.le_add_left u.length t)
  rw [(cellEq u a).mp ca] at hw
  rw [← hw,Escape.join] at r
  exact ⟨w,r⟩

theorem escape (u : Address) (k : ℕ) (s : pot u = 0) (vk : val u ≤ k)
    (e : Live (B k) u) : ∃ w : Word 8, val u < val (u ++ List.ofFn w) := by
  obtain ⟨w,hw⟩ := reach u k e
  have t := minimal u
  rw [s] at t
  have h := invariant _ _ t w
  have z := subF ((walkNorm kill _).trans (hw.trans (down (by omega : val u+1 ≤ k+1)))) h
  rw [sub_sub_cancel] at z
  have y : dy (val (u++kill)) ≤ dy (val u+1) := by
    rw [← value,X,Escape.join]; exact z
  have a : val u < val (u++kill) := by
    by_contra! g
    exact (strictDy _).not_ge ((down g).trans y)
  refine ⟨kill.get,?_⟩
  change val u < val (u++List.ofFn kill.get)
  rwa [List.ofFn_get]

theorem localData : LocalData val pot :=
  ⟨value,depth,fun u => smallPot _ _ (width u),budget,drift,escape⟩

theorem polynomial (k : ℕ) (h : 17 ≤ k) :
    (volume (Share.region k)).toReal ≤ factor⁻¹ * ((k:ℝ)/17)^(-FixedTrial.delta) :=
  FixedTrial.power localData k h
#print axioms R18.polynomial
