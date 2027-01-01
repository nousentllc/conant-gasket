import Physical
namespace Gasket.Commitment
open Network Settlement Cylinders Classical
variable {n : Nat} {Y : Type}

noncomputable def disagreements (f : Word n → Y) (r : Nat) :=
  ((words n r).map fun x => ((words n r).filter fun y => decide (f x ≠ f y)).length).sum

def collapse (f : Word n → Y) := ∀ m : Nat, ∃ N : Nat, ∀ r ≥ N,
  m * disagreements f r ≤ (2^n)^r * (2^n)^r

theorem sandwich (f : Word n → Y) (z : Y) (P : Word n → Prop)
    (spec : ∀ x, P x ↔ f x = z) (r : Nat) :
    let M := failures P r []
    let N := (2^n)^r
    (N-M)*M ≤ disagreements f r ∧ disagreements f r ≤ 2*N*M := by
  let l := words n r
  let u (x : Word n) := (l.filter fun y => decide (f x ≠ f y)).length
  let M := failures P r []
  have yes (x : Word n) (p : P x) : u x = M := by
    simp only [u,M,failures,l,List.nil_append,spec,(spec x).mp p,show ∀ y, (z ≠ f y) = (¬ f y = z) from fun _ => propext ne_comm]
  have small (w : List (Word n)) :
      let b := (w.filter fun y => decide (¬P y)).length
      (w.length-b)*M ≤ (w.map u).sum ∧ (w.map u).sum ≤ w.length*M + b*l.length := by
    induction w with
    | nil => simp
    | cons x w ih =>
      have le := List.length_filter_le (fun y => decide (¬ P y)) w
      dsimp only at ih ⊢
      by_cases p : P x
      · simp only [List.filter_cons,p,not_true,decide_false,Bool.false_eq_true,ite_false,List.map_cons,
          List.sum_cons,List.length_cons,yes x p]
        rw [Nat.succ_sub le,Nat.succ_mul,Nat.succ_mul]; omega
      · have a : u x ≤ l.length := List.length_filter_le _ _
        simp only [List.filter_cons,p,not_false_eq_true,decide_true,ite_true,List.map_cons,
          List.sum_cons,List.length_cons,Nat.succ_sub_succ_eq_sub,Nat.succ_mul]
        omega
  have h := small l
  have b : (l.filter fun y => decide (¬P y)).length = M := by simp [M,l,failures]
  dsimp only at h ⊢
  rw [b,show l.length = (2^n)^r from card n r] at h
  rw [Nat.two_mul,Nat.add_mul,Nat.mul_comm M ((2^n)^r)] at * <;> exact h

theorem vanishes (f : Word n → Y) (z : Y) (P : Word n → Prop)
    (spec : ∀ x, P x ↔ f x = z) (p : full P) : collapse f := by
  intro m
  obtain ⟨N,h⟩ := p (m*2)
  refine ⟨N,fun r hr => ?_⟩
  have u := Nat.mul_le_mul_left m (sandwich f z P spec r).2
  apply Nat.le_trans u
  have v := Nat.mul_le_mul_right ((2^n)^r) (h r hr)
  rw [show m*(2*(2^n)^r*failures P r []) = m*2*failures P r []*(2^n)^r by ac_rfl]
  exact v

theorem positive (P : Word n → Prop) (a : Word n) (p : ∀ u, P (a ++ u)) (k : Nat) :
    (2^n)^k ≤ (2^n)^(a.length+k) - failures P (a.length+k) [] := by
  rw [part]
  let f := fun w : Word n => failures P k ([] ++ w)
  obtain ⟨ys,ly,sy,_⟩ := partial_sum f _ ((complete a _).mpr rfl)
  have z : f a = 0 := by
    unfold f failures
    rw [List.filter_eq_nil_iff.mpr (by intro u _; simp [p])]
    rfl
  have bound := sum_bound f ys (m:=(2^n)^k) (by
    intro w; unfold f failures; rw [← card]; exact List.length_filter_le _ _)
  rw [card] at ly
  rw [sy,z,Nat.zero_add,Nat.pow_add,ly,Nat.succ_mul]; omega

theorem iff_full (f : Word n → Y) (z : Y) (P : Word n → Prop)
    (spec : ∀ x, P x ↔ f x = z) (a : Word n) (p : ∀ u, P (a ++ u)) :
    collapse f ↔ full P := by
  refine ⟨?_,vanishes f z P spec⟩
  intro hc m
  obtain ⟨N,h⟩ := hc (m*(2^n)^a.length)
  refine ⟨a.length+N,fun r hr => ?_⟩
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le (show a.length ≤ r by omega)
  have lo := Nat.le_trans (Nat.mul_le_mul_right _ (positive P a p k))
    (sandwich f z P spec (a.length+k)).1
  have u := Nat.le_trans (Nat.mul_le_mul_left _ lo) (h (a.length+k) (by omega))
  have pos : 0 < (2^n)^(a.length+k) := Nat.pow_pos (Nat.two_pow_pos _)
  apply Nat.le_of_mul_le_mul_left _ pos
  apply Nat.le_trans _ u
  rw [Nat.pow_add]; exact Nat.le_of_eq (by ac_rfl)

def futureColor (g : Graph n) (h : Nat) (s : Grid.Cell n) (a w : Word n)
    (d : Vec n) (j : Fin n) :=
  Grid.color (prefixG g d (grid g w (grid g a s)) j.val) j % 2^h

theorem commitment (g : Graph n) (h : Nat) (s : Grid.Cell n)
    (reach : ∃ a, silent g h (grid g a s)) :
    collapse (futureColor g h s) ↔ ∃ b, ∀ a, silent g h (grid g (a ++ b) s) := by
  obtain ⟨a,ha⟩ := reach
  have spec (v : Word n) : silent g h (grid g v s) ↔ futureColor g h s v = fun _ _ _ => 0 := by
    simp only [silent,futureColor,funext_iff,Nat.dvd_iff_mod_eq_zero]
  have p (u : Word n) : silent g h (grid g (a ++ u) s) := by
    rw [bridge,exactBoard,catG]
    rw [bridge,exactBoard] at ha
    exact Network.hereditary _ _ _ ha u
  exact (iff_full _ _ _ spec a p).trans (classification g h s).2
end Gasket.Commitment
