import Bridge
open Six Reach ReachBudget Escape Page MeasureTheory Filter
open scoped Topology
namespace Bit
noncomputable section

def accessible (N : ℕ) (x : F) := ∃ u : Address, u.length ≤ N ∧
    (qualifies 22 6 (walk x u) ∨ ∃ r t, visible r (walk x u) t)

theorem prefixMass {x : F} {u : Address} {N : ℕ} (hu : u.length ≤ N)
    {c : ℝ} (h : c ≤ (law (stays (walk x u))).toReal) :
    c / 4^N ≤ (law (stays x)).toReal := by
  have le := ENNReal.toReal_mono (paired.fin _) (measure_mono (μ:=law)
    (show stays x ∩ cyl u ⊆ stays x from Set.inter_subset_left))
  rw [paired.restart] at le
  apply le_trans _ le
  rw [div_le_iff₀ (by positivity)]
  calc
    c ≤ (law (stays (walk x u))).toReal := h
    _ = (law (cyl u)).toReal * (law (stays (walk x u))).toReal * 4^u.length := by
      rw [mul_comm _ ((4:ℝ)^u.length),← mul_assoc,paired.mass,one_mul]
    _ ≤ _ := mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num) hu)
      (mul_nonneg ENNReal.toReal_nonneg ENNReal.toReal_nonneg)

theorem priceFor (n r : ℕ) :
    ∃ c : ℝ, 0 < c ∧ ∀ x, qualifies n r x ∨ Hits n r (1/512) law x →
      c ≤ (law (stays x)).toReal := by
  have p := one_div_pos.mpr (budgetPos n r)
  refine ⟨(1/512)*(1/budget n r),by positivity,?_⟩
  intro x h
  rcases h with h|h
  · exact (mul_le_of_le_one_left p.le (by norm_num)).trans (cornerMass Cal.good paired n r x h)
  · exact restart Cal.good paired n r _ _ h

theorem saveAll :
    ∃ c : ℝ, 0 < c ∧ ∀ N x, accessible N x → c / 4^N ≤ (law (stays x)).toReal := by
  obtain ⟨c,hc,save⟩ := priceFor 22 6
  refine ⟨c,hc,?_⟩
  rintro N x ⟨u,hu,h⟩
  apply prefixMass hu
  apply save
  rcases h with h|⟨r,t,vis⟩
  · exact Or.inl h
  · exact Or.inr (exposedHits ⟨r,[],t,by decide,vis⟩)

-- Any positive-measure obstruction survives *all* bounded counterfactual prefixes.
theorem avoidAll : ∀ᵐ w ∂law, w ∈ lost → ∀ N, ∃ b, ∀ t ≥ b, ¬accessible N (orbit w t) := by
  obtain ⟨c,hc,save⟩ := saveAll
  have z := recurrentNull paired accessible (fun N => c/4^N)
    (fun _ => by positivity) (fun i _ => save i _)
  filter_upwards [measure_eq_zero_iff_ae_notMem.mp z] with w hw
  intro h N
  by_contra! bad
  exact hw ⟨h,N,bad⟩

def thin (x : F) :=
  (∀ i j, i ≤ 22 → j ≤ 22 → ‖x (i,j)‖ ≤ ‖x‖/64) ∧
  (∀ r n k, 22 < n → k ≤ n → 32*‖Q (slice r x n) k‖ ≤ ‖x‖)

theorem forcedThin {x : F} {N : ℕ} (h : ¬accessible N x)
    (u : Address) (hu : u.length ≤ N) : thin (walk x u) := by
  constructor
  · intro i j hi hj
    by_contra! H
    exact h ⟨u,hu,Or.inl ⟨i,j,hi,hj,by norm_num [dy];linarith,by
      linarith [norm_nonneg (walk x u)]⟩⟩
  · intro r n k hn hk
    by_contra! bad
    have pos : 0 < ‖walk x u‖ := by
      by_contra! z
      have W := qBound (slice r (walk x u) n) ‖walk x u‖ (fun i => coord _ _) k
      linarith [norm_nonneg (walk x u)]
    apply h
    refine ⟨u,hu,Or.inr ⟨r,n-22,22,k,by decide,le_rfl,by omega,pos,?_⟩⟩
    rw [Nat.add_sub_of_le hn.le]
    exact bad.le

theorem awayAxis {x : F} (h : thin x) (r : Bool) (n k : ℕ)
    (hn : 22 < n) (hk : k ≤ n) (low : 2 ≤ k) :
    ‖slice r x n k‖ ≤ ‖x‖/2 := by
  have small := h.2 r n k hn hk
  have rem := strip (u:=slice r x n) (M:=‖x‖) (fun _ => coord _ _) k
  have d : dy (tri k) ≤ 1/2 := by
    have E : dy (tri k) ≤ dy (tri 2) :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) (mono _ _ low)
    simpa [tri,dy] using E
  rw [Pi.sub_apply] at rem
  have bound : ‖slice r x n k - Q (slice r x n) k‖ ≤ ‖x‖/2 := by
    linarith [rem.trans (mul_le_mul_of_nonneg_right d (norm_nonneg x))]
  simpa using (Padic.nonarchimedean _ _).trans
    (max_le bound (show ‖Q (slice r x n) k‖ ≤ ‖x‖/2 by linarith [norm_nonneg x]))

theorem obstruction : ∀ᵐ w ∂law, w ∈ lost → ∀ N : ℕ, ∃ b : ℕ, ∀ t ≥ b,
    ∀ u : Address, u.length ≤ N → thin (walk (orbit w t) u) := by
  filter_upwards [avoidAll] with w h
  intro hw N
  obtain ⟨b,hb⟩ := h hw N
  exact ⟨b,fun t ht => forcedThin (hb t ht)⟩
-- A deterministic sufficient condition, with no probability or fitted constants.
def noDeepTrees := ∃ N : ℕ, ∀ v : Address, ∃ u : Address, u.length ≤ N ∧
    ¬thin (walk (walk blank v) u)

theorem treeDecay (origin : Ink.Origin) (trees : noDeepTrees) :
    Tendsto (law ∘ Ink.B) atTop (𝓝 0) := by
  obtain ⟨N,h⟩ := trees
  apply recurrentDecay origin
  filter_upwards [obstruction] with w hw
  intro l
  obtain ⟨b,hb⟩ := hw l N
  obtain ⟨u,hu,bad⟩ := h (pre w b)
  have out := hb b le_rfl u hu
  rw [wordState] at out
  exact (bad out).elim
end
end Bit
