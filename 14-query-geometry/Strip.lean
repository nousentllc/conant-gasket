import Inverse
namespace Gasket.Inverse
open Sheet Grid Machine Settlement

def signal (f : Jet) (r : Nat) (w : Word 3) (d : Vec 3) (j : Fin 3) :=
  color (prefixAt d (runGrid w (strip f r)) j.val) j % 16

theorem sig (f : Jet) (r : Nat) (w : Word 3) (d : Vec 3) (j : Fin 3) :
    signal f r w d j = before d (play w (observe (strip f r))) j.val j (origin 3) % 16 := by
  rw [← exact_grid,← exact_prefix]
  exact congrArg (· % 16) (trivial_row _ _ _).symm

theorem superpose (f g : Jet) (r : Nat) (w : Word 3) (d : Vec 3) (j : Fin 3) :
    signal (plus f g) r w d j = (signal f r w d j + signal g r w d j)%16 := by
  have a : observe (strip (plus f g) r) =
      addS (observe (strip f r)) (observe (strip g r)) := by
    funext i y
    simp only [stripJet,addS,moment_add,plus]
    split <;> simp
  have lin (x z : State 3) (k : Nat) (hk : k ≤ 3) :
      before d (addS x z) k = addS (before d x k) (before d z k) := by
    induction k with
    | zero => rfl
    | succ k ih => simp only [before,show k<3 by omega,dite_true,ih (by omega),axis_add]
  rw [sig,sig,sig,a,play_add,lin _ _ _ (by omega),addS,← Nat.add_mod]

theorem empty (w : Word 3) (d : Vec 3) (j : Fin 3) (r : Nat) :
    signal (fun _ => 0) r w d j = 0 := by
  have h := superpose (fun _ => 0) (fun _ => 0) r w d j
  change signal (fun _ => 0) r w d j = _ at h
  unfold signal at *
  omega

theorem translate (a k r : Nat) :
    moment (pulse a) k (a+r) = moment (pulse 0) k r := by
  induction r generalizing k with
  | zero =>
    cases k with
    | zero => simp [pulse,moment]
    | succ k => exact beforePulse a a (by omega) k
  | succ r ih =>
    cases k with
    | zero => simp [moment,pulse]
    | succ k =>
      change moment (pulse a) (k+1) (a+r) + moment (pulse a) k (a+r) =
        moment (pulse 0) (k+1) r + moment (pulse 0) k r
      rw [ih,ih]

theorem tile (a r : Nat) (w : Word 3) (d : Vec 3) (j : Fin 3) :
    signal (pulse a) r w d j =
      if a ≤ r ∧ r < a+4 then signal (pulse 0) (r-a) w d j else 0 := by
  split
  · rename_i e
    have eq : observe (strip (pulse a) r) = observe (strip (pulse 0) (r-a)) := by
      funext l y
      rw [stripJet,stripJet]
      have z := translate a (y 0) (r-a)
      rw [Nat.add_sub_of_le e.1] at z
      rw [z]
    rw [sig,sig,eq]
  · rename_i e
    by_cases t : r < a
    · have eq : observe (strip (pulse a) r) = observe (strip (fun _ => 0) r) := by
        funext l y
        rw [stripJet,stripJet,show moment (fun _ => 0) (y 0) = (fun _ => 0) from (mlin (y 0)).2]
        have z : moment (pulse a) (y 0) r = 0 := by
          cases y 0 with
          | zero => simp [moment,pulse,show r≠a by omega,show r≠a+1 by omega,
              show r≠a+2 by omega,show r≠a+3 by omega]
          | succ k => exact beforePulse a r (by omega) k
        rw [z]
      rw [sig,eq,← sig,empty]
    · rw [sig]; exact Nat.mod_eq_zero_of_dvd (silent (invisible a r (by omega)) w d j)

def lineSeed (s : Nat → Bool) : Nat → Jet
| 0 => fun _ => 0
| k+1 => if s k then plus (lineSeed s k) (pulse (4*k)) else lineSeed s k

