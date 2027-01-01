import R19Details
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six FixedTrial R18
namespace Sprint
noncomputable section
set_option maxHeartbeats 1600000
set_option maxRecDepth 4096

def active (m : ℕ) (u : Address) :=
  val u ≤ m ∧ (pot u ≠ 0 ∨ ‖charge (X u)‖ ≤ dy (val u+1))
open Classical in
def elapsed (m : ℕ) : Address → Address → ℕ
| _,[] => 0
| u,d::w => if active m u then elapsed m (u++[d]) w + 1 else 0

def total (m t : ℕ) (u : Address) : ℝ :=
  ∑ w : Word t, (elapsed m u (List.ofFn w) : ℝ) * mass (u++List.ofFn w)

theorem totalPos (m t : ℕ) (u : Address) : 0 ≤ total m t u :=
  Finset.sum_nonneg fun _ _ => mul_nonneg (by positivity) (positiveProb _)

theorem nextDigit (g : Address → ℝ) (n : ℕ) :
    (∑ w : Word (n+1), g (List.ofFn w)) =
    ∑ d : Digit, ∑ w : Word n, g (d::List.ofFn w) := by
  rw [← (Fin.consEquiv (fun _ : Fin (n+1) => Digit)).sum_comp,
    Fintype.sum_prod_type]
  apply Finset.sum_congr rfl; intro i _
  apply Finset.sum_congr rfl; intro w _
  rw [List.ofFn_succ]
  simp [Fin.consEquiv]

theorem splitMass (u : Address) : (∑ d : Digit, mass (u++[d])) = mass u := by
  have h := nextDigit (fun w => mass (u++w)) 0
  simpa using h.symm.trans (massSum u 1).symm

theorem recurse (m t : ℕ) (u : Address) [Decidable (active m u)] :
    total m (t+1) u = if active m u then mass u + ∑ d : Digit, total m t (u++[d]) else 0 := by
  rw [total,nextDigit (fun w => (elapsed m u w : ℝ) * mass (u++w))]
  split
  · rename_i a
    simp only [elapsed,ite_eq_left a,Nat.cast_add,Nat.cast_one,add_mul,one_mul,Finset.sum_add_distrib]
    rw [add_comm]
    congr 1
    · rw [← splitMass u]
      apply Finset.sum_congr rfl
      intro d _
      simpa using (massSum (u++[d]) t).symm
    · simp [total]
  · rename_i a; simp [elapsed,a]

theorem expand (m t l : ℕ) (u : Address) :
    total m t u ≤ l * mass u + ∑ w : Word l, total m (t-l) (u++List.ofFn w) := by
  classical
  induction l generalizing t u with
  | zero => simp
  | succ l ih =>
    have z : total m t u ≤ mass u + ∑ d : Digit, total m (t-1) (u++[d]) := by
      have b := add_nonneg (show 0 ≤ mass u from positiveProb _)
        (Finset.sum_nonneg (s:=Finset.univ) (fun (d : Digit) _ => totalPos m (t-1) (u++[d])))
      cases t with
      | zero => simpa [total,elapsed] using b
      | succ t =>
        rw [recurse]
        split
        · exact le_rfl
        · exact b
    apply z.trans
    apply (add_le_add_right (Finset.sum_le_sum (fun d _ => ih (t-1) (u++[d]))) (mass u)).trans
    rw [Finset.sum_add_distrib,← Finset.mul_sum,splitMass,
      nextDigit (fun w => total m (t-(l+1)) (u++w)),Nat.cast_succ,add_mul,one_mul]
    simp only [Nat.sub_sub,Nat.add_comm 1 l,List.append_assoc,List.singleton_append]
    exact le_of_eq (by ring)

def credit (m : ℕ) (u : Address) :=
  if val u ≤ m then pot u + 524289*(m+1-val u) else 0

