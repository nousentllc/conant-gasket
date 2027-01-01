import Grid
import Criterion
namespace Gasket.Network
open Settlement Grid Sheet
variable {n : Nat}

def visitG (g : Graph n) (j : Fin n) (e : Bool) (s : Cell n) : Cell n :=
  (fun l q => act j (child false) (s.1 l) q +
    g j l * act j (child true) (s.1 j) q,Machine.putAt s.2 j (2*s.2 j + e.toNat))

theorem exactStep (g : Graph n) (j : Fin n) (e : Bool) (s : Cell n) :
    observe (visitG g j e s) = step g j e (observe s) := by
  funext l y
  have a (q : Machine.Orders n) (f u : Field n) :
      jet q (addF f u) y = jet q f y + jet q u y := by
    unfold jet; rw [plus_multi]; rfl
  have scale (q : Machine.Orders n) (f u : Field n) (m : Nat) :
      jet q (fun p => f p + m * u p) y = jet q f y + m * jet q u y := by
    induction m with
    | zero => simp
    | succ m ih =>
      have eq : (fun p => f p + (m+1) * u p) = addF (fun p => f p + m * u p) u := by
        funext p; simp [addF,Nat.succ_mul,Nat.add_assoc]
      rw [eq,a,ih,Nat.succ_mul,Nat.add_assoc]
  simp only [observe,visitG,step,scale,transport]

def prefixG (g : Graph n) (d : Vec n) (s : Cell n) : Nat → Cell n
| 0 => s
| r+1 => if h : r<n then visitG g ⟨r,h⟩ (d ⟨r,h⟩) (prefixG g d s r) else s

def grid (g : Graph n) (w : Word n) (s : Cell n) :=
  w.foldl (fun t d => prefixG g d t n) s

theorem exactPrefix (g : Graph n) (d : Vec n) (s : Cell n) (j : Nat) :
    observe (prefixG g d s j) = pre g d (observe s) j := by
  induction j with
  | zero => rfl
  | succ j ih => rw [prefixG,pre]; split <;> simp [exactStep,ih]

theorem exactBoard (g : Graph n) (w : Word n) (s : Cell n) :
    observe (grid g w s) = runG g w (observe s) := by
  induction w generalizing s with
  | nil => rfl
  | cons d w ih =>
    change observe (grid g w (prefixG g d s n)) = runG g w (pre g d (observe s) n)
    rw [ih,exactPrefix]

def silent (g : Graph n) (h : Nat) (s : Cell n) :=
  ∀ (w : Word n) (d : Vec n) (j : Fin n),
    2^h ∣ color (prefixG g d (grid g w s) j.val) j

theorem bridge (g : Graph n) (h : Nat) (s : Cell n) :
    silent g h s ↔ quiet g h (observe s) := by
  have val (t : Cell n) (j : Fin n) : color t j = observe t j (Machine.origin n) :=
    (trivial_row _ _ _).symm
  simp only [silent,val,exactPrefix,exactBoard,quiet,out]

theorem classification (g : Graph n) (h : Nat) (s : Cell n) :
    (full (fun v => silent g h (grid g v s)) ↔
      ∀ a, ∃ b, silent g h (grid g (a ++ b) s)) ∧
    (full (fun v => silent g h (grid g v s)) ↔
      ∃ b, ∀ a, silent g h (grid g (a ++ b) s)) := by
  have eq : (fun v => silent g h (grid g v s)) =
      (fun v => quiet g h (runG g v (observe s))) := by
    funext v; rw [bridge,exactBoard]
  rw [eq]
  simp only [bridge,exactBoard]
  exact ⟨criterion _ _ _,(criterion _ _ _).trans (synchronize _ _ _)⟩

theorem obstruction (g : Graph n) (i : Fin n) (even : ∀ j, 2 ∣ g j i)
    (h : Nat) (pos : 0 < h) (w : Word n) :
    ¬silent g h (grid g w (blank n)) := by
  rw [bridge,exactBoard,framed]
  exact evenColumn g i even h pos w
end Gasket.Network