structure Probe where
  offset : Fin 4
  path : Word 3
  digit : Vec 3
  axis : Fin 3

def sample (s : Nat → Bool) (p : Probe) (i : Nat) :=
  signal (lineSeed s 12) (4*(i%12)+p.offset.val) p.path p.digit p.axis

def response (p : Probe) (b : Bool) :=
  if b then signal (pulse 0) p.offset.val p.path p.digit p.axis else 0

theorem localize (s : Nat → Bool) (p : Probe) (i : Nat) :
    sample s p i = response p (s (i%12)) := by
  have aux (k : Nat) : signal (lineSeed s k) (4*(i%12)+p.offset.val) p.path p.digit p.axis =
      if i%12 < k then response p (s (i%12)) else 0 := by
    induction k with
    | zero => simp [lineSeed,empty]
    | succ k ih =>
      rw [lineSeed]
      cases e : s k with
      | false =>
        simp only [Bool.false_eq_true,ite_false,ih]
        by_cases h : i%12 = k
        · simp [h,e,response]
        · simp only [show (i%12 < k+1) = (i%12 < k) by apply propext; omega]
      | true =>
        simp only [ite_true,superpose,ih,tile (4*k)]
        by_cases h : i%12 = k
        · subst k
          simp [response,Nat.add_sub_cancel_left,show p.offset.val < 4 from p.offset.isLt,e,signal]
        · rw [ite_eq_right (show ¬(4*k ≤ 4*(i%12)+p.offset.val ∧ 4*(i%12)+p.offset.val < 4*k+4) by omega)]
          simp only [show (i%12 < k+1) = (i%12 < k) by apply propext; omega]
          unfold response signal
          split <;> simp only [Nat.add_zero,Nat.zero_mod] <;> try split <;> simp
  simpa [sample,Nat.mod_lt i (by decide : 0<12)] using aux 12

def hist (s : Nat → Bool) (p q : Probe) (k : Nat) :=
  (List.range 12).map fun i => (sample s p i,sample s q (i+k))

def bits (s : Nat → Bool) (k : Nat) :=
  (List.range 12).map fun i => (s i,s (i+k))

set_option maxRecDepth 8192 in
set_option maxHeartbeats 3000000 in
theorem permBits (k : Fin 12) : (bits A k.val).Perm (bits B k.val) := by
  apply List.perm_iff_count.mpr
  have h : ∀ t : Fin 12, ∀ x y : Bool,
      (bits A t.val).count (x,y) = (bits B t.val).count (x,y) := by decide +kernel
  intro ⟨x,y⟩; exact h k x y

theorem homometry (p q : Probe) (k : Nat) : (hist A p q k).Perm (hist B p q k) := by
  let f := fun b : Bool × Bool => (response p b.1,response q b.2)
  have eq (s : Nat → Bool) (per : ∀ i, s (i%12) = s i) :
      hist s p q k = (bits s (k%12)).map f := by
    simp only [hist,bits,List.map_map,Function.comp_def,f,localize,per]
    have h (i : Nat) : s (i+k%12) = s (i+k) := by
      rw [← per (i+k%12),Nat.add_mod_mod,per]
    simp only [h]
  rw [eq A (by simp [A]),eq B (by simp [B])]
  exact (permBits ⟨k%12,by omega⟩).map _

theorem opposite :
    silentCell 4 (strip (lineSeed A 12) 12) ∧ ¬silentCell 4 (strip (lineSeed B 12) 12) := by
  constructor
  · intro w d j
    apply Nat.dvd_of_mod_eq_zero
    exact (localize A ⟨0,w,d,j⟩ 3).trans rfl
  · intro h
    have a := h [] nilv 0
    have z := Nat.mod_eq_zero_of_dvd a
    have u : signal (lineSeed B 12) 12 [] nilv 0 = 1 :=
      (localize B ⟨0,[],nilv,0⟩ 3).trans rfl
    change signal (lineSeed B 12) 12 [] nilv 0 = 0 at z
    omega
end Gasket.Inverse
