import Std
namespace Gasket.Sheet
abbrev Jet := Nat → Nat
def X (f : Jet) : Jet
| 0 => 0
| r+1 => X f r + f r
def moment (f : Jet) : Nat → Jet
| 0 => f
| j+1 => X (moment f j)
def atCell (f : Jet) (r : Nat) : Jet := fun j => moment f j r
def shift (x : Jet) : Jet := fun j => x (j+1)
def plus (x y : Jet) : Jet := fun j => x j + y j

/-- A false branch copies the face. A true branch adds the strict
predecessor prefix and includes the current predecessor at the right child. -/
def child (b : Bool) (f : Jet) : Jet := fun i =>
  if b then X f (i/2) + (if i%2 = 1 then f (i/2) else 0) else f (i/2)

def row (b : Bool) : Nat → Bool → Jet → Nat
| 0, e, x => if b then x 1 + (if e then x 0 else 0) else x 0
| j+1, e, x => row b j false (shift x) + row b j true (shift x) +
    (if e then row b j false x else 0)

theorem additive (b : Bool) (j : Nat) (e : Bool) (x y : Jet) :
    row b j e (plus x y) = row b j e x + row b j e y := by
  induction j generalizing e x y with
  | zero => cases b <;> cases e <;> simp [row,plus] <;> omega
  | succ j ih =>
    have h : shift (plus x y) = plus (shift x) (shift y) := rfl
    cases e <;> simp only [row,h,ih,ite_true,Bool.false_eq_true,ite_false] <;> omega

theorem null (b : Bool) (j : Nat) (e : Bool) : row b j e (fun _ => 0) = 0 := by
  have h := additive b j e (fun _ => 0) (fun _ => 0)
  unfold plus at h
  simp at h
  exact h

theorem double (b : Bool) (f : Jet) (j r : Nat) :
    moment (child b f) j (2*r) = row b j false (atCell f r) ∧
    moment (child b f) j (2*r+1) = row b j true (atCell f r) := by
  induction j generalizing r with
  | zero =>
    have d : (2*r+1)/2 = r := by omega
    have m : (2*r+1)%2 = 1 := by omega
    cases b <;> simp [moment,child,d,m,row,atCell]
  | succ j ih =>
    have left (k : Nat) : moment (child b f) (j+1) (2*k) =
        row b j false (shift (atCell f k)) + row b j true (shift (atCell f k)) := by
      induction k with
      | zero =>
        have z : shift (atCell f 0) = fun _ => 0 := by funext i; rfl
        rw [z,null,null]; rfl
      | succ k hk =>
        have next : shift (atCell f (k+1)) = plus (shift (atCell f k)) (atCell f k) := by
          funext i; rfl
        rw [next,additive,additive,show 2*(k+1) = 2*k+1+1 by omega]
        rw [moment] at hk ⊢
        rw [X,X,hk,(ih k).1,(ih k).2]
        omega
    constructor
    · simpa [row] using left r
    · have h := left r
      rw [moment] at h ⊢
      rw [X,h,(ih r).1]; rfl

theorem X_add (f g : Jet) (r : Nat) : X (plus f g) r = X f r + X g r := by
  induction r with
  | zero => rfl
  | succ r ih => rw [X,X,X,ih]; unfold plus; omega

theorem moment_add (f g : Jet) (j : Nat) :
    moment (plus f g) j = plus (moment f j) (moment g j) := by
  induction j with
  | zero => rfl
  | succ j ih => rw [moment,ih]; exact funext (X_add _ _)

theorem sheet (f g : Jet) (j r : Nat) (e : Bool) :
    moment (plus (child false f) (child true g)) j (2*r + e.toNat) =
      row false j e (atCell f r) + row true j e (atCell g r) := by
  rw [moment_add]
  unfold plus
  cases e
  · simp only [Bool.toNat_false,Nat.add_zero,(double false f j r).1,(double true g j r).1]
  · simp only [Bool.toNat_true,(double false f j r).2,(double true g j r).2]

