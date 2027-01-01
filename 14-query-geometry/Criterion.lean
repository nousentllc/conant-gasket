import Cover
namespace Gasket.Network
open Settlement Cylinders Classical
variable {n : Nat}

noncomputable def failures (P : Word n → Prop) (r : Nat) (x : Word n) :=
  ((words n r).filter fun w => decide (¬ P (x ++ w))).length

def full (P : Word n → Prop) := ∀ m : Nat, ∃ N : Nat, ∀ j ≥ N,
  m * failures P j [] ≤ (2^n)^j

theorem part (P : Word n → Prop) (l k : Nat) (x : Word n) :
    failures P (l+k) x = ((words n l).map (fun a => failures P k (x ++ a))).sum := by
  simp only [failures,blocks n l k,List.filter_flatMap,List.length_flatMap,
    List.filter_map,List.length_map,Function.comp_def,List.append_assoc]

theorem necessary (P : Word n → Prop) (h : full P) (a : Word n) : ∃ u, P (a ++ u) := by
  apply Classical.byContradiction
  intro no
  obtain ⟨k,H⟩ := h ((2^n)^a.length+1)
  have lo : (2^n)^k ≤ failures P (a.length+k) [] := by
    rw [part]
    let f := fun w : Word n => failures P k ([] ++ w)
    obtain ⟨ys,_,sy,_⟩ := partial_sum f _ ((complete a _).mpr rfl)
    have z : f a = (2^n)^k := by
      unfold f failures
      rw [List.filter_eq_self.mpr (by
        intro w _
        apply decide_eq_true
        exact fun p => no ⟨w,p⟩),card]
    rw [sy,z]; omega
  have z := Nat.le_trans (Nat.mul_le_mul_left _ lo) (H (a.length+k) (by omega))
  rw [Nat.pow_add,Nat.succ_mul] at z
  have pos := Nat.pow_pos (Nat.two_pow_pos n) (n:=k)
  omega

theorem decay (P : Word n → Prop) (a : Word n) (ha : ∀ x u, P (x ++ a ++ u))
    (k r : Nat) (x : Word n) :
    failures P (a.length*k+r) x ≤ ((2^n)^a.length-1)^k * (2^n)^r := by
  induction k generalizing x with
  | zero =>
    rw [Nat.mul_zero,Nat.zero_add,Nat.pow_zero,Nat.one_mul,← card]
    exact List.length_filter_le _ _
  | succ k ih =>
    rw [Nat.mul_succ,Nat.add_comm _ a.length,Nat.add_assoc,part]
    let f := fun w : Word n => failures P (a.length*k+r) (x ++ w)
    obtain ⟨ys,ly,sy,_⟩ := partial_sum f _ ((complete a _).mpr rfl)
    have z : f a = 0 := by
      unfold f failures
      rw [List.filter_eq_nil_iff.mpr (by
        intro u _
        exact fun no => (of_decide_eq_true no) (ha x u))]
      rfl
    have aux := sum_bound f ys (m:=((2^n)^a.length-1)^k * (2^n)^r) (fun w => ih _)
    rw [card] at ly
    rw [show ys.length = (2^n)^a.length-1 by omega] at aux
    rw [sy,z,Nat.zero_add,Nat.pow_succ,Nat.mul_comm _ ((2^n)^a.length-1),Nat.mul_assoc]
    exact aux

theorem enough (P : Word n → Prop) (a : Word n) (ha : ∀ x u, P (x ++ a ++ u)) :
    full P := by
  intro m
  let B := (2^n)^a.length
  let k := m*B
  refine ⟨a.length*k,?_⟩
  intro j hj
  obtain ⟨r,rfl⟩ := Nat.exists_eq_add_of_le hj
  apply Nat.le_trans (Nat.mul_le_mul_left m (decay P a ha k r _))
  rw [Nat.pow_add,Nat.pow_mul (2^n) a.length k,← Nat.mul_assoc]
  apply Nat.mul_le_mul_right
  have pos : 0 < B := Nat.pow_pos (Nat.two_pow_pos _)
  apply Nat.le_of_mul_le_mul_left _ pos
  rw [← Nat.mul_assoc,Nat.mul_comm B m]
  exact Nat.le_trans (Nat.mul_le_mul_right _ (Nat.le_add_right k B)) (Machine.bernoulli B k pos)

theorem criterion (g : Graph n) (h : Nat) (x : Machine.State n) :
    full (fun v => quiet g h (runG g v x)) ↔ accessible g h x := by
  refine ⟨fun p => necessary _ p,fun p => ?_⟩
  obtain ⟨a,ha⟩ := (synchronize g h x).mp p
  apply enough _ a
  intro v u
  rw [catG g (v ++ a)]
  exact hereditary _ _ _ (ha v) u

theorem evenColumn (g : Graph n) (i : Fin n) (even : ∀ j, 2 ∣ g j i)
    (h : Nat) (pos : 0 < h) (w : Word n) :
    ¬quiet g h (runG g w (Machine.frame n)) := by
  have p (d : Vec n) (x : Machine.State n) (k : Nat) :
      pre g d x k i (Machine.origin n) % 2 = x i (Machine.origin n) % 2 := by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [pre]; split
      · rename_i hk
        let j : Fin n := ⟨k,hk⟩
        have e : Machine.putAt (Machine.origin n) j 0 = Machine.origin n := by funext l; simp [Machine.putAt,Machine.origin]
        change (pre g d x k i (Machine.putAt (Machine.origin n) j 0) + g j i * _) % 2 = _
        rw [e,Nat.add_mod,Nat.mod_eq_zero_of_dvd (Nat.dvd_mul_right_of_dvd (even j) _),
          Nat.add_zero,Nat.mod_mod,ih]
      · rfl
  have q (v : Word n) (x : Machine.State n) :
      runG g v x i (Machine.origin n) % 2 = x i (Machine.origin n) % 2 := by
    induction v generalizing x with
    | nil => rfl
    | cons d v ih => exact (ih (pre g d x n)).trans (p d x n)
  intro a
  have b := Nat.mod_eq_zero_of_dvd (Nat.dvd_trans
    (Nat.pow_dvd_pow 2 (show 1 ≤ h by omega)) (a [] nilv i))
  change pre g nilv (runG g w (Machine.frame n)) i.val i (Machine.origin n) % 2 = 0 at b
  rw [p,q] at b
  simp [Machine.frame,Machine.origin] at b
end Gasket.Network
