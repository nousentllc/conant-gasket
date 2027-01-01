import Lift
open Six Reach ReachBudget Mult Escape
namespace Cal
noncomputable section

def Lifts (A : Band) (a : Matrix) := ∀ k i, A.coeff k i = (a k i : K)
theorem liftsJ (e : Bool) : Lifts (J e) (ji e) := jEq e
theorem liftsP (e : Bool) : Lifts (P e) (pi e) := pEq e

theorem tensorLift {A B : Band} {a b : Matrix} (ha : Lifts A a) (hb : Lifts B b)
    {x : F} {m : Matrix} (h : Tracks x m) :
    Tracks ((tensor A B).op x) (ten a b m) := by
  intro k l
  change Near (∑ u ∈ Finset.range (k+2) ×ˢ Finset.range (l+2),
    A.coeff k u.1 * B.coeff l u.2 * x u) _
  rw [Finset.sum_product,ten]
  apply nearSum
  intro i _
  apply nearSum
  intro j _
  change Near (A.coeff k i * B.coeff l j * x (i,j)) _
  have r := smulI (a k i*b l j) (h i j)
  rw [ha k i,hb l j,← Int.cast_mul]
  split
  · rename_i z
    rw [z,mul_zero] at r
    exact r
  · exact r

theorem convLift {x : F} {m : Matrix} (h : Tracks x m) (k l : ℕ) (hk : k < 6) (hl : l < 6) :
    Near ((convolution tau unit).op x (k,l)) (cv m k l) := by
  change Near (∑ u ∈ Finset.range (k+1) ×ˢ Finset.range (l+1),
    convEntry tau (k,l) u * x u) _
  rw [Finset.sum_product,cv]
  apply nearSum
  intro i hi
  apply nearSum
  intro j hj
  have le : (i,j) ≤ (k,l) := ⟨Nat.le_of_lt_succ hi,Nat.le_of_lt_succ hj⟩
  rw [convEntry,ite_eq_left le]
  change Near (tau (k-i,l-j) * 2^(i*(k-i)+j*(l-j)) * x (i,j)) _
  have r := smulI (table (k-i) (l-j)*2^(i*(k-i)+j*(l-j))) (h i j)
  rw [Int.cast_mul,Int.cast_pow,Int.cast_ofNat] at r
  rw [tauEntry _ _ (by omega) (by omega)]
  dsimp only
  split
  · rename_i z
    rw [z,zero_mul,zero_mul] at r
    rw [z]
    exact r
  · exact r

theorem letterLift (e f : Bool) {x : F} {m : Matrix} (h : Tracks x m)
    (k l : ℕ) (hk : k < 6) (hl : l < 6) :
    Near (op e f x (k,l)) (letter e f m k l) :=
  add (add (tensorLift (liftsJ e) (liftsJ f) h k l)
    (tensorLift (liftsP e) (liftsP f) h k l))
    (convLift (tensorLift (liftsJ e) (liftsP f) h) k l hk hl)

theorem mixLift {x : F} {m : Matrix} (h : Tracks x m)
    (k l : ℕ) (hk : k < 6) (hl : l < 6) :
    Near (mix x (k,l)) (signed m k l) :=
  add (minus (minus (letterLift true true h k l hk hl)
    (letterLift true false h k l hk hl)) (letterLift false true h k l hk hl))
    (letterLift false false h k l hk hl)

theorem transferFit (e f : Bool) {x : F} {v w : Residue.V} (h : Fit x v)
    (step : ∀ i j : Fin 6, (letter e f (readV v) i j - readV w i j) % 8 = 0) :
    Fit (op e f x) w :=
  complete _ _ (transfer6 _ _ _ h.1) (fun i j hi hj =>
    residue (letterLift e f h.2 i j hi hj) (step ⟨i,hi⟩ ⟨j,hj⟩))

theorem signedFit {x : F} {v w : Residue.V} (h : Fit x v)
    (step : ∀ i j : Fin 6, (signed (readV v) i j - readV w i j) % 8 = 0) :
    Fit (mix x) w :=
  complete _ _ (power6 _ h.1 1) (fun i j hi hj =>
    residue (mixLift h.2 i j hi hj) (step ⟨i,hi⟩ ⟨j,hj⟩))
end
end Cal
