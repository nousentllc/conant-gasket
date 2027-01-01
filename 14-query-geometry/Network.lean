import Volume
namespace Gasket.Network
open Machine Settlement Sheet
variable {n : Nat}
abbrev Graph (n : Nat) := Fin n → Fin n → Nat
def step (g : Graph n) (j : Fin n) (e : Bool) (x : State n) : State n :=
  fun l y => row false (y j) e (fun r => x l (putAt y j r)) +
    g j l * row true (y j) e (fun r => x j (putAt y j r))

def pre (g : Graph n) (d : Vec n) (x : State n) : Nat → State n
| 0 => x
| r+1 => if h : r<n then step g ⟨r,h⟩ (d ⟨r,h⟩) (pre g d x r) else x

def runG (g : Graph n) (w : Word n) (x : State n) :=
  w.foldl (fun s d => pre g d s n) x

theorem catG (g : Graph n) (a b : Word n) (x : State n) :
    runG g (a ++ b) x = runG g b (runG g a x) := List.foldl_append

def cost (y : Orders n) := sum fun i => tri (y i)
def small (h : Nat) (x : State n) := ∀ l y, 2^(h-cost y) ∣ x l y

theorem preserve (g : Graph n) (k : Fin n) (e : Bool) (x : State n) (h : Nat)
    (hx : small h x) : small h (step g k e x) := by
  intro l y
  let t := sum fun i => if i = k then 0 else tri (y i)
  have eq (r : Nat) : cost (putAt y k r) = t + tri r := by
    unfold cost
    rw [take_out _ k]
    simp only [putAt,ite_true]
    congr 2
    funext i; by_cases a : i=k <;> simp [a]
  have bound (b : Bool) (u : Fin n) :
      2^(h-cost y) ∣ row b (y k) e (fun r => x u (putAt y k r)) := by
    have a (r : Nat) := hx u (putAt y k r)
    simp only [eq] at a
    unfold cost
    rw [take_out _ k]
    exact weighted b 0 t t h (y k) e _ (by cases b <;> decide) (by omega) a
  exact Nat.dvd_add (bound false l) (Nat.dvd_mul_left_of_dvd (bound true k) _)

theorem preSmall (g : Graph n) (d : Vec n) (x : State n) (h : Nat) (p : small h x)
    (j : Nat) : small h (pre g d x j) := by
  induction j with
  | zero => exact p
  | succ j ih => rw [pre]; split; exact preserve _ _ _ _ _ ih; exact p

theorem runSmall (g : Graph n) (w : Word n) (x : State n) (h : Nat) (p : small h x) :
    small h (runG g w x) := by
  induction w generalizing x with
  | nil => exact p
  | cons d w ih => exact ih _ (preSmall _ _ _ _ p _)

theorem preAdd (g : Graph n) (d : Vec n) (x y : State n) (j : Nat) :
    pre g d (addS x y) j = addS (pre g d x j) (pre g d y j) := by
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [pre,pre,pre]
    split
    · rw [ih]
      funext l a
      have eq (i k : Fin n) (s t : State n) : (fun r => addS s t i (putAt a k r)) =
          plus (fun r => s i (putAt a k r)) (fun r => t i (putAt a k r)) := rfl
      unfold step
      simp only [eq,Sheet.additive,Nat.mul_add]
      simp only [addS]
      omega
    · rfl

theorem runAdd (g : Graph n) (w : Word n) (x y : State n) :
    runG g w (addS x y) = addS (runG g w x) (runG g w y) := by
  induction w generalizing x y with
  | nil => rfl
  | cons d w ih =>
    change runG g w (pre g d (addS x y) n) = _
    rw [preAdd,ih]; rfl

def out (g : Graph n) (x : State n) (w : Word n) (d : Vec n) (j : Fin n) :=
  pre g d (runG g w x) j.val j (origin n)
def quiet (g : Graph n) (h : Nat) (x : State n) :=
  ∀ w d j, 2^h ∣ out g x w d j

theorem invisible (g : Graph n) (h : Nat) (x : State n) (p : small h x) : quiet g h x := by
  intro w d j
  have z (l : List (Fin n)) : (l.map (fun _ => 0 : Fin n → Nat)).sum = 0 := by
    induction l <;> simp_all
  simpa [out,cost,sum,origin,tri,z] using
    preSmall g d _ h (runSmall g w x h p) j.val j (origin n)

def trim (h : Nat) (x : State n) : State n :=
  fun l y => x l y % 2^(h-cost y)

theorem sound (g : Graph n) (h : Nat) (x : State n) (w : Word n) (d : Vec n) (j : Fin n) :
    out g x w d j % 2^h = out g (trim h x) w d j % 2^h := by
  let t : State n := fun l y => 2^(h-cost y) * (x l y / 2^(h-cost y))
  have e : x = addS (trim h x) t := by
    funext l y; exact (Nat.mod_add_div _ _).symm
  have b := invisible g h t (fun _ _ => Nat.dvd_mul_right _ _) w d j
  unfold out at *
  conv => lhs; rw [e,runAdd,preAdd,addS]
  rw [Nat.add_mod,Nat.mod_eq_zero_of_dvd b,Nat.add_zero,Nat.mod_mod]

theorem hereditary (g : Graph n) (h : Nat) (x : State n) (q : quiet g h x) (a : Word n) :
    quiet g h (runG g a x) := by
  intro w d j; unfold out; rw [← catG]; exact q _ _ _

theorem future (g : Graph n) (h : Nat) (x y : State n) (eq : trim h x = trim h y)
    (v : Word n) : quiet g h (runG g v x) ↔ quiet g h (runG g v y) := by
  have z (w : Word n) (d : Vec n) (j : Fin n) :
      out g x (v ++ w) d j % 2^h = out g y (v ++ w) d j % 2^h := by
    rw [sound g h x,sound g h y,eq]
  unfold quiet out
  simp only [← catG,Nat.dvd_iff_mod_eq_zero]
  unfold out at z
  simp only [z]
end Gasket.Network