theorem payEight (m : ℕ) (u : Address) (a : active m u) (h : pot u = 0) :
    8 * mass u + (∑ w : Word 8, (credit m (u++List.ofFn w) : ℝ) * mass (u++List.ofFn w))
      ≤ (credit m u : ℝ) * mass u := by
  let w : Word 8 := kill.get
  let v := fun i : Word 8 => u ++ List.ofFn i
  have hi : val u < val (v w) := by
    change val u < val (u++List.ofFn kill.get); rw [List.ofFn_get]; exact force u h (a.2.resolve_left (by simp [h]))
  have b := a.1
  have pr : (1/65536) * mass u ≤ mass (v w) := by
    rw [show (1/65536:ℝ) = chance 8 by norm_num [chance]]
    exact digitPrice u (List.ofFn w) 8 (by rw [List.length_ofFn])
  have aux : (∑ i : Word 8, ((credit m (v i) : ℝ)*mass (v i) +
      (if i = w then 524288 * mass (v w) else 0))) ≤ ∑ i : Word 8, (credit m u : ℝ)*mass (v i) := by
    apply Finset.sum_le_sum
    intro i _
    have e := FixedTrial.extend localData u (List.ofFn i)
    change val u ≤ val (v i) ∧ pot (v i) ≤ _ + (val (v i)-val u) at e
    split
    · subst i
      rw [← add_mul]
      apply mul_le_mul_of_nonneg_right _ (positiveProb _)
      exact_mod_cast (show credit m (v w)+524288 ≤ credit m u by unfold credit; split_ifs <;> omega)
    · rw [add_zero]
      apply mul_le_mul_of_nonneg_right _ (positiveProb _)
      exact_mod_cast (show credit m (v i) ≤ credit m u by unfold credit; split_ifs <;> omega)
  rw [Finset.sum_add_distrib,Finset.sum_ite_eq',ite_eq_left (Finset.mem_univ _),← Finset.mul_sum,
    show (∑ i : Word 8, mass (v i)) = mass u from (massSum u 8).symm] at aux
  rw [add_comm]
  exact (add_le_add_right (by linarith only [pr] : 8*mass u ≤ 524288*mass (v w)) _).trans aux

theorem stopped (m t : ℕ) (u : Address) : total m t u ≤ (credit m u : ℝ)*mass u := by
  classical
  induction t using Nat.strong_induction_on generalizing u with
  | ind t ih =>
    have nn : 0 ≤ (credit m u : ℝ)*mass u := mul_nonneg (by positivity) (positiveProb _)
    cases t with
    | zero => simpa [total,elapsed] using nn
    | succ t =>
      by_cases a : active m u
      · by_cases s : pot u = 0
        · apply (expand m (t+1) 8 u).trans
          apply le_trans _ (payEight m u a s)
          rw [Nat.cast_ofNat]
          exact add_le_add_right (Finset.sum_le_sum (fun w _ => ih _ (by omega) _)) _
        rw [recurse,ite_eq_left a]
        have z : (∑ d : Digit, (total m t (u++[d]) + mass (u++[d]))) ≤
            ∑ d : Digit, (credit m u : ℝ)*mass (u++[d]) := by
          apply Finset.sum_le_sum
          intro d _
          apply (add_le_add_left (ih t (by omega) (u++[d])) _).trans
          rw [← add_one_mul]
          apply mul_le_mul_of_nonneg_right _ (positiveProb _)
          have q := R18.drift u d
          have b := a.1
          exact_mod_cast (show credit m (u++[d])+1 ≤ credit m u by unfold credit; split_ifs <;> omega)
        rw [Finset.sum_add_distrib,splitMass,← Finset.mul_sum,splitMass,add_comm] at z
        exact z
      · rw [recurse,ite_eq_right a]; exact nn

theorem expectedTime (t : ℕ) (u : Address) (h : 1 ≤ u.length) :
    total (val u + 6*u.length + 9) t u ≤ (8388630:ℝ)*u.length*mass u := by
  apply (stopped _ _ _).trans
  apply mul_le_mul_of_nonneg_right _ (positiveProb _)
  have e := sharpPot u h
  exact_mod_cast (show credit (val u + 6*u.length + 9) u ≤ 8388630*u.length by
    unfold credit; split <;> omega)
#print axioms Sprint.expectedTime

