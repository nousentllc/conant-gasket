import Grid
namespace Gasket.Inverse
open Sheet Machine Grid Settlement

-- A translated third difference on the positive half-line.
def pulse (a : Nat) : Jet := fun r =>
  if r = a then 1 else if r = a+1 then 13 else if r = a+2 then 3 else if r = a+3 then 15 else 0

theorem beforePulse (a r : Nat) (hr : r ≤ a) (j : Nat) :
    moment (pulse a) (j+1) r = 0 := by
  induction r generalizing j with
  | zero => rfl
  | succ r ih =>
    rw [moment,X,← moment,ih (by omega)]
    cases j with
    | zero => simp [moment,pulse,show r ≠ a by omega,show r ≠ a+1 by omega,
        show r ≠ a+2 by omega,show r ≠ a+3 by omega]
    | succ k => simp [ih (by omega)]

theorem beyond (a r : Nat) (hr : a+4 ≤ r) :
    ∀ j ≤ 3, 16 ∣ moment (pulse a) j r := by
  induction hr with
  | refl =>
    have eq (j r : Nat) : moment (pulse a) (j+1) (r+1) =
        moment (pulse a) (j+1) r + moment (pulse a) j r := rfl
    have a0 : pulse a a = 1 := by simp [pulse]
    have a1 : pulse a (a+1) = 13 := by simp [pulse]
    have a2 : pulse a (a+2) = 3 := by simp [pulse]
    have a3 : pulse a (a+3) = 15 := by simp [pulse]
    have a4 : pulse a (a+4) = 0 := by simp [pulse]
    intro j hj
    have z := beforePulse a a (Nat.le_refl _)
    have m0 (r : Nat) : moment (pulse a) 0 r = pulse a r := rfl
    have hh : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
    rcases hh with rfl|rfl|rfl|rfl <;>
      simp only [show a+4 = a+3+1 by rfl,show a+3 = a+2+1 by rfl,show a+2 = a+1+1 by rfl,
        eq,z,m0,a0,a1,a2,a3,a4] <;> decide
  | @step r hr ih =>
    have bound : a+4 ≤ r := hr
    intro j hj
    cases j with
    | zero =>
      change 16 ∣ pulse a (r+1)
      unfold pulse
      repeat first | omega | split
    | succ j => exact Nat.dvd_add (ih (j+1) hj) (ih j (by omega))

def strip (f : Jet) (r : Nat) : Cell 3 :=
  (fun _ q => f (q 0),fun i => if i=0 then r else 0)

theorem stripJet (f : Jet) (r : Nat) (l : Fin 3) (y : Orders 3) :
    observe (strip f r) l y =
      if y 1 = 0 ∧ y 2 = 0 then moment f (y 0) r else 0 := by
  change moment (fun t => multi y [1,2] (fun q => f (q 0))
    (putAt (strip f r).2 0 t)) (y 0) r = _
  have eq : (fun t => multi y [1,2] (fun q => f (q 0))
      (putAt (strip f r).2 0 t)) =
      if y 1 = 0 ∧ y 2 = 0 then f else fun _ => 0 := by
    funext t
    cases h : y 1 <;> cases g : y 2 <;>
      simp [multi,mom,Grid.act,line,h,g,strip,putAt,moment,X]
  rw [eq]
  split
  · rfl
  · exact congrFun (mlin (y 0)).2 r

theorem invisible (a r : Nat) (hr : a+4 ≤ r) :
    layer 0 4 (observe (strip (pulse a) r)) := by
  intro l y
  rw [stripJet]
  split
  · by_cases e : y 0 ≤ 3
    · exact Nat.dvd_trans (Nat.pow_dvd_pow 2 (show 4-weight 0 l y ≤ 4 by omega)) (beyond a r hr _ e)
    · have q := mono (show 4 ≤ y 0 + gap 0 l 0 by omega)
      have t : 4 ≤ weight 0 l y := by
        unfold weight
        rw [take_out _ 0]
        exact Nat.le_trans (by decide : 4 ≤ tri 4) (Nat.le_trans q (Nat.le_add_left _ _))
      simp [Nat.sub_eq_zero_of_le t]
  · exact Nat.dvd_zero _

theorem shield (a r : Nat) (hr : a+4 ≤ r) (f : Jet) (w : Word 3) (d : Vec 3) (j : Fin 3) :
    color (prefixAt d (runGrid w (strip (plus f (pulse a)) r)) j.val) j % 16 =
    color (prefixAt d (runGrid w (strip f r)) j.val) j % 16 := by
  have eq (g : Jet) : color (prefixAt d (runGrid w (strip g r)) j.val) j =
      before d (play w (observe (strip g r))) j.val j (origin 3) := by
    rw [← exact_grid,← exact_prefix]
    exact (trivial_row _ _ _).symm
  have add : observe (strip (plus f (pulse a)) r) =
      addS (observe (strip f r)) (observe (strip (pulse a) r)) := by
    funext i y
    simp only [stripJet,addS,moment_add,plus]
    split <;> simp
  have lin (x z : State 3) (k : Nat) (hk : k ≤ 3) :
      before d (addS x z) k = addS (before d x k) (before d z k) := by
    induction k with
    | zero => rfl
    | succ k ih => simp only [before,show k<3 by omega,dite_true,ih (by omega),axis_add]
  rw [eq,eq,add,play_add,lin _ _ _ (by omega),addS,Nat.add_mod,
    Nat.mod_eq_zero_of_dvd (show 16 ∣ _ from silent (invisible a r hr) w d j),Nat.add_zero,Nat.mod_mod]

def A (i : Nat) := decide (i%12 ∈ [0,1,4,6])
def B (i : Nat) := decide (i%12 ∈ [0,1,3,7])
def pairs (s : Nat → Bool) (k : Nat) (x y : Bool) :=
  ((List.range 12).filter fun i => s i == x && s (i+k) == y).length
def triples (s : Nat → Bool) :=
  ((List.range 12).filter fun i => s i && s (i+1) && s (i+4)).length
set_option maxRecDepth 8192 in
set_option maxHeartbeats 2000000 in
theorem decks : (∀ k : Fin 12, ∀ x y, pairs A k.val x y = pairs B k.val x y) ∧
    triples A = 1 ∧ triples B = 0 := by decide +kernel

theorem different : ¬ A 3 = B 3 ∧ ¬ A 4 = B 4 := by decide
end Gasket.Inverse
