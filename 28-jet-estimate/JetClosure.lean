import JetPath
import Route
open Reach ReachBudget Six Escape Mult Fast
namespace Jet
noncomputable section
set_option maxHeartbeats 800000

open Page

-- This bound has no orbit, top, heavy, or positivity assumptions.
theorem estimate {R : ℕ} (hR : 26 ≤ R) (x : F) (r : Bool) (n : ℕ)
    (hn : R ≤ n) (i : I) :
    ‖observed r (vecAt R x r n) i - reading R x r n i‖ ≤ cap R x / 1024 := by
  have len := (pathFacts i).2.1
  have slotB := (pathFacts i).2.2
  have eq : n - (path i).length + (path i).reverse.length = n := by
    rw [List.length_reverse]; omega
  have t := evolve hR x r (path i).reverse (aligned i) (by simpa)
    (n-(path i).length) (by rwa [eq])
  dsimp only at t
  rw [eq] at t
  obtain ⟨_,_,u,fit,cl⟩ := t
  rw [reading,show n+1-(path i).length = n-(path i).length+1 by omega,
    ← pathRead,← fit (slot i) (by rw [List.length_reverse]; omega),norm_sub_rev]
  apply Bit.Qdiff _ _ (div_nonneg (least R x).1 (by norm_num))
  intro j hj
  apply cl
  rw [List.length_reverse]; omega

theorem matchPositive {R : ℕ} (hR : 26 ≤ R) {x : F} (p : 0 < cap R x) :
    MatchAt R x := by
  intro r n hn i
  exact (estimate hR x r n hn i).trans_lt (by linarith)

theorem fullError {R : ℕ} (hR : 26 ≤ R) {x : F} {a : Grid} (top : topAt R x a)
    (bad : ¬light R x ‖x a‖) (r : Bool) (n : ℕ) (hn : R ≤ n) (i : I) :
    ‖observed r (vecAt R x r n) i -
      Q (slice r (walk x (path i)) (n+1-(path i).length)) ((slot i).val+2)‖ ≤ cap R x / 16 := by
  have p := (norm_nonneg _).trans_lt (sharp bad)
  obtain ⟨kill,len,k⟩ := pathFacts i
  apply combine _ (reading R x r n i) _ _
  · exact (estimate hR x r n hn i).trans (by linarith)
  rw [norm_sub_rev]
  exact trackedQ (by omega) p.le (least R x).2 (fun j hj => (top.2 j hj).trans (sharp bad).le)
    r _ kill _ _ (by omega) (by omega) len (by unfold edge; cases r <;> simp <;> omega)

theorem heavy {R : ℕ} (hR : 26 ≤ R) {x : F} {a : Grid} (top : topAt R x a)
    (bad : ¬light R x ‖x a‖) : SignalAt R x :=
  fromJets hR top bad (matchPositive hR ((norm_nonneg _).trans_lt (sharp bad)))

theorem uniform {R : ℕ} (hR : 26 ≤ R) : JetEstimate R := by
  intro v a _ bad
  exact matchPositive hR ((norm_nonneg _).trans_lt (sharp bad))

theorem radius26 : JetEstimate 26 := uniform le_rfl

theorem signals26 : Signals 26 := fun _ _ t b => heavy le_rfl t b

theorem decay : Formal.Decay :=
  Formal.viaSignal (jetReduction ⟨26,le_rfl,radius26⟩)

open MeasureTheory Filter
open scoped Topology

theorem addressLimit : law (⋂ k, Ink.B k) = 0 ∧
    Tendsto (law ∘ Ink.B) atTop (𝓝 0) := decay
end
end Jet
