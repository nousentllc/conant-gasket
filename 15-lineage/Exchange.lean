import Symmetry
import Entropy
namespace Lineage.Machine
variable {X A : Type} (M : Machine X A)

-- Count leaves by any test constant on the infinite matching relation.
def leaves (test : X → Nat) : Nat → X → Nat
| 0, x => test x
| k+1, x => leaves test k (M.child x false) + leaves test k (M.child x true)

theorem daughterLaw (s : Bool) (test : X → Nat)
    (ok : ∀ x y, M.equivTree s x y → test x = test y)
    (k : Nat) (x y : X) (h : M.equivTree s x y) :
    M.leaves test k x = M.leaves test k y := by
  induction k generalizing x y with
  | zero => exact ok x y h
  | succ k ih =>
    obtain ⟨R,r,step⟩ := h
    obtain ⟨_,b,_,t⟩ := step x y r
    have f (e : Bool) := ih (M.child x e) (M.child y (e ^^ b)) ⟨R,t e,step⟩
    rw [leaves,leaves,f false,f true]
    cases b
    · rfl
    · exact Nat.add_comm _ _

-- The signatures separate exactly the finite-depth views.
theorem refine (s : Bool) (k : Nat) (c : X → Nat)
    (spec : ∀ x y, c x = c y ↔ M.view s k x y) (x y : X) :
    (M.emit x = M.emit y ∧
     both s (c (M.child x false)) (c (M.child x true)) =
     both s (c (M.child y false)) (c (M.child y true))) ↔ M.view s (k+1) x y := by
  rw [view,fork,pairLaw]
  simp only [spec]
  constructor
  · rintro ⟨e,h|h⟩
    · exact ⟨e,false,by simp,fun v => by cases v; exact h.1; exact h.2⟩
    · exact ⟨e,true,fun _ => h.1,fun v => by cases v; exact h.2.1; exact h.2.2⟩
  · rintro ⟨e,b,t,u⟩
    cases b
    · exact ⟨e,.inl ⟨u false,u true⟩⟩
    · exact ⟨e,.inr ⟨t rfl,u false,u true⟩⟩
end Lineage.Machine

namespace Lineage.Reverse
open Entropy
def edges : List (List Nat) := [[0, 1, 2, 3, 0, 4, 5, 5], [0, 1, 6, 1, 7, 1, 7, 1], [0, 1, 2, 3, 8, 9, 2, 3], [10, 3, 2, 3, 10, 3, 2, 3], [7, 4, 11, 12, 0, 4, 5, 5], [8, 13, 5, 5, 0, 4, 5, 5], [10, 3, 6, 1, 14, 14, 6, 15], [7, 4, 7, 15, 7, 1, 7, 1], [8, 13, 5, 5, 8, 9, 2, 3], [16, 9, 16, 9, 8, 9, 17, 9], [10, 3, 6, 1, 10, 3, 17, 9], [11, 18, 11, 12, 11, 18, 11, 12], [7, 4, 11, 12, 16, 13, 11, 12], [8, 13, 5, 5, 16, 13, 11, 12], [14, 14, 17, 19, 14, 14, 6, 15], [11, 18, 7, 15, 14, 14, 6, 15], [16, 9, 16, 9, 16, 13, 16, 19], [14, 14, 17, 19, 10, 3, 17, 9], [11, 18, 7, 15, 11, 18, 16, 19], [14, 14, 17, 19, 11, 18, 16, 19]]
def projection : List Nat := [0, 1, 2, 3, 0, 4, 0, 1, 0, 1, 2, 3, 2, 0, 4, 0, 1, 0, 2, 0]
def weights : List Nat := [1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 1, 2, 1, 2, 1, 1, 1]

def grouped := [8,8,4,4,4]
def push (rows : List (List Nat)) (w : List Nat) (j : Nat) :=
  ((rows.zip w).map fun p => p.2 * p.1.count j).sum

set_option maxHeartbeats 4000000
theorem valid :
    edges.length = 20 ∧ weights.length = 20 ∧ projection.length = 20 ∧
    (∀ i : Fin 20, edges[i.val]!.length = 8 ∧ projection[i.val]! < 5 ∧
      ∀ k : Fin 8, edges[i.val]![k.val]! < 20) := by decide +kernel

theorem stationary : weights.sum = 28 ∧
    ∀ j : Fin 20, push edges weights j.val = 8*weights[j.val]! := by decide +kernel

theorem projectionLaw : grouped.sum = 28 ∧
    ∀ j : Fin 5, push (projection.map fun i => [i]) weights j.val = grouped[j.val]! := by
  decide +kernel

theorem twoBits : prod grouped = 2^(2*28)*prod weights := by decide +kernel
end Lineage.Reverse
