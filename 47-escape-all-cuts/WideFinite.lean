import WideCheck
import WideStages

/-! # The finite check of the filter and the five digit pairs, in the kernel -/

open Reach CutNorm
open Six hiding pair digit
namespace Wide

/-! ### The stages -/
def lit (q n : ℕ) : Arr := fun i j => if i < 5 ∧ j < 5 then ((((stages.getD q []).getD n []).getD (5*i+j) 0 : ℕ) : ZMod 8) else 0
theorem litOut (q n : ℕ) : Out 5 (lit q n) := fun i j h => by rw [lit,ite_eq_right (by omega)]

/-- One step from stage `n` to stage `n+2`, with the intermediate array at `n+1`. -/
def good (q n : ℕ) (A B A' B' : Arr) : Prop := ∀ a c : Fin 5,
  mm 5 A B' (lit q n) a c = lit q (n+1) a c ∧
  mm 5 A A' (lit q n) a c + mm 5 B B' (lit q n) a c + cv q 5 (lit q (n+1)) a c = lit q (n+2) a c
instance (q n : ℕ) (A B A' B' : Arr) : Decidable (good q n A B A' B') := by unfold good; infer_instance

def dj8 (q : ZMod 8) : Arr := fun a k => j8 q 1 a k - j8 q 0 a k
def ds8 (q : ZMod 8) : Arr := fun a k => s8 q 1 a k - s8 q 0 a k
def word (q : ℕ) : List (ℕ × ℕ) :=
  if q % 2 = 1 then [(0,1),(0,1),(1,1),(1,0),(0,0)] else [(0,1),(0,1),(1,1),(0,1),(1,1)]

theorem stageD : ∀ q : Fin 8, ∀ n : Fin 4, good q (2*n) (dj8 (q.val:ℕ)) (ds8 (q.val:ℕ)) (dj8 (q.val:ℕ)) (ds8 (q.val:ℕ)) := by
  decide +kernel
theorem stageW : ∀ q : Fin 8, ∀ n : Fin 5, good q (8+2*n) (j8 (q.val:ℕ) ((word q).getD n (0,0)).1) (s8 (q.val:ℕ) ((word q).getD n (0,0)).1)
    (j8 (q.val:ℕ) ((word q).getD n (0,0)).2) (s8 (q.val:ℕ) ((word q).getD n (0,0)).2) := by decide +kernel
theorem stage0 : ∀ q : Fin 8, ∀ i j : Fin 5, lit q 0 i j = if i.val = 1 ∧ j.val = 1 then 1 else 0 := by decide +kernel
theorem stage18 : ∀ q : Fin 8, (∀ i j : Fin 5, 2 * lit q 18 i j = 0) ∧
    ∑ i ∈ Finset.Ico 2 5, ∑ j ∈ Finset.Ico 2 5, lit q 18 i j = 4 := by decide +kernel
end Wide
