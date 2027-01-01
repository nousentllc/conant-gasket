import CyclicFinite

namespace CyclicFinite
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000
/-- 33 complete binary sweeps. -/
def word6 : List Nat := [0,0,0,0,0,1,0,0,0,0,0,0,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1]

def k6 : Nat := 3^6
def block (i : Nat) : Nat :=
  run 6 k6 word6 (ident k6 <<< (i*k6*k6))
def blockTop (i : Nat) : Nat := block i >>> ((count 6-1)*k6)
def BlockCheck (i : Nat) : Prop :=
  block i = blockTop i <<< ((count 6-1)*k6)

theorem b0 : BlockCheck 0 := by unfold BlockCheck; decide +kernel
theorem b1 : BlockCheck 1 := by unfold BlockCheck; decide +kernel
theorem b2 : BlockCheck 2 := by unfold BlockCheck; decide +kernel
theorem b3 : BlockCheck 3 := by unfold BlockCheck; decide +kernel
theorem b4 : BlockCheck 4 := by unfold BlockCheck; decide +kernel
theorem b5 : BlockCheck 5 ∧ (blockTop 5).testBit (k6-1) = true := by
  unfold BlockCheck
  decide +kernel

def output6 (x : Nat → Nat → Bool) (j : Nat) : Bool :=
  let f := fun i => dot (block i) (j*k6) (x i) k6
  f 0 ^^ f 1 ^^ f 2 ^^ f 3 ^^ f 4 ^^ f 5

def corner6 (i : Nat) := if i = 5 then basis (k6-1) else fun _ => false

theorem clearsBlock (i : Nat) (ok : BlockCheck i) (x : Nat → Bool) (j : Nat)
    (lt : j < count 6 - 1) : dot (block i) (j*k6) x k6 = false := by
  apply dot_below
  intro r hr
  have le := Nat.mul_le_mul_right k6 (show j+1 ≤ count 6 - 1 by omega)
  rw [Nat.succ_mul] at le
  have lt' : j*k6+r < (count 6-1)*k6 := by omega
  unfold BlockCheck at ok
  rw [ok, Nat.testBit_shiftLeft]
  simp [Nat.not_le_of_lt lt']

theorem zero_dot (M b k : Nat) : dot M b (fun _ => false) k = false := by
  induction k with
  | zero => rfl
  | succ k ih => simp [dot, ih]

theorem last_dot (M b k : Nat) (h : 0 < k) :
    dot M b (basis (k-1)) k = M.testBit (b+(k-1)) := by
  cases k with
  | zero => omega
  | succ k =>
    simp only [Nat.add_sub_cancel, dot, dot_before _ _ k k (Nat.le_refl k)]
    simp [basis]

theorem hit6 : dot (block 5) ((count 6-1)*k6) (basis (k6-1)) k6 = true := by
  rw [last_dot _ _ _ (by decide)]
  have h := b5.1
  unfold BlockCheck at h
  rw [h, Nat.testBit_shiftLeft]
  simp only [Nat.le_add_right, decide_true, Bool.true_and, Nat.add_sub_cancel_left]
  exact b5.2

theorem paths6 : Paths 6 word6 [0,0,1,1,0,0] [0,0,0,0,0,0] := by
  unfold Paths
  decide +kernel

/-- Same matrix action as the smaller dimensions, chunked by input field
to cap kernel memory. Each of the six inputs supplies 729 independent bits. -/
theorem settles6 :
    (∀ x : Nat → Nat → Bool, ∀ j : Nat, j < count 6-1 → output6 x j = false) ∧
    output6 corner6 (count 6-1) = true ∧
    Paths 6 word6 [0,0,1,1,0,0] [0,0,0,0,0,0] := by
  refine ⟨?_, ?_, paths6⟩
  · intro x j hj
    unfold output6
    dsimp only
    rw [clearsBlock 0 b0 _ j hj, clearsBlock 1 b1 _ j hj,
        clearsBlock 2 b2 _ j hj, clearsBlock 3 b3 _ j hj,
        clearsBlock 4 b4 _ j hj, clearsBlock 5 b5.1 _ j hj]
    rfl
  · simp [output6, corner6, zero_dot, hit6]

end CyclicFinite
