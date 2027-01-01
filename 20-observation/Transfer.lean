import Reach

/- Reconstructed source. Run verify.sh to obtain a receipt for this version. -/
namespace Fold

theorem decoded (a b : Bool) (v : Bits) :
    ((a ^^ (b ^^ parity v)) ^^ parity (v ++ [a])) = b := by
  rw [pApp]
  cases a <;> cases b <;> cases parity v <;> rfl

def undo (u v : Bits) (o a : Bool) : State :=
  (a :: u, (o ^^ parity (v ++ [a])) :: v)

theorem undoLeft (u v : Bits) (a b : Bool) :
    undo u v (a ^^ (b ^^ parity v)) a = (a::u,b::v) := by
  simp only [undo, decoded]

def star (n : Nat) (o : Bool) (f : Bits → Int) : Prop :=
  ∀ z : Bits, z.length = n+1 →
    f z + f ((o ^^ parity z) :: Z n) = 0

-- Child output gate zero gives two center loops.
theorem kernelOff (n : Nat) (f : Bits → Int) (h : star n false f) :
    ∀ z : Bits, z.length = n+1 → f z = 0 := by
  have loop (a : Bool) : f (a :: Z n) = 0 := by
    have eq := h (a :: Z n) (by simp [Z])
    cases a <;> simp [parity] at eq <;> omega
  intro z hz
  have eq := h z hz
  rw [loop] at eq
  omega

-- At gate one the kernel is precisely a single alternating sign.
theorem kernelOn (n : Nat) (f : Bits → Int) :
    star n true f ↔ ∀ z : Bits, z.length = n+1 →
      f z = if parity z then -f (false :: Z n) else f (false :: Z n) := by
  constructor
  · intro h z hz
    have cen := h (false :: Z n) (by simp [Z])
    have eq := h z hz
    simp [parity] at cen
    cases e : parity z <;> simp [e] at eq ⊢ <;> omega
  · intro h z hz
    have a := h z hz
    have b := h ((true ^^ parity z) :: Z n) (by simp [Z])
    cases e : parity z <;> simp [parity, e] at a b ⊢ <;> omega

def advance (x : Bits) (o : Bool) := x.tail ++ [o]
def traceX : Bits → Bits → Bits
| x, [] => x
| x, a :: as => traceX (advance x a) as

theorem shiftTrace (x u w : Bits) (h : x.length = w.length) :
    traceX (x ++ u) w = u ++ w := by
  induction w generalizing x u with
  | nil =>
    cases x <;> simp_all [traceX]
  | cons a w ih =>
    cases x with
    | nil => simp at h
    | cons b x =>
      have hw : x.length = w.length := Nat.succ.inj h
      change traceX ((x ++ u) ++ [a]) w = _
      rw [List.append_assoc, ih x (u ++ [a]) hw, List.append_assoc]
      rfl

theorem remember (x w : Bits) (h : x.length = w.length) :
    traceX x w = w := by
  simpa using shiftTrace x [] w h

end Fold
