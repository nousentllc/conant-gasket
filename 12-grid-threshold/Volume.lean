import Threshold
import Cylinders
namespace Gasket.Machine
open Settlement Cylinders Classical
variable {n : Nat}
noncomputable def number (r : Nat) (x : State n) (p : State n → Prop) :=
  ((words n r).filter fun w => decide (p (play w x))).length

theorem part (l k : Nat) (x : State n) (p : State n → Prop) :
    number (l+k) x p =
    ((words n l).map (fun a => number k (play a x) p)).sum := by
  simp only [number,blocks n l k,List.filter_flatMap,List.length_flatMap,
    List.filter_map,List.length_map,Function.comp_def,Machine.cat]

theorem cylinder {a : Word n} {x : State n} {p : State n → Prop}
    (h : ∀ u, p (play (a ++ u) x)) (k : Nat) :
    (2^n)^k ≤ number (a.length+k) x p := by
  rw [part]
  let f := fun w : Word n => number k (play w x) p
  obtain ⟨ys,_,sy,_⟩ := partial_sum f _ ((complete a _).mpr rfl)
  have z : f a = (2^n)^k := by
    unfold f number
    rw [List.filter_eq_self.mpr (by intro w _; rw [← Machine.cat]; simp [h]),card]
  rw [sy,z]; omega

def miss (h : Nat) (x : State n) := ¬bubble h x

theorem decay (a : Word n) (h : Nat) (ha : ∀ x, bubble h (play a x))
    (k r : Nat) (x : State n) :
    number (a.length*k+r) x (miss h) ≤ ((2^n)^a.length-1)^k * (2^n)^r := by
  induction k generalizing x with
  | zero =>
    rw [Nat.mul_zero,Nat.zero_add,Nat.pow_zero,Nat.one_mul,← card]
    exact List.length_filter_le _ _
  | succ k ih =>
    rw [Nat.mul_succ,Nat.add_comm _ a.length,Nat.add_assoc,part]
    let f := fun w : Word n => number (a.length*k+r) (play w x) (miss h)
    obtain ⟨ys,ly,sy,_⟩ := partial_sum f _ ((complete a _).mpr rfl)
    have z : f a = 0 := by
      unfold f number
      rw [List.filter_eq_nil_iff.mpr (by
        intro u _
        exact fun no => (of_decide_eq_true no) (hereditary (ha x) u))]
      rfl
    have aux := sum_bound f ys (m:=((2^n)^a.length-1)^k * (2^n)^r) (fun w => ih _)
    rw [card] at ly
    rw [show ys.length = (2^n)^a.length-1 by omega] at aux
    rw [sy,z,Nat.zero_add,Nat.pow_succ,Nat.mul_comm _ ((2^n)^a.length-1),Nat.mul_assoc]
    exact aux

theorem bernoulli (b k : Nat) (_pos : 0 < b) : (k+b)*(b-1)^k ≤ b*b^k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.pow_succ,Nat.pow_succ,← Nat.mul_assoc b]
    apply Nat.le_trans _ (Nat.mul_le_mul_right b ih)
    rw [Nat.mul_comm ((b-1)^k),← Nat.mul_assoc, Nat.mul_right_comm (k+b)]
    apply Nat.mul_le_mul_right
    rw [show k+1+b = k+b+1 by omega,Nat.mul_sub,Nat.mul_one,Nat.succ_mul]
    omega

/-- Vanishing missed proportion, stated with integer test denominators. -/
def full (h n : Nat) := ∀ m : Nat, ∃ N : Nat, ∀ j ≥ N,
  m * number j (frame n) (miss h) ≤ (2^n)^j

theorem full_iff (hn : 2 ≤ n) (h : Nat) : full h n ↔ h ≤ n := by
  obtain ⟨⟨a,ha⟩,b,c,_,_,hc⟩ := threshold hn
  constructor
  · intro f
    apply Classical.byContradiction
    intro no
    obtain ⟨N,H⟩ := f ((2^n)^c.length+1)
    have q : ∀ u, miss h (play (c ++ u) (frame n)) := by
      intro u hh
      exact hc u (fun w d i => Nat.dvd_trans (Nat.pow_dvd_pow 2 (by omega)) (hh w d i))
    have z := Nat.le_trans (Nat.mul_le_mul_left _ (cylinder q N)) (H (c.length+N) (by omega))
    rw [Nat.pow_add,Nat.succ_mul] at z
    have pos := Nat.pow_pos (Nat.two_pow_pos n) (n:=N)
    omega
  · intro le m
    have low (x : State n) : bubble h (play a x) :=
      fun w d i => Nat.dvd_trans (Nat.pow_dvd_pow 2 le) (ha x w d i)
    let B := (2^n)^a.length
    let k := m*B
    refine ⟨a.length*k,?_⟩
    intro j hj
    obtain ⟨r,rfl⟩ := Nat.exists_eq_add_of_le hj
    apply Nat.le_trans (Nat.mul_le_mul_left m (decay a h low k r _))
    rw [Nat.pow_add,Nat.pow_mul (2^n) a.length k,← Nat.mul_assoc]
    apply Nat.mul_le_mul_right
    have pos : 0 < B := Nat.pow_pos (Nat.two_pow_pos _)
    apply Nat.le_of_mul_le_mul_left _ pos
    rw [← Nat.mul_assoc,Nat.mul_comm B m]
    exact Nat.le_trans (Nat.mul_le_mul_right _ (Nat.le_add_right k B)) (bernoulli B k pos)

theorem positive (hn : 2 ≤ n) :
    ∃ l : Nat, ∀ k, (2^n)^k ≤ number (l+k) (frame n) (bubble (n+1)) ∧
                    (2^n)^k ≤ number (l+k) (frame n) (miss (n+1)) := by
  obtain ⟨_,a,b,eq,ha,hb⟩ := threshold hn
  exact ⟨a.length,fun k => ⟨cylinder ha k,by rw [eq]; exact cylinder (p:=miss _) hb k⟩⟩
end Gasket.Machine