def offset (b : Bool) := b.toNat
theorem leading (b : Bool) (j : Nat) (e : Bool) (x : Jet) (m : Nat)
    (lo : ∀ i, i < j + offset b → m ∣ x i) :
    ∃ q, row b j e x = 2^j * x (j + offset b) + m*q := by
  induction j generalizing e x with
  | zero =>
    cases b
    · exact ⟨0,by simp [row,offset]⟩
    · obtain ⟨k,hk⟩ := lo 0 (by decide)
      cases e
      · exact ⟨0,by simp [row,offset]⟩
      · exact ⟨k,by simp [row,offset,hk]⟩
  | succ j ih =>
    have hs (i) (h : i < j + offset b) : m ∣ shift x i := lo _ (by omega)
    obtain ⟨a,ha⟩ := ih false (shift x) hs
    obtain ⟨c,hc⟩ := ih true (shift x) hs
    obtain ⟨d,hd⟩ := ih false x (fun i h => lo i (by omega))
    obtain ⟨u,hu⟩ := lo (j + offset b) (by omega)
    have dv : m ∣ row b j false x := by
      rw [hd,hu]
      exact Nat.dvd_add (by rw [← Nat.mul_assoc,Nat.mul_comm _ m,Nat.mul_assoc]; exact Nat.dvd_mul_right _ _) (Nat.dvd_mul_right _ _)
    obtain ⟨v,hv⟩ := dv
    refine ⟨a+c+(if e then v else 0),?_⟩
    rw [row,ha,hc,hv,Nat.pow_succ]
    unfold shift
    rw [show j+offset b+1 = j+1+offset b by omega, Nat.mul_comm (2^j) 2,Nat.mul_assoc]
    cases e <;> simp only [ite_true,Bool.false_eq_true,ite_false,Nat.mul_add,Nat.mul_zero] <;> omega

def tri : Nat → Nat
| 0 => 0
| j+1 => tri j + j

theorem mono {a b : Nat} (h : a ≤ b) : tri a ≤ tri b := by
  induction h with
  | refl => exact Nat.le_refl _
  | step _ ih => rw [tri]; omega

/-- U is the unvisited donor weight, V the unvisited recipient weight.
The shift cost s is one for a dormant copy and zero for an advance. -/
theorem weighted (b : Bool) (s U V h j : Nat) (e : Bool) (x : Jet)
    (cost : offset b + s ≤ 1) (base : U ≤ V)
    (hx : ∀ i, 2^(h-(U+tri (i+s))) ∣ x i) :
    2^(h-(V+tri j)) ∣ row b j e x := by
  have low (i : Nat) (hi : i < j + offset b) : 2^(h-(V+tri j)) ∣ x i := by
    have t := mono (a:=i+s) (b:=j) (by omega)
    exact Nat.dvd_trans (Nat.pow_dvd_pow _ (by omega)) (hx i)
  obtain ⟨q,hq⟩ := leading b j e x _ low
  rw [hq]
  apply Nat.dvd_add _ (Nat.dvd_mul_right _ _)
  have t := mono (a:=j+offset b+s) (b:=j+1) (by omega)
  rw [tri] at t
  have a := Nat.mul_dvd_mul_left (2^j) (hx (j+offset b))
  rw [← Nat.pow_add] at a
  exact Nat.dvd_trans (Nat.pow_dvd_pow _ (by omega)) a

theorem contraction (b : Bool) (j : Nat) (e : Bool) (x : Jet)
    (lo : ∀ i, i ≤ j/2 + offset b → 2 ∣ x i) : 2 ∣ row b j e x := by
  induction j using Nat.strongRecOn generalizing e x with
  | ind j ih =>
    match j with
    | 0 =>
      have h := lo (offset b) (by omega)
      have z := lo 0 (by omega)
      cases b <;> cases e <;> simp [row,offset] at * <;> first | assumption | exact Nat.dvd_add h z
    | 1 =>
      have z := lo 0 (by omega)
      have one : b = true → 2 ∣ x 1 := by intro u; subst b; exact lo 1 (by decide)
      cases b <;> cases e <;> simp [row,shift] at * <;> omega
    | k+2 =>
      have a : 2 ∣ row b k false (shift x) :=
        ih k (by omega) false (shift x) (fun i hi => lo (i+1) (by omega))
      have c := ih (k+1) (by omega) false x (fun i hi => lo i (by omega))
      rw [row]
      apply Nat.dvd_add
      · simp only [row]
        simp only [ite_true,Bool.false_eq_true,ite_false]
        omega
      · cases e <;> simp [c]
end Gasket.Sheet