theorem notStopped (k m : ℕ) (mk : m ≤ k) (u w : Address)
    (e : Live (B k) (u++w)) (f : Live (safe m Page.blank) (u++w)) :
    elapsed m u w = w.length := by
  induction w generalizing u with
  | nil => rfl
  | cons d w ih =>
    have a : active m u := by
      obtain ⟨b,t,r⟩ := f
      have p := t u.length
      rw [(cellEq _ _).mp (nestedCylinder _ _ r),← show X u = walk Page.blank u from rfl,value] at p
      have z : val u ≤ m := by
        by_contra! g
        exact (strictDy m).not_ge (p.trans (down g))
      refine ⟨z,or_iff_not_imp_left.mpr ?_⟩
      intro s
      have l : Live (B k) u := by
        obtain ⟨x,y,c⟩ := e
        exact ⟨x,y,nestedCylinder _ _ c⟩
      obtain ⟨v,hv⟩ := R18.escape u k (not_not.mp s) (z.trans mk) l
      by_contra odd
      exact hv.ne (lock u (not_not.mp s) odd (List.ofFn v)).1.symm
    rw [elapsed,ite_eq_left a,ih _ (by simpa using e) (by simpa using f),List.length_cons]

theorem markov (k m t : ℕ) (mk : m ≤ k) (u : Address) (D : ℝ) (d : 0 ≤ D)
    (base : ∀ v : Address, v.length = u.length + t → part (B k) v ≤ D * mass v) :
    (t:ℝ)*(part (B k) u + D*part (safe m Page.blank) u) ≤
      (t:ℝ)*(D*mass u) + D*total m t u := by
  rw [refineSum _ (measurableB k) u t,refineSum _ (FloorBound.measurable _ _) u t,
    massSum u t,total,Finset.mul_sum,← Finset.sum_add_distrib,Finset.mul_sum,
    Finset.mul_sum,Finset.mul_sum,Finset.mul_sum,← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro w _
  have a := base (u++List.ofFn w) (by simp)
  have b : part (safe m Page.blank) (u++List.ofFn w) ≤ mass (u++List.ofFn w) :=
    mono Set.inter_subset_right
  have g := mul_le_mul_of_nonneg_left b d
  have nt : 0 ≤ (t:ℝ) := by positivity
  have z := mul_nonneg d (mul_nonneg (Nat.cast_nonneg (α:=ℝ) (elapsed m u (List.ofFn w)))
    (show 0 ≤ mass (u++List.ofFn w) from positiveProb _))
  by_cases e : Live (B k) (u++List.ofFn w)
  · by_cases f : Live (safe m Page.blank) (u++List.ofFn w)
    · rw [notStopped k m mk _ _ e f,List.length_ofFn]
      linarith only [mul_le_mul_of_nonneg_left (add_le_add a g) nt]
    have zero : part (safe m Page.blank) (u++List.ofFn w) = 0 := by
      simp [part,prob,Set.not_nonempty_iff_eq_empty.mp f]
    rw [zero,mul_zero,add_zero]
    exact (mul_le_mul_of_nonneg_left a nt).trans (le_add_of_nonneg_right z)
  have zero : part (B k) (u++List.ofFn w) = 0 := by
    simp [part,prob,Set.not_nonempty_iff_eq_empty.mp e]
  rw [zero,zero_add]
  exact (mul_le_mul_of_nonneg_left g nt).trans (le_add_of_nonneg_right z)

def span : ℕ := 2*8388630*5*4^64
theorem stopEpoch (k : ℕ) (u : Address) (h : 1 ≤ u.length) (hk : 17*u.length^2 ≤ k)
    (D : ℝ) (d : 0 ≤ D)
    (base : ∀ v : Address, v.length = u.length + span*u.length → part (B k) v ≤ D * mass v) :
    part (B k) u ≤ factor*D*mass u := by
  let m := val u + 6*u.length + 9
  have mk : m ≤ k := by unfold m; nlinarith [sharpDepth u]
  have s := saveAt u u.length m h (sharpDepth u) (by unfold m; omega)
  have z := markov k m _ mk u D d base
  have b := expectedTime (span*u.length) u h
  have p : 0 < ((span*u.length:ℕ):ℝ) := by exact_mod_cast (Nat.mul_pos (by decide : 0 < span) h)
  apply le_of_mul_le_mul_left _ p
  have j := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left s d) p.le
  have r := mul_le_mul_of_nonneg_left b d
  unfold m at *
  norm_num [factor,span,saving] at j z r ⊢
  linarith only [j,z,r]

