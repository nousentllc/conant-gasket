import Grid
namespace Grid

/-! Six coordinates of an array supported on [0,3] × [0,1] with equal
    coefficients at (2,j) and (3,j). The decoder acts on all 64 such arrays.
    The reachable-set enumeration is a separate finite calculation. -/
abbrev SixBits := Bool × Bool × Bool × Bool × Bool × Bool
def pair (v : Mat) (s : SixBits) : Bool :=
  let (a,b,c,d,p,q) := s
  (a && v 0 0) ^^ (b && v 0 1) ^^ (c && v 1 0) ^^ (d && v 1 1) ^^
    (p && (v 2 0 ^^ v 3 0)) ^^ (q && (v 2 1 ^^ v 3 1))
def sample (s : SixBits) : SixBits :=
  let r := fun x y => pair (obs x y) s
  let z := [false,false]
  let o := [true,true]
  (r z z, r z o, r [false,true] z, r [false,true] o, r [true,false] z, r [true,false] o)
def decode (s : SixBits) : SixBits :=
  let (u,v,w,x,y,z) := s
  (w ^^ x ^^ y ^^ z, w ^^ y, u ^^ v ^^ w ^^ x, u ^^ w, u ^^ v, u ^^ w ^^ x ^^ y ^^ z)
set_option maxHeartbeats 1500000 in
theorem decodeSample (s : SixBits) : decode (sample s) = s := by
  have h : ∀ a b c d p q : Bool, decode (sample (a,b,c,d,p,q)) = (a,b,c,d,p,q) := by
    decide +kernel
  obtain ⟨a,b,c,d,p,q⟩ := s
  exact h a b c d p q
theorem sampleInjective {s t : SixBits} (h : sample s = sample t) : s = t := by
  rw [← decodeSample s, ← decodeSample t, h]

def nextBits (e f : Bool) (s : SixBits) : SixBits :=
  let (a,b,c,d,p,q) := s
  let u := (e && a) ^^ c
  let v := ((!e) && c) ^^ p
  let w := (e && b) ^^ d
  let z := ((!e) && d) ^^ q
  ((f && u) ^^ w ^^ a, ((!f) && w) ^^ (f && a),
   (f && v) ^^ z ^^ c, ((!f) && z) ^^ (f && c), u, f && u)

theorem ar (x y z : Bool) : ((x ^^ y) && z) = ((x && z) ^^ (y && z)) := by cases x <;> cases y <;> cases z <;> rfl
theorem kill (u v : Bool) : (u ^^ (u ^^ v)) = v := by cases u <;> simp
local instance : Std.Commutative Bool.xor := ⟨Bool.xor_comm⟩
theorem balance (p q r : Bool) {x y : Bool}
    (h : (p ^^ (p ^^ x)) = (q ^^ (q ^^ (r ^^ (r ^^ y))))) : x = y := by
  simpa only [kill] using h
set_option maxHeartbeats 2000000 in
theorem stable (e f : Bool) (s : SixBits) (v : Mat) :
    pair (step e f v) s = pair v (nextBits e f s) := by
  obtain ⟨a,b,c,d,p,q⟩ := s
  cases e <;> cases f <;>
    simp only [pair,step,J,K,H,U,nextBits,Bool.not_true,Bool.not_false,
      Bool.true_and,Bool.false_and,Bool.and_false,Bool.xor_false,Bool.false_xor,
      Bool.and_xor_distrib_left,ar,Bool.xor_self]
  all_goals simp only [Nat.reduceAdd,Bool.xor_assoc,kill,Bool.xor_self,Bool.xor_false]
  · ac_rfl
  · rw [← kill (c && v 1 0) (a && v 0 0 ^^ _)]
    ac_rfl
  · ac_rfl
  · apply balance (a && v 0 0) (a && v 1 0) (a && v 1 1)
    ac_rfl
end Grid
namespace Grid
def seed : SixBits := (true,false,true,false,true,false)
def evolve (s : SixBits) : List (Bool × Bool) → SixBits
  | [] => s
  | (e,f)::ds => evolve (nextBits e f s) ds

def prefixRow : List (Bool × Bool) → Mat → Mat
  | [],v => v
  | (e,f)::ds,v => step e f (prefixRow ds v)

theorem history (u : List (Bool × Bool)) (v : Mat) (s : SixBits) :
    pair (prefixRow u v) s = pair v (evolve s u) := by
  induction u generalizing s with
  | nil => rfl
  | cons d u ih =>
    obtain ⟨e,f⟩ := d
    rw [prefixRow,stable,evolve,ih]

def readings (u : List (Bool × Bool)) : SixBits :=
  let r := fun x y => pair (prefixRow u (obs x y)) seed
  let z := [false,false]
  let o := [true,true]
  (r z z, r z o, r [false,true] z, r [false,true] o, r [true,false] z, r [true,false] o)

theorem recoverAfter (u : List (Bool × Bool)) :
    decode (readings u) = evolve seed u := by
  have h : readings u = sample (evolve seed u) := by simp only [readings,history,sample]
  rw [h,decodeSample]
end Grid
