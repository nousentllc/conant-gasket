import Grid
namespace Gasket.Trap
open Settlement SeedProof Two

def left : Word 2 := [pair true true,pair true true,pair false true]
def right : Word 2 := [pair true false,pair false true,pair true true]
def t0 : Table := ⟨false,false,false,false,false,false,false,true,false,false,false,false,true,true,true,true,true,false⟩
def t1 : Table := ⟨false,false,false,false,false,false,false,false,true,false,false,false,false,false,false,true,false,false⟩
def t2 : Table := ⟨false,false,false,false,false,false,true,false,true,false,false,false,false,false,false,true,true,false⟩
def t3 : Table := ⟨false,false,false,false,false,false,false,false,true,false,false,false,false,false,false,false,false,false⟩
def t4 : Table := ⟨false,false,true,false,false,false,true,true,false,false,false,false,true,true,true,false,false,false⟩
def t5 : Table := ⟨false,false,true,false,false,false,false,false,true,false,false,false,false,false,false,false,false,false⟩
inductive Closed : Table → Prop where
  | c0 : Closed t0
  | c1 : Closed t1
  | c2 : Closed t2
  | c3 : Closed t3
  | c4 : Closed t4
  | c5 : Closed t5

theorem stable (x : Table) (h : Closed x) (d : Vec 2) : Closed (step d x) := by
  rw [← pair_ext d]
  generalize d 0 = a
  generalize d 1 = b
  cases h
  · cases a <;> cases b
    · exact Closed.c1
    · exact Closed.c2
    · exact Closed.c1
    · exact Closed.c2
  · cases a <;> cases b
    · exact Closed.c3
    · exact Closed.c3
    · exact Closed.c3
    · exact Closed.c3
  · cases a <;> cases b
    · exact Closed.c1
    · exact Closed.c2
    · exact Closed.c1
    · exact Closed.c2
  · cases a <;> cases b
    · exact Closed.c3
    · exact Closed.c3
    · exact Closed.c3
    · exact Closed.c3
  · cases a <;> cases b
    · exact Closed.c3
    · exact Closed.c3
    · exact Closed.c5
    · exact Closed.c5
  · cases a <;> cases b
    · exact Closed.c3
    · exact Closed.c3
    · exact Closed.c5
    · exact Closed.c5

theorem exhaust (x : Table) (h : Closed x) (w : Word 2) :
    evaluate (w ++ [nilv,nilv]) x = last true := by
  induction w generalizing x with
  | nil => cases h <;> rfl
  | cons d w ih => exact ih _ (stable _ h d)

theorem trapped (v : Word 2) (hv : v = left ∨ v = right) (w : Word 2) :
    ¬Grid.silentCell 3 (Grid.runGrid (v ++ w) (Grid.blank 2)) := by
  have h : Closed (evaluate v frame) := by
    rcases hv with rfl|rfl
    · exact Closed.c0
    · exact Closed.c4
  rw [Grid.silence_iff,Grid.exact_grid,Grid.framed]
  intro q
  have r := Machine.hereditary q [nilv,nilv]
  refine Machine.excludes (by decide : 2 ≤ 2) _ ?_ r
  rw [← Machine.cat,Machine.read_play,Machine.initial,← frame_eq,List.append_assoc,
    Settlement.cat,evaluate_eq,evaluate_eq,exhaust _ h,end_true]

def probe (v : Word 2) :=
  Grid.color (Grid.runGrid (v ++ [nilv]) (Grid.blank 2)) 0

set_option maxHeartbeats 2000000 in
set_option maxRecDepth 8192 in
theorem distinct : probe left % 8 = 0 ∧ probe right % 8 = 4 := by decide +kernel

theorem noScale (m : Nat) : (m * probe left) % 8 ≠ probe right % 8 := by
  rw [Nat.mul_mod,distinct.1,Nat.mul_zero,distinct.2]
  decide
end Gasket.Trap
