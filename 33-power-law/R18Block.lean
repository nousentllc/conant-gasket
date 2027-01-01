import R18Drift
import R18Cert
open Reach Escape Page Ink MeasureTheory FloorBound Ladder Fast Six ReachBudget Mult Filter
open scoped Topology
namespace R18
noncomputable section
set_option maxHeartbeats 1500000

def block (m : ℕ) : F := ⟨⟨fun p => (mask m p.1 p.2 : K),continuous_of_discreteTopology⟩,by
  apply Filter.EventuallyEq.tendsto
  rw [cocompact_eq_cofinite]
  let S := Finset.range 4 ×ˢ Finset.range 4
  filter_upwards [show ∀ᶠ k : Grid in cofinite, k ∉ S from eventually_cofinite.mpr (by simp)] with k hk
  have h : ¬ (k.1 < 4 ∧ k.2 < 4) := by simpa [S] using hk
  simp [mask,h]⟩
theorem atBlock (m : ℕ) (k : Grid) : block m k = (mask m k.1 k.2 : K) := rfl

theorem blockTail (m : ℕ) : Tail (block m) 2 0 := by
  intro k
  rw [atBlock,mask]
  split
  · rename_i h
    rw [show rad k-3-0=0 by unfold rad; omega,Nat.add_zero,normIff]
    exact dvd_mul_right _ _
  · rw [Int.cast_zero,norm_zero]; exact (dypos _).le

theorem blockStep {m n : ℕ} {d : Digit} (h : OK m d n) :
    ‖op d.1 d.2 (block m)-block n‖ ≤ dy 3 := by
  apply (bound _ _ (dypos _).le).mpr
  intro k
  change ‖op d.1 d.2 (block m) k - block n k‖ ≤ _
  by_cases b : rad k ≤ 3
  · have a : Cal.Tracks (block m) (mask m) := by
      intro i j
      simp only [Cal.Near,atBlock,sub_self,norm_zero]
      exact (dypos _).le
    unfold rad at b
    exact Cal.residue (Cal.letterLift d.1 d.2 a k.1 k.2 (by omega) (by omega))
      (h ⟨k.1,by omega⟩ ⟨k.2,by omega⟩)
  exact subB ((transfer d.1 d.2 (blockTail m) k).trans (down (by omega)))
    ((blockTail n k).trans (down (by omega)))

theorem wsub (x y : F) (w : Address) : walk (x-y) w = walk x w - walk y w := by
  induction w generalizing x y with
  | nil => rfl
  | cons d w ih => simp only [walk,map_sub,ih]
theorem wscale (a : K) (x : F) (w : Address) : walk (a • x) w = a • walk x w := by
  induction w generalizing x with
  | nil => rfl
  | cons d w ih => simp only [walk,map_smul,ih]

def Path (m : ℕ) (w : Address) (n : ℕ) := ‖walk (block m) w - block n‖ ≤ dy 3
theorem done (m : ℕ) : Path m [] m := by
  simp only [Path,walk,sub_self,norm_zero]; exact (dypos _).le
theorem link {m n r : ℕ} {d : Digit} {w : Address} (a : OK m d n) (b : Path n w r) :
    Path m (d::w) r := by
  have p := (walkNorm w _).trans (blockStep a)
  rw [wsub] at p
  have h := addBound _ _ _ p b
  rw [sub_add_sub_cancel] at h
  exact h

def kill : Address := [(false,false),(false,false),(true,false),(false,true),
  (false,true),(true,true),(false,false),(true,false)]
def diff (d : Digit) (x : F) := walk x (d::kill) - walk x kill
theorem diffOf {m n : ℕ} {d : Digit} (a : Path m (d::kill) n) (b : Path m kill n) :
    ‖diff d (block m)‖ ≤ dy 3 := by
  unfold Path at *
  have h := subF a b
  rw [sub_sub_sub_cancel_right] at h
  exact h
#print axioms R18.blockStep
