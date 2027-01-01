import Lineage
import Four
set_option maxRecDepth 8000
set_option maxHeartbeats 14000000
namespace Frontier
def words : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (words n).map (0::·) ++ (words n).map (1::·)

theorem six : (words 6).all (fun w => Lineage.paths 0 w == Lineage.paths 11 w) = true := by decide
theorem wordsComplete (w : List Nat) (h : ∀ b ∈ w, b = 0 ∨ b = 1) :
    w ∈ words w.length := by
  induction w with
  | nil => simp [words]
  | cons b l ih =>
    have a := ih (fun j hj => h j (by simp [hj]))
    rcases h b (by simp) with e|e <;> subst b <;> simp [words,a]
theorem sixAgree (w : List Nat) (h : ∀ b ∈ w, b = 0 ∨ b = 1) (k : w.length = 6) :
    Lineage.paths 0 w = Lineage.paths 11 w := by
  have m := wordsComplete w h
  rw [k] at m
  exact eq_of_beq (List.all_eq_true.mp six w m)
open Four
def silent (i : Nat) := ∀ w : List Nat, 1 ∈ w → p i w = 0
theorem forever : silent 103 := by
  intro w
  induction w with
  | nil => simp
  | cons b w ih =>
    intro h
    simp only [p, gate]
    split
    · rename_i e; subst b
      have m : 1 ∈ w := by simpa using h
      simp [ih m]
    · rfl
theorem live : ([77,81,91,112,122] : List Nat).all
    (fun i => (List.range 9).any (fun k => p i (List.replicate k 0 ++ [1]) != 0)) = true := by decide
theorem liveWitness (i : Nat) (h : i ∈ [77,81,91,112,122]) : ¬ silent i := by
  intro s
  have v := List.all_eq_true.mp live i h
  obtain ⟨k,_,hp⟩ := List.any_eq_true.mp v
  simp [s _ (show 1 ∈ List.replicate k 0 ++ [1] by simp)] at hp
end Frontier
