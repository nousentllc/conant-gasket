import Realize
import Dual
import Two
/-! Settling and reachability on the concrete sequential predecessor system.
One letter is a complete sweep. All theorems in this file have only size
or input hypotheses. No local identities are supplied by the caller. -/
namespace Gasket.Cyclic
open Settlement SeedProof
variable {n : Nat}

def canonical (n : Nat) : Projection n := ⟨Dual.project,Dual.linear,Dual.proj⟩

/-- Every pair of nonzero pure constants is connected. The same word
sends *all* pure constants back into that subspace. -/
theorem reachConstants (hn : 3 ≤ n) (x y : Vec n) (hx : x ≠ nilv) (hy : y ≠ nilv) :
    ∃ p : Word n, run Raw.sweep p (Raw.constants x) = Raw.constants y ∧
      ∀ u, ∃ v, run Raw.sweep p (Raw.constants u) = Raw.constants v :=
  route hn (gates (canonical n) hn) x y hx hy

theorem settlingReachability (hn : 2 ≤ n) :
    ∃ w : Word n, (∀ s, run Raw.sweep w s = nilv ∨ run Raw.sweep w s = Raw.corner n) ∧
      (∃ p, run Raw.sweep (p ++ w) (Raw.constants allv) = nilv) ∧
       ∃ p, run Raw.sweep (p ++ w) (Raw.constants allv) = Raw.corner n := by
  by_cases e : n = 2
  · subst n; exact Two.main
  · exact conclusion (canonical n) (by omega)

theorem preserves (w : Word n) : run Raw.sweep w (Raw.corner n) = Raw.corner n := by
  induction w with
  | nil => rfl
  | cons d w ih =>
    change run Raw.sweep w (Raw.sweep d (Raw.corner n)) = _
    rw [Raw.fixes,ih]

theorem idle (x : Vec n) : Raw.sweep nilv (Raw.constants x) = Raw.constants x := by
  have col (i : Fin n) :
      Raw.sweep nilv (Raw.constants (unit i)) = Raw.constants (unit i) := by
    have e : (fun j : Fin n => decide (inc n j.val = inc n i.val)) = unit i := by
      funext j; simp [unit,Dual.wait_inj,eq_comm]
    rw [← e,← Raw.const]
    let f : Faces := fun _ => .a
    have st (r j : Nat) (hl : j+r ≤ n) :
        visitRun (Raw.axis n) (fun _ => false) r j (E (Raw.tensor n) n (inc n i.val) f) =
          E (Raw.tensor n) n (inc n i.val) f := by
      induction r generalizing j with
      | zero => rfl
      | succ r ih =>
        rw [visitRun,Raw.axis_tensor j (by omega)]
        have he : put f j .a = f := by funext k; simp [put,f]
        simp only [walk,show f j = .a by rfl,Bool.false_eq_true,and_false,ite_false,add_nil,he]
        exact ih _ (by omega)
    unfold Raw.sweep
    rw [Raw.sweep_ext _ (fun _ => false) (by intro j hj; simp [nilv,hj]) _ _ (by omega)]
    exact st _ _ (by omega)
  rw [← Bands.units x,Bands.hom _ (Raw.kLin n),Bands.hom _ (Raw.sweep_lin _)]
  apply congrArg Bands.total
  funext i
  rw [(Raw.kLin n).scale,(Raw.sweep_lin _).scale,col]

theorem pad (k : Nat) (x : Vec n) :
    run Raw.sweep (List.replicate k nilv) (Raw.constants x) = Raw.constants x := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [List.replicate_succ]
    change run Raw.sweep _ (Raw.sweep nilv _) = _
    rw [idle,ih]


theorem corner_coordinate (j : Fin n) (y : Fin n → Raw.Order) :
    Raw.corner n (j,y) = decide (j.val = 0 ∧ ∀ i, y i = .two) := by
  unfold Raw.corner
  rw [Raw.val]
  have he (i : Fin n) : Raw.entry .t (y i) = true ↔ y i = .two := by
    cases y i <;> decide
  simp [he,eq_comm]

/-- Exact image, two equal-length frame prefixes, and permanence under
every continuation. Both prefixes use the same settling suffix. -/
theorem permanent (hn : 2 ≤ n) :
    ∃ w p q : Word n, p.length = q.length ∧ p ≠ q ∧ Raw.corner n ≠ nilv ∧
      (∀ y, (∃ x, run Raw.sweep w x = y) ↔ y = nilv ∨ y = Raw.corner n) ∧
      (∀ s u, run Raw.sweep (w ++ u) s = run Raw.sweep w s) ∧
      (∀ u, run Raw.sweep (p ++ w ++ u) (Raw.constants allv) = nilv) ∧
      (∀ u, run Raw.sweep (q ++ w ++ u) (Raw.constants allv) = Raw.corner n) := by
  obtain ⟨w,lim,⟨p,hp⟩,⟨q,hq⟩⟩ := settlingReachability hn
  let a := List.replicate q.length (nilv : Vec n) ++ p
  let b := List.replicate p.length (nilv : Vec n) ++ q
  have e₀ : run Raw.sweep (a ++ w) (Raw.constants allv) = nilv := by
    unfold a
    rw [List.append_assoc,cat,pad,hp]
  have e₁ : run Raw.sweep (b ++ w) (Raw.constants allv) = Raw.corner n := by
    unfold b
    rw [List.append_assoc,cat,pad,hq]
  have nz := Raw.corner_ne n (by omega)
  have diff : a ≠ b := by
    intro e
    rw [e,e₁] at e₀
    exact nz e₀
  refine ⟨w,a,b,by simp [a,b,Nat.add_comm],diff,nz,?_,?_,?_,?_⟩
  · intro y
    constructor
    · rintro ⟨x,rfl⟩; exact lim x
    · rintro (rfl|rfl)
      · exact ⟨nilv,(linRun Raw.sweep_lin w).zero⟩
      · exact ⟨_,preserves w⟩
  · intro s u
    rw [cat]
    rcases lim s with h|h
    · rw [h,(linRun Raw.sweep_lin u).zero]
    · rw [h,preserves]
  · intro u; rw [cat,e₀,(linRun Raw.sweep_lin u).zero]
  · intro u; rw [cat,e₁,preserves]

end Gasket.Cyclic

