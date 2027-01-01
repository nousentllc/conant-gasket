import Trajectory
open Six Reach
namespace Line
noncomputable section

theorem recovery (r : Bool) (u : State) (hz : ∀ i < 2, u.s i = 0)
    (b : ℝ) (hb : 0 ≤ b) (h : ∀ e : Bool, ∀ n : ℕ, 1 ≤ n → n ≤ 3 →
      supB (result r e n u).s b) (M : ℝ) (hs : supB u.s M)
    (least : ∀ D, supB u.s D → ‖u.a‖ ≤ D → ‖u.b‖ ≤ D → M ≤ D) :
    M ≤ 2*b := by
  let g := force r false u.a u.b
  let l := force r true 0 (-u.b/2)
  apply sixLower r (pack u) u.s g l M b hb hs hz
  · intro i hi
    simp [pack,hi]
  · intro i
    rw [← observe r u hz i]
    exact h _ _ (by fin_cases i <;> decide) (by fin_cases i <;> decide) _
  · exact forceBound _ _ _ _
  · intro i
    change ‖l i‖ ≤ 4 * mag u.a u.b
    apply (forceBound _ _ _ _ _).trans
    have hh : mag 0 (-u.b/2) ≤ 2 * mag u.a u.b := by
      unfold mag
      rw [norm_zero,norm_div,norm_neg,normTwo]
      apply max_le <;> linarith [le_max_right ‖u.a‖ ‖u.b‖,norm_nonneg u.b]
    linarith
  · exact h false 1 le_rfl (by decide)
  · exact least

theorem injective (r : Bool) (u : State) (hz : ∀ i < 2, u.s i = 0)
    (h : ∀ e : Bool, ∀ n : ℕ, 1 ≤ n → n ≤ 3 → (result r e n u).s = 0)
    (bounded : ∃ B, supB u.s B) : u.s = 0 ∧ u.a = 0 ∧ u.b = 0 := by
  let A := Set.range (fun k => ‖u.s k‖) ∪ {‖u.a‖, ‖u.b‖}
  obtain ⟨B,hB⟩ := bounded
  have ba : BddAbove A := by
    refine ⟨max B (mag u.a u.b), ?_⟩
    rintro t (⟨k,rfl⟩|h')
    · exact (hB k).trans (le_max_left _ _)
    · rcases h' with h'|h'
      · rw [h']; exact (le_max_left _ _).trans (le_max_right _ _)
      · change t = ‖u.b‖ at h'
        rw [h']; exact (le_max_right _ _).trans (le_max_right _ _)
  have sm : supB u.s (sSup A) := fun i => le_csSup ba (Or.inl ⟨i,rfl⟩)
  have z := recovery r u hz 0 le_rfl (fun e n a b i => by simp [h e n a b]) _ sm
    (fun D s a b => csSup_le (show A.Nonempty from ⟨_,Or.inl ⟨0,rfl⟩⟩)
      (by rintro t (⟨k,rfl⟩|h'); exact s k; simp only [Set.mem_insert_iff,
        Set.mem_singleton_iff] at h'; rcases h' with rfl|rfl <;> assumption))
  rw [mul_zero] at z
  have kill (x : K) (hx : ‖x‖ ∈ A) : x=0 :=
    norm_le_zero_iff.mp ((le_csSup ba hx).trans z)
  exact ⟨funext fun i => kill _ (Or.inl ⟨i,rfl⟩),kill _ (Or.inr (by simp)),
    kill _ (Or.inr (by simp))⟩
end
end Line
