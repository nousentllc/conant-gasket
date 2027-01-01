import ConantGasket.Rule
import Bernoulli
open Conant Reach Escape Six Page
namespace Ink
noncomputable section

def child (p : Grid) (d : Digit) : Grid :=
  (2*p.1+d.1.toNat,2*p.2+d.2.toNat)
def loc (u : Address) := u.foldl child ((0,0) : Grid)
def sheet (A : Type) [CommRing A] (u : Address) := levels 2 (Conant.blank A) u.length
def countP (u : Address) : ℤ := (sheet ℤ u).P (loc u).1 (loc u).2

-- Digits are consumed in the same order as Escape.walk. The level-zero
-- cell is included. Exponent k starts at zero, with 2^(k+1) colours.
def white (k : ℕ) (u : Address) :=
  Bubble 2 (sheet (ZMod (2^(k+1))) u) (loc u).1 (loc u).2
def B (k : ℕ) : Set Addr := {w | ∃ n, white k (pre w n)}

theorem snoc (u : Address) (d : Digit) :
    loc (u++[d]) = child (loc u) d := by simp [loc]

theorem descendant (u v : Address) :
    Inside 2 v.length (loc u).1 (loc u).2 (loc (u++v)).1 (loc (u++v)).2 := by
  induction v using List.reverseRecOn with
  | nil => simpa using inside_zero 2 (loc u).1 (loc u).2
  | append_singleton v d ih =>
    have h (a : Bool) : a.toNat < 2 := by cases a <;> decide
    rw [← List.append_assoc,snoc,List.length_append]
    exact Inside.child (h d.1) (h d.2) ih

theorem sheetAppend (A : Type) [CommRing A] (u v : Address) :
    sheet A (u++v) = levels 2 (sheet A u) v.length := by
  rw [sheet,List.length_append,levels_add]; rfl

theorem castCount (u : Address) (m : ℕ) :
    (countP u : ZMod m) = (sheet (ZMod m) u).P (loc u).1 (loc u).2 := by
  have h := levels_map (Int.castRingHom (ZMod m)) 2 (Conant.blank ℤ) u.length
  rw [blank_map] at h
  unfold countP sheet
  rw [h]
  simp [Pic.P, Pic.map]

theorem divisible (k : ℕ) (u v : Address) (h : white k u) :
    (2:ℤ)^(k+1) ∣ countP (u++v) := by
  have q := (bubble_iff_quiet (b:=2) (by decide) _ _ _).mp h
  have a := (q _ _ _ (descendant u v)).1
  have z : (countP (u++v) : ZMod (2^(k+1))) = 0 := by
    rw [castCount,sheetAppend]; exact a
  simpa using (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp z

def framed (s : Pic ℤ) :=
  (∀ p q, 0 ≤ s.v p q) ∧ (∀ p q, 0 ≤ s.h p q) ∧ (∀ p, s.h p 0 = 1)

theorem nextFrame (s : Pic ℤ) (h : framed s) : framed (step 2 s) := by
  have v (x y : ℕ) : 0 ≤ stageV 2 s x y := by
    unfold stageV
    split
    · exact h.1 _ _
    · exact Finset.sum_nonneg (fun _ _ => h.2.1 _ _)
  refine ⟨fun _ _ => v _ _,?_,?_⟩
  · intro p q
    simp only [step]
    split
    · exact h.2.1 _ _
    · exact Finset.sum_nonneg (fun _ _ => v _ _)
  · intro p; simp [step,h.2.2]

theorem allFrames (n : ℕ) : framed (levels 2 (Conant.blank ℤ) n) := by
  induction n with
  | zero =>
    simp only [levels_zero,framed,Conant.blank]
    refine ⟨?_,?_,?_⟩ <;> intros <;> split_ifs <;> norm_num
  | succ n ih => rw [levels_succ]; exact nextFrame _ ih

theorem positive (u : Address) : 1 ≤ countP u := by
  have s : framed (sheet ℤ u) := allFrames _
  have h := Finset.single_le_sum (f:=(sheet ℤ u).h (loc u).1)
    (fun i _ => s.2.1 _ i) (show 0 ∈ Finset.range ((loc u).2+1) by simp)
  rw [s.2.2] at h
  exact h
end
end Ink
