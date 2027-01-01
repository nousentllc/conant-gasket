import Absolute
open Reach Escape Six Page Fast MeasureTheory Filter
open Page (pull)
open scoped ENNReal Topology
namespace FloorBound
noncomputable section

def safe (n : ℕ) (x : F) := {w : Addr | ∀ t, dy n ≤ ‖walk x (pre w t)‖}

theorem eqHold (x : F) (u : Address) (n : ℕ) :
    safe n x ∩ cyl u = hold x u n := by
  ext w
  simp only [safe,hold,level,Set.mem_inter_iff,Set.mem_iInter,Set.mem_ofPred_eq]
  exact ⟨fun h t => ⟨h.1 t,h.2⟩,fun h => ⟨fun t => (h t).1,(h 0).2⟩⟩

theorem measurable (x : F) (n : ℕ) : MeasurableSet (safe n x) := by
  rw [← Set.inter_univ (safe n x),← emptyCell,eqHold]
  apply MeasurableSet.iInter
  intro t
  obtain ⟨S,h⟩ := pieces x [] n t
  rw [h]
  exact MeasurableSet.biUnion S.countable_toSet (fun v _ => hm _ _)

theorem shifted (n : ℕ) (x : F) (w : Addr) : w ∈ safe n x ↔
    shift w ∈ safe n (op (w 0).1 (w 0).2 x) := by
  constructor
  · intro h t
    have ht := h (t+1)
    rw [splitPre,walk] at ht
    exact ht
  · intro h t
    apply le_trans _ (less w x (Nat.le_succ t))
    rw [splitPre,walk]
    exact h t

theorem headSafe (n : ℕ) (d : Digit) (u : Address) (x : F) :
    safe n x ∩ cyl (d::u) = pull d (safe n (op d.1 d.2 x) ∩ cyl u) := by
  rw [consCell]
  ext w
  simp only [Page.pull,Set.mem_inter_iff,Set.mem_preimage,headIs,Set.mem_ofPred_eq]
  by_cases h : w 0=d
  · rw [shifted,h]; simp
  · simp [h]

theorem stepLaw (d : Digit) (u : Address) : ratio law d (cyl u) := by
  rw [ratio,Page.pull,← consCell]
  apply mul_left_cancel₀ (by positivity : (4:ℝ)^u.length ≠ 0)
  rw [← mul_assoc,← pow_succ,← List.length_cons (a:=d),paired.mass,paired.mass]

theorem pullSafe (n : ℕ) (d : Digit) (u : Address) (x : F) :
    ratio law d (safe n x ∩ cyl u) := by
  rw [eqHold]
  have m (t : ℕ) : MeasurableSet (level x u n t) := by
    obtain ⟨S,h⟩ := pieces x u n t
    rw [h]
    exact MeasurableSet.biUnion S.countable_toSet (fun v _ => hm _ _)
  apply ratioLim d (level x u n) _ paired.fin
  · exact tendsto_measure_iInter_atTop (fun t => (m t).nullMeasurableSet)
      (down x u n) ⟨0,paired.fin _⟩
  · have mon : Antitone (pull d ∘ level x u n) :=
      fun _ _ h _ hh => ⟨down x u n h hh.1,hh.2⟩
    have eq : pull d (hold x u n) = ⋂ t, pull d (level x u n t) := by
      ext w
      simp only [hold,Page.pull,Set.mem_inter_iff,Set.mem_preimage,Set.mem_iInter]
      exact ⟨fun h t => ⟨h.1 t,h.2⟩,fun h => ⟨fun t => (h t).1,(h 0).2⟩⟩
    rw [eq]
    exact tendsto_measure_iInter_atTop (fun t => (pullM d (m t)).nullMeasurableSet)
      mon ⟨0,paired.fin _⟩
  · intro t
    obtain ⟨S,h⟩ := pieces x u n t
    rw [h]
    exact unionRatio law d paired.fin (stepLaw d) S

