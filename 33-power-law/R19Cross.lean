import R18Rate
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six FixedTrial R18 Filter
open scoped Topology
namespace Sprint
noncomputable section
set_option maxRecDepth 4096
set_option maxHeartbeats 2000000
def Jump (J : ℕ) := ∀ (u : Address) (d : Digit), val (u++[d]) ≤ val u + J

theorem peakRadius (u : Address) (n : ℕ) (hn : 1 ≤ n) (h : val u ≤ n*n+n)
    (i : Grid) (e : ‖X u i‖ = dy (val u)) : rad i ≤ 6*n+3 := by
  have t : Tail (X u) (val u) (6*n) := by
    intro k
    by_cases g : 6*n+3 ≤ rad k
    · exact penBound u k _ (R18.cutoff k _ _ hn h g)
    rw [show rad k-3-6*n=0 by omega,Nat.add_zero]
    exact (coord _ _).trans (value _).le
  by_contra! a
  exact (strictDy _).not_ge (e.symm.le.trans ((t i).trans (down (by omega))))

theorem saveAt (u : Address) (n m : ℕ) (hn : 1 ≤ n) (h : val u ≤ n*n+n)
    (cost : val u + 6*n+9 ≤ m) : saving * mass u ≤ part (safe m Page.blank) u := by
  obtain ⟨a,t⟩ := chooseTop 26 (X u)
  obtain ⟨i,e,_⟩ := peak u
  have b := peakRadius u n hn h i e
  unfold part mass prob
  rw [restartFloor,mul_comm saving]
  apply mul_le_mul_of_nonneg_left (floorAt t m _) ENNReal.toReal_nonneg
  have z := shell (X u) a t i
  rw [e] at z
  apply le_of_mul_le_mul_left _ (show (0:ℝ)<2^rad i by positivity)
  apply le_trans _ z
  apply le_trans (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
    (down (show val u + (rad i + 6) ≤ m by omega)) (by norm_num : (0:ℝ) ≤ 64))
    (by positivity : (0:ℝ) ≤ 2^rad i))
  unfold dy
  rw [pow_add,pow_add,one_div,inv_pow]
  simp only [inv_pow]
  exact le_of_eq (by field_simp; ring)

theorem sharpDepth (u : Address) : val u ≤ u.length*u.length+u.length := by
  by_contra! g
  apply depthTest u
  rw [value]; exact down (by omega)

theorem sharpPot (u : Address) (hu : 1 ≤ u.length) : pot u ≤ 6*u.length := by
  apply smallPot
  intro k
  by_cases g : 6*u.length+3 ≤ rad k
  · exact penBound u k _ (R18.cutoff k _ _ hu (sharpDepth u) g)
  rw [show rad k-3-6*u.length=0 by omega,Nat.add_zero]
  exact (coord _ _).trans (value _).le

theorem finiteCross {J : ℕ} (hj : Jump J) (k n m : ℕ) (hn : 1 ≤ n)
    (hv : k+J ≤ n*n+n) (hm : k+J+6*n+9 ≤ m)
    (t : ℕ) (u : Address) (hu : val u ≤ k+J) :
    part (B m) u + saving * part (covered k (u.length+t)) u ≤ part (B k) u := by
  induction t generalizing u
  all_goals
      by_cases a : k < val u
      · have w : white k u := (whiteExact Formal.origin k u).mpr
          ((value u).le.trans (down a))
        have sub : cyl u ⊆ B k := (digitCell u k w).trans (below _ _)
        have l := saveAt u n m hn (hu.trans hv) (by omega)
        have z : part (B m) u + part (safe m Page.blank) u ≤ part (B k) u := by
          have d := (shield m).symm.mono (Set.inter_subset_left (t:=cyl u)) (Set.inter_subset_left (t:=cyl u))
          unfold part prob
          rw [← ENNReal.toReal_add (paired.fin _) (paired.fin _),← measure_union d
            ((FloorBound.measurable _ _).inter (cylM _))]
          apply mono
          exact Set.union_subset (fun _ h => ⟨sub h.2,h.2⟩) (fun _ h => ⟨sub h.2,h.2⟩)
        exact (add_le_add_right ((mul_le_mul_of_nonneg_left (mono Set.inter_subset_right)
          savingPos.le).trans l) _).trans z
  ·
      have nw : ¬white k u := by
        intro h
        have b := (whiteExact Formal.origin k u).mp h
        rw [← show X u = walk Page.blank u from rfl,value] at b
        exact (strictDy k).not_ge ((down (by omega : val u ≤ k)).trans b)
      rw [Nat.add_zero,show part (covered k u.length) u = 0 by simp [part,prob,noCover u k nw],
        mul_zero,add_zero]
      apply mono
      exact fun _ h => ⟨(show B m ⊆ B k by rw [Formal.events,Formal.events]; exact Page.decreasing (by omega)) h.1,h.2⟩
  ·   rename_i t ih
      rw [refineSum _ (measurableB m) u 1, refineSum _ (measCover _ _) u 1,
        refineSum _ (measurableB k) u 1,Finset.mul_sum,← Finset.sum_add_distrib]
      apply Finset.sum_le_sum
      intro w _
      have b : val (u ++ List.ofFn w) ≤ k + J := by
        have eq : List.ofFn w = [w 0] := by simp
        rw [eq]; exact (hj _ _).trans (Nat.add_le_add_right (by omega) _)
      have q := ih _ b
      rwa [List.length_append,List.length_ofFn,show u.length+1+t=u.length+t.succ by omega] at q

