import Restart
open Reach Escape Mult Six MeasureTheory Filter
open scoped Topology ENNReal
namespace Page
noncomputable section
def shift (w : Addr) : Addr := fun n => w (n+1)
def headIs (d : Digit) := {w : Addr | w 0 = d}
theorem shiftM : Measurable shift := Measurable.of_eval (fun _ => measurable_pi_apply _)

theorem splitPre (w : Addr) (t : ℕ) : pre w (t+1) = w 0 :: pre (shift w) t := by
  rw [pre,List.ofFn_succ]
  rfl
theorem cellEq (u : Address) (w : Addr) : w ∈ cyl u ↔ pre w u.length = u := by
  change cut u.length w = u.get ↔ List.ofFn (cut u.length w) = u
  constructor
  · intro h
    rw [h,List.ofFn_get]
  · intro h
    funext i
    have hi : i.val < (List.ofFn (cut u.length w)).length := by simp
    have H := congrArg (fun l : Address => l[i.val]?) h
    rw [List.getElem?_eq_getElem hi, List.getElem?_eq_getElem i.isLt,List.getElem_ofFn] at H
    exact Option.some.inj H

theorem consCell (d : Digit) (u : Address) :
    cyl (d::u) = shift ⁻¹' cyl u ∩ headIs d := by
  ext w
  rw [cellEq,Set.mem_inter_iff,Set.mem_preimage,cellEq,List.length_cons,splitPre]
  simp [headIs,and_comm]

theorem staysShift (x : F) (w : Addr) : w ∈ stays x ↔
    shift w ∈ stays (op (w 0).1 (w 0).2 x) := by
  constructor
  · rintro ⟨δ,hp,h⟩
    refine ⟨δ,hp,fun t => ?_⟩
    have ht := h (t+1)
    rw [splitPre,walk] at ht
    exact ht
  · rintro ⟨δ,hp,h⟩
    refine ⟨δ,hp,fun t => ?_⟩
    apply le_trans _ (less w x (Nat.le_succ t))
    rw [splitPre,walk]
    exact h t

theorem consStay (d : Digit) (u : Address) (x : F) :
    stays x ∩ cyl (d::u) = shift ⁻¹' (stays (op d.1 d.2 x) ∩ cyl u) ∩ headIs d := by
  rw [consCell]
  ext w
  simp only [Set.mem_inter_iff,Set.mem_preimage,headIs,Set.mem_ofPred_eq]
  by_cases h : w 0=d
  · rw [staysShift,h]; simp
  · simp [h]

theorem emptyCell : cyl [] = Set.univ := by
  ext w
  rw [cellEq]
  simp [pre]

theorem fairFromPieces (μ : Measure Addr) (one : μ Set.univ = 1)
    (H : ∀ d u, 4 * (μ (shift ⁻¹' cyl u ∩ headIs d)).toReal = (μ (cyl u)).toReal)
    (G : ∀ d x u, 4 * (μ (shift ⁻¹' (stays x ∩ cyl u) ∩ headIs d)).toReal =
      (μ (stays x ∩ cyl u)).toReal) :
    Fair μ := by
  have mass (u : Address) : (4:ℝ)^u.length * (μ (cyl u)).toReal = 1 := by
    induction u with
    | nil => simp [emptyCell,one]
    | cons d u ih =>
      rw [List.length_cons,consCell,pow_succ,mul_assoc,H,ih]
  refine ⟨one,mass,?_⟩
  intro x u
  induction u generalizing x with
  | nil => simp [emptyCell,one,walk]
  | cons d u ih =>
    rw [consStay,consCell,walk]
    apply mul_left_cancel₀ (by norm_num : (4:ℝ) ≠ 0)
    rw [G,← mul_assoc,H,ih]
end
end Page