theorem restartFloor (n : ℕ) (x : F) (u : Address) :
    (law (safe n x ∩ cyl u)).toReal =
      (law (cyl u)).toReal * (law (safe n (walk x u))).toReal := by
  induction u generalizing x with
  | nil => simp [emptyCell,walk]
  | cons d u ih =>
    rw [headSafe,walk]
    apply mul_left_cancel₀ (by norm_num : (4:ℝ) ≠ 0)
    have a := pullSafe n d u (op d.1 d.2 x)
    have b := stepLaw d u
    unfold ratio at a b
    unfold Page.pull at b
    rw [a,← mul_assoc,consCell,b,ih]

theorem lengthCost (n m : ℕ) (x : F) :
    (∑ u ∈ groupW m, (law (safe n (walk x u))).toReal) ≤
    4^m * (law (safe n x)).toReal := by
  have len (u) (h : u ∈ groupW m) : List.length u = m := by
    obtain ⟨v,_,rfl⟩ := Finset.mem_image.mp h
    exact List.length_ofFn
  have hd : (↑(groupW m) : Set Address).PairwiseDisjoint (fun u => safe n x ∩ cyl u) := by
    intro a ha b hb ne
    apply Set.disjoint_left.mpr
    intro w h k
    have p := (cellEq a w).mp h.2
    have q := (cellEq b w).mp k.2
    rw [len a ha] at p
    rw [len b hb] at q
    exact ne (p.symm.trans q)
  have sub : (⋃ u ∈ groupW m, safe n x ∩ cyl u) ⊆ safe n x := by
    rw [← Set.inter_iUnion₂]
    exact Set.inter_subset_left
  have H := ENNReal.toReal_mono (paired.fin _) (measure_mono (μ:=law) sub)
  rw [measure_biUnion_finset hd (fun u _ => (measurable x n).inter (cylM u)),
    ENNReal.toReal_sum (fun _ _ => paired.fin _)] at H
  refine le_trans ?_ (mul_le_mul_of_nonneg_left H (by positivity : (0:ℝ) ≤ 4^m))
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro u hu
  have h := paired.mass u
  rw [len u hu] at h
  rw [restartFloor,← mul_assoc,h,one_mul]

theorem poolSafety (n m : ℕ) (x : F)
    (cover : ∀ v : Address, ∃ w : Address, (w.length=m ∨ w.length=m+1) ∧ dy n ≤ ‖walk (walk x w) v‖) :
    1 / (5 * 4^m) ≤ (law (safe n x)).toReal := by
  classical
  have sub : (Set.univ : Set Addr) ⊆ ⋃ u ∈ pool m, safe n (walk x u) := by
    intro w _
    by_contra bad
    let S := pool m
    have fail : ∀ u ∈ S, ∃ t, ‖walk (walk x u) (pre w t)‖ < dy n := by
      intro u hu
      by_contra! no
      exact bad (Set.mem_iUnion₂.mpr ⟨u,hu,no⟩)
    choose! t ht using fail
    obtain ⟨N,hN⟩ := (S.image t).bddAbove
    obtain ⟨u,len,hit⟩ := cover (pre w N)
    have hu : u ∈ S := Finset.mem_union.mpr (len.imp (belongs _ _) (belongs _ _))
    have H : t u ≤ N := hN (Finset.mem_image.mpr ⟨u,hu,rfl⟩)
    exact (not_lt_of_ge (less w (walk x u) H)) ((ht u hu).trans_le hit)
  have H := (measure_mono (μ:=law) sub).trans (measure_biUnion_finset_le _ _)
  have B := ENNReal.toReal_mono (ENNReal.sum_ne_top.mpr (fun _ _ => paired.fin _)) H
  rw [paired.one,ENNReal.toReal_one,ENNReal.toReal_sum (fun _ _ => paired.fin _)] at B
  rw [div_le_iff₀ (by positivity),mul_comm]
  refine B.trans ?_
  unfold pool
  refine le_trans ?_ ((add_le_add (lengthCost n m x) (lengthCost n (m+1) x)).trans ?_)
  · rw [← Finset.sum_union_inter]
    exact le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ => ENNReal.toReal_nonneg)
  rw [pow_succ]
  exact le_of_eq (by ring)
end
end FloorBound