theorem cross {J : ℕ} (hj : Jump J) (k n m : ℕ) (hn : 1 ≤ n)
    (hv : k+J ≤ n*n+n) (hm : k+J+6*n+9 ≤ m) :
    prob (B m) ≤ (1-saving) * prob (B k) := by
  have l : Tendsto (fun t => prob (covered k t)) atTop (𝓝 (prob (B k))) := by
    have a := tendsto_measure_iUnion_atTop (μ:=law) (more k)
    rw [← totalSet] at a
    exact (ENNReal.tendsto_toReal (paired.fin _)).comp a
  have b : prob (B m) + saving * prob (B k) ≤ prob (B k) := by
    apply le_of_tendsto (tendsto_const_nhds.add (l.const_mul saving))
    filter_upwards with t
    simpa [part,emptyCell] using finiteCross hj k n m hn hv hm t [] (by rw [initialVal]; omega)
  linarith

def level (J r : ℕ) := ((J+20)*r)^2

theorem geom {J : ℕ} (hj : Jump J) (r : ℕ) :
    prob (B (level J r)) ≤ (1-saving)^r := by
  induction r with
  | zero =>
    rw [pow_zero]
    exact (mono (Set.subset_univ _)).trans (by simp [prob,paired.one])
  | succ r ih =>
    rw [pow_succ']
    apply le_trans _ (mul_le_mul_of_nonneg_left ih (sub_nonneg.mpr savingLe))
    apply cross hj _ ((J+20)*(r+1)) _ (by nlinarith) <;> unfold level <;> ring_nf <;> omega

theorem stretch {J : ℕ} (hj : Jump J) (k : ℕ) :
    (volume (Share.region k)).toReal ≤
      Real.exp saving * Real.exp (-(saving / ((J:ℝ)+20)) * Real.sqrt k) := by
  let r := ⌊Real.sqrt k / ((J:ℝ)+20)⌋₊
  have a : (r:ℝ) ≤ Real.sqrt k / ((J:ℝ)+20) := Nat.floor_le (by positivity)
  have b : Real.sqrt k / ((J:ℝ)+20) < r + 1 := Nat.lt_floor_add_one _
  have lo : level J r ≤ k := by
    have t := (le_div_iff₀ (by positivity : (0:ℝ)<J+20)).mp a
    rw [mul_comm] at t
    have z := pow_le_pow_left₀ (by positivity) t 2
    rw [Real.sq_sqrt (by positivity)] at z
    unfold level
    exact_mod_cast z
  rw [Share.areaLaw]
  have z : prob (B k) ≤ prob (B (level J r)) := by
    apply mono; rw [Formal.events,Formal.events]; exact Page.decreasing (by omega)
  apply (z.trans (geom hj r)).trans
  have h : 1-saving ≤ Real.exp (-saving) := by linarith [Real.add_one_le_exp (-saving)]
  apply (pow_le_pow_left₀ (sub_nonneg.mpr savingLe) h r).trans
  rw [← Real.exp_natCast_mul,← Real.exp_add,Real.exp_le_exp]
  have c := mul_le_mul_of_nonneg_left b.le savingPos.le
  rw [show -(saving / ((J:ℝ)+20)) * Real.sqrt k = -(saving * (Real.sqrt k / ((J:ℝ)+20))) by ring]
  linarith

theorem cor820 {J : ℕ} (hj : Jump J) : ∃ C α : ℝ, 0 < C ∧ 0 < α ∧
    ∀ k : ℕ, 1 ≤ k → (volume (Share.region k)).toReal ≤ C * Real.exp (-α * Real.sqrt k) :=
  ⟨_,_,Real.exp_pos _,div_pos savingPos (by positivity),fun k _ => stretch hj k⟩
#print axioms Sprint.cor820

theorem thm818 : ∃ C δ : ℝ, 0 < C ∧ 0 < δ ∧ ∀ k : ℕ, 1 ≤ k →
    (volume (Share.region k)).toReal ≤ C * (k:ℝ)^(-δ) := by
  have fp := FixedTrial.factorPos
  let δ := FixedTrial.delta
  have p : 0 < δ := FixedTrial.deltaPos
  refine ⟨factor⁻¹ * (17:ℝ)^δ,δ,by positivity,p,?_⟩
  intro k hk
  have a : (0:ℝ) < k := by exact_mod_cast hk
  have eq : factor⁻¹ * (17:ℝ)^δ * (k:ℝ)^(-δ) = factor⁻¹ * ((k:ℝ)/17)^(-δ) := by
    rw [Real.div_rpow a.le (by norm_num),Real.rpow_neg (by norm_num : (0:ℝ) ≤ 17),div_inv_eq_mul]
    ring
  rw [eq]
  by_cases h : 17 ≤ k
  · exact polynomial k h
  rw [Share.areaLaw]
  have z : prob (B k) ≤ 1 := (mono (Set.subset_univ _)).trans (by simp [prob,paired.one])
  apply z.trans
  apply one_le_mul_of_one_le_of_one_le (one_le_inv₀ fp |>.mpr rangeFactor.2.le)
  rw [Real.rpow_neg (by positivity : 0 ≤ (k:ℝ)/17)]
  exact (one_le_inv₀ (by positivity)).mpr
    (Real.rpow_le_one (by positivity) (by rw [div_le_one (by norm_num)]; exact_mod_cast le_of_not_ge h) p.le)
#print axioms Sprint.thm818