theorem stopIter (k r : ℕ) (u : Address) (h : 1 ≤ u.length)
    (hk : 2*((1+span)^r*u.length)^2 ≤ k) : part (B k) u ≤ factor^r*mass u := by
  induction r generalizing u with
  | zero => rw [pow_zero,one_mul]; exact mono Set.inter_subset_right
  | succ r ih =>
    have e : 3*u.length ≤ (1+span)^(r+1)*u.length := by
      apply Nat.mul_le_mul_right
      rw [pow_succ, mul_comm]
      exact le_trans (by decide : 3 ≤ 1+span)
        (Nat.le_mul_of_pos_right _ (pow_pos (by omega : 0 < 1+span) _))
    have g := Nat.pow_le_pow_left e 2
    rw [pow_succ' factor]
    apply stopEpoch k u h (by nlinarith) _ (pow_nonneg rangeFactor.1 _)
    intro v hv
    apply ih v (by omega)
    rw [pow_succ (1+span) r,mul_assoc ((1+span)^r),add_mul 1 span,one_mul,← hv] at hk
    exact hk

theorem stopArea (k r : ℕ) (hk : 2*(1+span)^(2*r) ≤ k) :
    (volume (Share.region k)).toReal ≤ factor^r := by
  rw [Share.areaLaw]
  have z : part (B k) [] ≤ factor^r * mass [] := by
    rw [refineSum _ (measurableB k) [] 1,massSum [] 1,Finset.mul_sum]
    apply Finset.sum_le_sum
    intro w _
    apply stopIter _ _ _ (by simp)
    simpa [pow_mul,show 2*r=r*2 by omega] using hk
  simpa [part,mass,emptyCell,prob,paired.one] using z
#print axioms Sprint.stopArea

-- The paper indexes 2^K colours. Share.region k uses 2^(k+1) colours.
theorem paper818 : ∃ C δ : ℝ, 0 < C ∧ 0 < δ ∧ ∀ K : ℕ, 1 ≤ K →
    (volume (Share.region (K-1))).toReal ≤ C * (K:ℝ)^(-δ) := by
  obtain ⟨C,δ,p,q,b⟩ := thm818
  refine ⟨max 1 (C*2^δ),δ,by positivity,q,?_⟩
  intro K h
  by_cases z : K = 1
  · subst K
    rw [Share.areaLaw,Nat.cast_one,Real.one_rpow,mul_one]
    exact le_trans (mono (Set.subset_univ _)) (by simp [prob,paired.one])
  have a : 0 < (K:ℝ)/2 := by positivity
  have e : (K:ℝ)/2 ≤ ((K-1:ℕ):ℝ) := by
    rw [Nat.cast_sub h,Nat.cast_one]
    linarith [show (2:ℝ) ≤ K by exact_mod_cast (by omega : 2 ≤ K)]
  apply (b _ (by omega)).trans
  apply (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_nonpos a e (neg_nonpos.mpr q.le)) p.le).trans
  rw [Real.div_rpow (by positivity) (by norm_num),Real.rpow_neg (by norm_num : (0:ℝ) ≤ 2),div_inv_eq_mul,
    mul_comm _ ((2:ℝ)^δ),← mul_assoc]
  exact mul_le_mul_of_nonneg_right (le_max_right _ _) (by positivity)

theorem paper820 {J : ℕ} (hj : Jump J) : ∃ C α : ℝ, 0 < C ∧ 0 < α ∧
    ∀ K : ℕ, 1 ≤ K → (volume (Share.region (K-1))).toReal ≤ C * Real.exp (-α * Real.sqrt K) := by
  let α := saving / ((J:ℝ)+20)
  have p : 0 < α := div_pos savingPos (by positivity)
  refine ⟨Real.exp saving * Real.exp α,α,by positivity,p,?_⟩
  intro K h
  apply (stretch hj (K-1)).trans
  rw [mul_assoc]
  apply mul_le_mul_of_nonneg_left _ (Real.exp_pos _).le
  rw [← Real.exp_add,Real.exp_le_exp]
  have e : Real.sqrt K ≤ Real.sqrt ((K-1:ℕ):ℝ)+1 := by
    apply (Real.sqrt_le_iff).mpr
    refine ⟨by positivity,?_⟩
    have b := Real.sq_sqrt (show 0 ≤ ((K-1:ℕ):ℝ) by positivity)
    have d := Real.sqrt_nonneg ((K-1:ℕ):ℝ)
    rw [Nat.cast_sub h,Nat.cast_one] at b d ⊢
    nlinarith
  change -α * _ ≤ _
  linarith [mul_le_mul_of_nonneg_left e p.le]
#print axioms Sprint.paper818
#print axioms Sprint.paper820
