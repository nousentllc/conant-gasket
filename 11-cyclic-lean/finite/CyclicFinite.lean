import Std
namespace CyclicFinite
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000
/-- Mask of n consecutive low bits. -/
def low (n : Nat) := (1 <<< n) - 1
/-- Repeat the base pattern in disjoint slots using a binary recursion.
This avoids large natural divisions in external proof checkers. -/
def tile (stride x : Nat) : Nat → Nat
  | 0 => 0
  | k+1 =>
    let h := (k+1)/2
    let a := tile stride x h
    let twice := a ||| (a <<< (stride*h))
    if (k+1)%2 == 0 then twice else twice ||| (x <<< (stride*k))
termination_by k => k
decreasing_by omega

def count (d : Nat) := d * 3^d
/- Each field has 3^d coordinates in lexicographic order. The last is the
all-twos index of field D. Each coordinate stores w parallel columns.
At axis j, r bits separate orders 0,1,2. The copy rows are (a,e*a,b)
on input (a,b,c). In field j add the predecessor rows
(e*u+v,(1+e)*v,e*v+w) on its input (u,v,w), over F₂.
All field and axis indices in the code start at zero. -/
def step (d w j e x : Nat) : Nat :=
  let f := 3^d * w
  let r := 3^(d-1-j) * w
  let mask := tile (3*r) (low r) (d*3^j)
  let target := ((x >>> (((j+d-1)%d)*f)) &&& low f) <<< (j*f)
  let a := x &&& mask
  let b := x &&& (mask <<< r)
  let c := target &&& mask
  let t := target &&& (mask <<< r)
  let u := target &&& (mask <<< (2*r))
  let h := if e == 0 then t else c ^^^ (a <<< r) ^^^ (t <<< r)
  a ^^^ (b <<< r) ^^^ (t >>> r) ^^^ u ^^^ h

def run (d w : Nat) (word : List Nat) (x : Nat) :=
  (word.foldl (fun p e => ((p.1+1)%d, step d w p.1 e p.2)) (0, x)).2

/-- One-hot columns of the n by n identity, in row-major order. -/
def ident (n : Nat) := tile (n+1) 1 n

/-- Only the coordinate of multi-index 0 in each field is set. -/
def frame (d : Nat) := tile (3^d) 1 d

/-- The binary transfer matrix with all input basis vectors packed as lanes. -/
def transfer (d : Nat) (w : List Nat) : Nat :=
  run d (count d) w (ident (count d))

/-- Dot product over F₂ of bits in one packed row against input x. -/
def dot (M base : Nat) (x : Nat → Bool) : Nat → Bool
  | 0 => false
  | i+1 => dot M base x i ^^ (M.testBit (base+i) && x i)

def coord (n M : Nat) (x : Nat → Bool) (i : Nat) := dot M (i*n) x n
def basis (j i : Nat) : Bool := decide (i = j)

/-- The image of every vector is supported only on z, and z maps to z. -/
def RankOne (n M : Nat) : Prop :=
  (∀ x : Nat → Bool, ∀ i : Nat, i < n-1 → coord n M x i = false) ∧
  coord n M (basis (n-1)) (n-1) = true

theorem dot_below (M base k : Nat) (x : Nat → Bool)
    (h : ∀ i, i < k → M.testBit (base+i) = false) : dot M base x k = false := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [dot, ih (fun i hi => h i (by omega)), h k (by omega)]
    rfl

theorem dot_before (M base j k : Nat) (h : k ≤ j) :
    dot M base (basis j) k = false := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have e : basis j k = false := by
      simp [basis, show k ≠ j by omega]
    rw [dot, ih (by omega), e]
    simp

theorem rank_from_last (n M row : Nat) (pos : 0 < n)
    (last : M = row <<< ((n-1)*n)) (hit : row.testBit (n-1) = true) :
    RankOne n M := by
  constructor
  · intro x i hi
    apply dot_below
    intro j hj
    have le := Nat.mul_le_mul_right n (show i+1 ≤ n-1 by omega)
    rw [Nat.succ_mul] at le
    have lt : i*n+j < (n-1)*n := by omega
    rw [last, Nat.testBit_shiftLeft]
    simp [Nat.not_le_of_lt lt]
  · cases n with
    | zero => omega
    | succ n =>
      simp only [coord, Nat.add_sub_cancel, dot, dot_before _ _ n n (Nat.le_refl n), Bool.false_xor]
      rw [last, Nat.testBit_shiftLeft]
      simp [basis] at hit ⊢
      exact hit

/-- Both witnesses use one prefix sweep followed by the same settling word.
We separately check the scalar run on the corner to avoid an encoding assumption. -/
def Paths (d : Nat) (w left right : List Nat) : Prop :=
  (1 < d ∧ w.length % d = 0 ∧ left.length = d ∧ right.length = d) ∧
  (w ++ left ++ right).all (fun e => e < 2) = true ∧
  run d 1 w (1 <<< (count d - 1)) = 1 <<< (count d - 1) ∧
  run d 1 (left ++ w) (frame d) = 0 ∧
  run d 1 (right ++ w) (frame d) = 1 <<< (count d - 1)

def Settles (d : Nat) (w left right : List Nat) : Prop :=
  RankOne (count d) (transfer d w) ∧ Paths d w left right

def Check (d : Nat) (w left right : List Nat) : Prop :=
  let n := count d
  let M := transfer d w
  let r := (n-1)*n
  let top := M >>> r
  0 < n ∧ M = top <<< r ∧ top.testBit (n-1) = true ∧ Paths d w left right

theorem ofCheck (d : Nat) (w left right : List Nat) (h : Check d w left right) :
    Settles d w left right := by
  unfold Check at h
  dsimp only at h
  exact ⟨rank_from_last _ _ _ h.1 h.2.1 h.2.2.1, h.2.2.2⟩

/-- 8 complete binary sweeps. -/
def word2 : List Nat := [1,0,1,1,1,0,0,1,0,0,1,0,0,0,0,0]
theorem settles2 : Settles 2 word2 [0,0] [0,1] := by
  apply ofCheck
  unfold Check Paths
  decide +kernel

/-- 19 complete binary sweeps. -/
def word3 : List Nat := [0,0,0,0,1,1,0,0,0,1,1,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,0,0,1,0,0,1,0,0,0,0,1,0,0,0,1,1,0,0,1,0,0,0]
theorem settles3 : Settles 3 word3 [1,0,1] [0,0,0] := by
  apply ofCheck
  unfold Check Paths
  decide +kernel

/-- 22 complete binary sweeps. -/
def word4 : List Nat := [0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,1,1,1,1,1,1,0,0,0,1,0,1,1,0,1,1,1,1,0,0,1,0,0,1,0,1,1,0,1,1,1,0,1,0,0,0,0,0,0,0,1,1,1,1,1,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1]
theorem settles4 : Settles 4 word4 [0,0,0,0] [0,0,1,1] := by
  apply ofCheck
  unfold Check Paths
  decide +kernel

/-- 26 complete binary sweeps. -/
def word5 : List Nat := [0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,1,1,1,1,1,1,1,0,0,0,0,1,0,1,1,1,0,1,1,1,1,1,0,0,0,1,0,0,0,1,0,1,1,1,1,0,0,0,0,0,1,0,1,0,0,0,0,0,0,0,1,1,1,1,1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,1,1,1,1,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1]
theorem settles5 : Settles 5 word5 [0,0,1,1,0] [0,0,0,0,0] := by
  apply ofCheck
  unfold Check Paths
  decide +kernel

end CyclicFinite
