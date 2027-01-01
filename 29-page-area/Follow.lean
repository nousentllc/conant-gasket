import JetWindow
import StepRows
open Six Reach ReachBudget Escape Mult Page Fast
namespace Jet
noncomputable section

def pairs (w : List Bool) : Address := w.map fun d => (d,d)

-- One digit halves the integer matrix step. The list is in reverse time order.
def iter (r : Bool) (v : I → K) : List Bool → I → K
  | [] => v
  | d::w => fun i => act (digit r d) (iter r v w) i / 2

theorem modeStep (r d : Bool) (v : I → K) (k : ℕ) :
    1/2*action d (modes v) k = modes (fun i => act (digit r d) v i/2) k := by
  have l : action d (modes v) k = action d one k*v 6 + action d inv k*v 7 := by
    simp only [action,modes,mul_add,Finset.sum_add_distrib,Finset.sum_mul,mul_assoc]
  have a : act (digit r d) v 6 = if d then v 6 else 0 := by
    cases r <;> cases d <;>
      simp [act,digit,colStep0,colStep1,rowStep0,rowStep1,vec,I,Fin.sum_univ_eight]
  have b : act (digit r d) v 7 = if d then 0 else -v 7 := by
    cases r <;> cases d <;>
      simp [act,digit,colStep0,colStep1,rowStep0,rowStep1,vec,I,Fin.sum_univ_eight]
  rw [l,deltaJ,invJ,modes,a,b]
  cases d <;> simp <;> ring

