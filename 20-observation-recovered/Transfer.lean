import Reach
namespace Fold

-- y as a list, e the leading unit of a list of length n+1.
def anchor (b : Bool) (n : Nat) : Bits := b :: Z n

def undo (x : Bits) (o : Bool) (z : Bits) (a : Bool) : State :=
  (a::x,(o ^^ parity (z++[a]))::z)

theorem decoded (x : Bits) (o : Bool) (z : Bits) (a : Bool) :
    out (undo x o z a) = o ∧
    turn (undo x o z a) = (x++[o],z++[a]) ∧
    reset (undo x o z a) = (x++[o],anchor (o ^^ parity (z++[a])) z.length) := by
  simp only [undo,out,parity,pApp,reset,turn,List.headD_cons,anchor]
  cases a <;> cases o <;> cases parity z <;> simp

theorem undoLeft (a b : Bool) (x y : Bits) :
    undo x (out (a::x,b::y)) y a = (a::x,b::y) := by
  simp only [undo,out,parity,pApp,List.headD_cons]
  cases a <;> cases b <;> cases parity y <;> rfl

def zeroLift (n : Nat) (o : Bool) (f : Bits → Int) :=
  ∀ y : Bits, y.length = n+1 → f y + f (anchor (o ^^ parity y) n) = 0

theorem kernelOff (n : Nat) (f : Bits → Int) :
    zeroLift n false f ↔ ∀ y : Bits, y.length = n+1 → f y = 0 := by
  constructor
  · intro h y e
    have p := h (anchor false n) (by simp [anchor])
    have q := h (anchor true n) (by simp [anchor])
    have r := h y e
    simp [anchor,parity] at p q r
    cases t : parity y <;> rw [t] at r <;> omega
  · intro h y e
    rw [h y e,h _ (by simp [anchor])]
    rfl

theorem kernelOn (n : Nat) (f : Bits → Int) :
    zeroLift n true f ↔
    ∀ y : Bits, y.length = n+1 → f y = if parity y then -f (anchor false n) else f (anchor false n) := by
  constructor
  · intro h y e
    have p := h (anchor false n) (by simp [anchor])
    have r := h y e
    simp [anchor,parity] at p r ⊢
    cases t : parity y <;> simp [t] at r ⊢ <;> omega
  · intro h y e
    rw [h y e,h (anchor (true ^^ parity y) n) (by simp [anchor])]
    cases t : parity y <;> simp [anchor,parity] <;> omega

inductive Trace : State → Bits → State → Prop
| nil (i : State) : Trace i [] i
| step {s t : State} {w : Bits} (b : Bool)
    (h : Trace (if b then turn s else reset s) w t) : Trace s (out s::w) t

theorem shiftTrace (p z w : Bits) (t : State) (y : Bits)
    (le : w.length ≤ p.length) (hy : y ≠ [])
    (h : Trace (p++z,y) w t) :
    t.1 = p.drop w.length ++ z ++ w ∧ t.2 ≠ [] := by
  induction w generalizing p z y with
  | nil => cases h; simp [hy]
  | cons a w ih =>
    cases p with
    | nil => simp at le
    | cons x p =>
      cases y with
      | nil => contradiction
      | cons b y =>
        cases h with
        | step c r =>
          let u := x ^^ (b ^^ parity y)
          have k : Trace (p++(z++[u]),if c then y++[x] else b::Z y.length) w t := by
            cases c <;> simpa [u,turn,reset,List.append_assoc] using r
          have e := ih p (z++[u]) _ (by simp at le;omega) (by cases c <;> simp) k
          simpa [u,List.append_assoc,out,parity] using e

theorem remember (x y w : Bits) (t : State) (hw : w.length = x.length) (hy : y ≠ [])
    (h : Trace (x,y) w t) : t.1 = w := by
  have r := (shiftTrace x [] w t y (by omega) hy (by simpa using h)).1
  simpa [hw] using r
end Fold