theorem rowExact (r d : Bool) (S : ℕ → K) (v : I → K) (i : I) (n : ℕ) (hn : n ≤ 7)
    (hi : i.val+3 ≤ n)
    (h : ∀ j : I, j.val < 6 → j.val+2 ≤ n → Q S (j.val+2) = v j) :
    Q (fun m => action d S m + force r d (modes v) m) (i.val+2) =
      act (digit r d) v i / 2 := by
  have g (j : ℕ) (hj : j < 6) (hj' : j+2 ≤ n) :
      S (j+2) + (-1)^(j+2)*2^tri (j+2)*S 1 = v ⟨j,by omega⟩ := by
    have t := h ⟨j,by omega⟩ hj hj'
    rwa [Q,ite_eq_right (show ¬ j+2 < 2 by omega)] at t
  change Q (fun m => lineSum (J d) S m + force r d (modes v) m) (i.val+2) = _
  obtain ⟨i,hi8⟩ := i
  simp only at hi ⊢
  have h0 := g 0 (by omega) (by omega)
  have h1 := g 1 (by omega) (by omega)
  norm_num [tri] at h0 h1
  have i4 : i ≤ 4 := by omega
  interval_cases i
  · cases r <;> cases d
    · exact s002 S v h0 h1
    · exact s012 S v h0 h1
    · exact s102 S v h0 h1
    · exact s112 S v h0 h1
  · have h2 := g 2 (by omega) (by omega)
    norm_num [tri] at h2
    cases r <;> cases d
    · exact s003 S v h0 h1 h2
    · exact s013 S v h0 h1 h2
    · exact s103 S v h0 h1 h2
    · exact s113 S v h0 h1 h2
  · have h2 := g 2 (by omega) (by omega)
    have h3 := g 3 (by omega) (by omega)
    norm_num [tri] at h2 h3
    cases r <;> cases d
    · exact s004 S v h0 h1 h2 h3
    · exact s014 S v h0 h1 h2 h3
    · exact s104 S v h0 h1 h2 h3
    · exact s114 S v h0 h1 h2 h3
  · have h2 := g 2 (by omega) (by omega)
    have h3 := g 3 (by omega) (by omega)
    have h4 := g 4 (by omega) (by omega)
    norm_num [tri] at h2 h3 h4
    cases r <;> cases d
    · exact s005 S v h0 h1 h2 h3 h4
    · exact s015 S v h0 h1 h2 h3 h4
    · exact s105 S v h0 h1 h2 h3 h4
    · exact s115 S v h0 h1 h2 h3 h4
  · have h2 := g 2 (by omega) (by omega)
    have h3 := g 3 (by omega) (by omega)
    have h4 := g 4 (by omega) (by omega)
    have h5 := g 5 (by omega) (by omega)
    norm_num [tri] at h2 h3 h4 h5
    cases r <;> cases d
    · exact s006 S v h0 h1 h2 h3 h4 h5
    · exact s016 S v h0 h1 h2 h3 h4 h5
    · exact s106 S v h0 h1 h2 h3 h4 h5
    · exact s116 S v h0 h1 h2 h3 h4 h5

theorem QQ (u : Line) (k : ℕ) : Q (Q u) k = Q u k := by
  by_cases h : k < 2 <;> simp [Q,h]

theorem startMode (R : ℕ) (x : F) (r : Bool) (n k : ℕ) (hk : k ≤ R) :
    2^n*slice r (initial R x) n k = modes (vecAt R x r n) k := by
  rw [both,linePart,linePart,ite_eq_right (show ¬ R < k by omega),add_zero]
  by_cases h : R < n
  · simp [modes,vecAt,h,eta]; ring
  · simp [modes,vecAt,h]

theorem diagAlong (r d : Bool) : along r d d = d := by cases r <;> rfl

theorem follow {R : ℕ} {x : F} {M : ℝ} (hR : 26 ≤ R) (p : 0 ≤ M) (l : light R x M)
    (r : Bool) (n : ℕ) (hn : R ≤ n) (w : List Bool) (len : w.length ≤ 4)
    (q : ℕ) (hq : q+w.length = n) :
    envelope (pureWalk (initial R x) (pairs w).reverse) (2^w.length*M) ∧
    (∀ k, k+w.length ≤ 7 →
      ‖2^q*slice r (pureWalk (initial R x) (pairs w).reverse) q k -
        modes (iter r (vecAt R x r n) w) k‖ ≤ 2^w.length*(dy 20*M)) ∧
    ∃ S : Line, (∀ k, k+w.length ≤ 7 →
        ‖model R x r (pairs w) (q+1) k - S k‖ ≤ dy 10*M) ∧
      ∀ i : I, i.val < 6 → i.val+2+w.length ≤ 7 →
        Q S (i.val+2) = iter r (vecAt R x r n) w i := by
  induction w generalizing q with
  | nil =>
    simp only [List.length_nil,add_zero] at hq
    subst q
    refine ⟨?_,?_,Q (slice r x (n+1)),?_,?_⟩
    · simpa [pairs,pureWalk] using envInitial p l
    · intro k hk
      change ‖2^n*slice r (initial R x) n k - modes (vecAt R x r n) k‖ ≤ _
      rw [startMode _ _ _ _ _ (by simp at hk; omega),sub_self,norm_zero]
      exact mul_nonneg (by positivity) (mul_nonneg (dypos _).le p)
    · intro k _
      change ‖Q (slice r x (n+1)) k - Q (slice r x (n+1)) k‖ ≤ _
      rw [sub_self,norm_zero]
      exact mul_nonneg (dypos _).le p
    · intro i hi _
      rw [QQ]
      simp [iter,vecAt,hi]
  | cons d w ih =>
    simp only [List.length_cons] at len hq
    obtain ⟨env,fast,S,close,val⟩ := ih (by omega) (q+1) (by omega)
    have pos : (0:ℝ) ≤ 2^w.length*M := by positivity
    have walkEq : pureWalk (initial R x) (pairs (d::w)).reverse =
        pureStep d d (pureWalk (initial R x) (pairs w).reverse) := by
      rw [pairs,List.map_cons,List.reverse_cons,(snoc _ _ _).2]
      rfl
    refine ⟨?_,?_,fun k => action d S k + force r d (modes (iter r (vecAt R x r n) w)) k,?_,?_⟩
    · rw [walkEq,List.length_cons,pow_succ,mul_comm (2^w.length) (2:ℝ),mul_assoc]
      exact envTensor _ _ _ _ pos env
    · intro k hk
      simp only [List.length_cons] at hk ⊢
      rw [walkEq]
      have a := moveFast pos env r d d q k (by omega) (by omega)
      rw [diagAlong] at a
      have b := actionBound d (fun i => 2^(q+1)*slice r
        (pureWalk (initial R x) (pairs w).reverse) (q+1) i -
          modes (iter r (vecAt R x r n) w) i) k _
        (mul_nonneg (by positivity) (mul_nonneg (dypos 20).le p))
        (fun i hi => fast i (by omega))
      have half : ‖(1/2:K)‖ = 2 := by rw [norm_div,normTwo,norm_one]; norm_num
      apply combine _ _ _ _ (a.trans ?_)
      · rw [iter,← modeStep,← mul_sub,norm_mul,half,
          show (2:ℝ)^(w.length+1)*(dy 20*M) = 2*(2^w.length*(dy 20*M)) by rw [pow_succ]; ring]
        apply mul_le_mul_of_nonneg_left _ (by norm_num)
        simpa only [action,mul_sub,Finset.sum_sub_distrib] using b
      · rw [show (2:ℝ)^3*(dy (q+1)*(2^w.length*M)) = (dy (q+1)*(2^(w.length+3)*M)) by
          rw [pow_add]; ring]
        exact trade _ _ _ _ _ p (by omega)
    · intro k hk
      simp only [List.length_cons] at hk
      have E : model R x r (pairs (d::w)) (q+1) k =
          action (along r d d) (model R x r (pairs w) (q+1+1)) k +
          slice r (leak d d (pureWalk (initial R x) (pairs w).reverse)) (q+1) k := rfl
      have size : 2^10*(dy (q+1)*(2^w.length*M)) ≤ dy 10*M := by
        rw [show (2:ℝ)^10*(dy (q+1)*(2^w.length*M)) = (dy (q+1)*(2^(w.length+10)*M)) by
          rw [pow_add]; ring]
        simpa using trade (q+1) (w.length+10) 10 0 M p (by omega)
      have a := (localForce pos env r d d (q+1) k (by omega) (by omega)).trans size
      have b := (forceBound r d _ _ k _ (mul_nonneg (by positivity) (mul_nonneg (dypos 20).le p))
        (fun i hi => fast i (by omega))).trans
          (show 2*(2^w.length*(dy 20*M)) ≤ dy 10*M by
            rw [show 2*(2^w.length*(dy 20*M)) = dy 20*(2^(w.length+1)*M) by rw [pow_succ]; ring]
            simpa using trade 20 (w.length+1) 10 0 M p (by omega))
      have c := actionBound d (fun i => model R x r (pairs w) (q+1+1) i - S i) k _
        (mul_nonneg (dypos 10).le p) (fun i hi => close i (by omega))
      rw [diagAlong] at E a
      rw [E,add_sub_add_comm]
      apply (Padic.nonarchimedean _ _).trans
      apply max_le _ (combine _ _ _ _ a b)
      simpa only [action,mul_sub,Finset.sum_sub_distrib] using c
    · intro i hi hk
      simp only [List.length_cons] at hk
      exact rowExact r d S _ i (7-w.length) (by omega) (by omega)
        (fun j hj hj' => val j hj (by omega))

theorem actHalf (A : Mat) (v : I → K) :
    act A (fun i => v i/2) = fun i => act A v i/2 := by
  funext i
  simp only [act,Finset.sum_div,mul_div_assoc]

theorem iterObserved (r : Bool) (v : I → K) (i : I) :
    iter r v ((!first i) :: List.replicate (count i) (first i)) (slot i) = observed r v i := by
  fin_cases i <;>
    simp only [iter,observed,word,first,count,slot,List.replicate,actHalf] <;>
    norm_num <;> ring

theorem pathPairs (i : I) :
    (path i).reverse = pairs ((!first i) :: List.replicate (count i) (first i)) := by
  simp [path,pairs]

theorem matchAt {R : ℕ} {x : F} (hR : 26 ≤ R) (p : 0 < cap R x) : MatchAt R x := by
  intro r n hn i
  have facts := pathFacts i
  have c : (path i).length = count i+1 := by simp [path]
  rw [c] at facts
  obtain ⟨S,close,val⟩ := (follow hR p.le (least R x).2 r n hn
    ((!first i) :: List.replicate (count i) (first i)) (by simp; omega)
    (n-(count i+1)) (by simp; omega)).2.2
  simp only [List.length_cons,List.length_replicate] at close val
  have v := val (slot i) (by omega) (by omega)
  rw [iterObserved] at v
  rw [reading,c,pathPairs,show n+1-(count i+1) = n-(count i+1)+1 by omega,← v,norm_sub_rev]
  apply lt_of_le_of_lt (Bit.Qdiff _ _ (mul_nonneg (dypos 10).le p.le) _
    (fun k hk => close k (by omega)))
  norm_num [dy]
  linarith

theorem estimate {R : ℕ} (hR : 26 ≤ R) : JetEstimate R := fun _ _ _ bad =>
  matchAt hR ((norm_nonneg _).trans_lt (sharp bad))
end
end Jet
