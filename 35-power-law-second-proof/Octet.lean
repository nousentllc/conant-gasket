import Square
open Six Reach ReachBudget Mult Escape
-- The conserved parity of the square, and the word of eight digit pairs
-- that sends every even state to 0 modulo 2.
namespace Local
noncomputable section

def tab (r : List ℕ) : Matrix Sq Sq (ZMod 2) := fun g s =>
  if (r.getD (4*g.1.val+g.2.val) 0).testBit (4*s.1.val+s.2.val) then 1 else 0
def r00 := [33,96,192,0,560,1632,3264,0,8720,26112,52224,0,16,0,0,0]
def r01 := [49,65,192,0,800,1104,3264,0,13072,17424,52224,0,16,16,0,0]
def r10 := [35,102,204,0,528,1536,3072,0,8721,26112,52224,0,17,0,0,0]
def r11 := [50,69,204,0,784,1040,3072,0,13073,17425,52224,0,17,17,0,0]
theorem m00 : M (false,false) = tab r00 := by
  ext g s; revert g s; unfold M a p tab r00; decide +kernel
theorem m01 : M (false,true) = tab r01 := by
  ext g s; revert g s; unfold M a p tab r01; decide +kernel
theorem m10 : M (true,false) = tab r10 := by
  ext g s; revert g s; unfold M a p tab r10; decide +kernel
theorem m11 : M (true,true) = tab r11 := by
  ext g s; revert g s; unfold M a p tab r11; decide +kernel

def par : Sq → ZMod 2 := fun s => if 2 ≤ s.1.val ∧ 2 ≤ s.2.val then 1 else 0
theorem parKeep (d : Bool × Bool) : Matrix.vecMul par (M d) = par := by
  rcases d with ⟨_|_,_|_⟩
  · rw [m00]; funext s; revert s; unfold par tab r00 Matrix.vecMul dotProduct; decide +kernel
  · rw [m01]; funext s; revert s; unfold par tab r01 Matrix.vecMul dotProduct; decide +kernel
  · rw [m10]; funext s; revert s; unfold par tab r10 Matrix.vecMul dotProduct; decide +kernel
  · rw [m11]; funext s; revert s; unfold par tab r11 Matrix.vecMul dotProduct; decide +kernel

def q2 := [1601,2720,3264,0,25168,41120,49344,0,25648,43520,52224,0,560,0,0,0]
def q3 := [44097,26112,52224,0,51280,26112,52224,0,52753,26112,52224,0,25617,0,0,0]
def q4 := [529,24641,52224,0,52753,51280,0,0,1104,1104,52224,0,51280,51280,0,0]
def q5 := [1104,529,0,0,51280,529,52224,0,52753,529,52224,0,52753,52753,0,0]
def q6 := [51280,51280,52224,0,1104,1104,52224,0,0,0,52224,0,52224,52224,0,0]
def q7 := [52224,51280,52224,0,0,1104,0,0,51280,0,52224,0,1104,0,0,0]
def hitsTo : Sq → ZMod 2 := fun g =>
  if 4*g.1.val+g.2.val ∈ [2,5,6,8,9,10,12] then 1 else 0
theorem p2 : tab r00 * tab r00 = tab q2 := by
  ext g s; rw [Matrix.mul_apply]; revert g s; unfold tab r00 q2; decide +kernel
theorem p3 : tab r10 * tab q2 = tab q3 := by
  ext g s; rw [Matrix.mul_apply]; revert g s; unfold tab r10 q2 q3; decide +kernel
theorem p4 : tab r01 * tab q3 = tab q4 := by
  ext g s; rw [Matrix.mul_apply]; revert g s; unfold tab r01 q3 q4; decide +kernel
theorem p5 : tab r01 * tab q4 = tab q5 := by
  ext g s; rw [Matrix.mul_apply]; revert g s; unfold tab r01 q4 q5; decide +kernel
theorem p6 : tab r11 * tab q5 = tab q6 := by
  ext g s; rw [Matrix.mul_apply]; revert g s; unfold tab r11 q5 q6; decide +kernel
theorem p7 : tab r00 * tab q6 = tab q7 := by
  ext g s; rw [Matrix.mul_apply]; revert g s; unfold tab r00 q6 q7; decide +kernel
theorem p8 : tab r10 * tab q7 = Matrix.vecMulVec hitsTo par := by
  ext g s; rw [Matrix.mul_apply,Matrix.vecMulVec_apply]; revert g s
  unfold tab r10 q7 hitsTo par; decide +kernel

def octet : Address := [(false,false),(false,false),(true,false),(false,true),
  (false,true),(true,true),(false,false),(true,false)]

theorem boxWalk {z : F} (H : box1 z) (w : Address) : box1 (walk z w) := by
  induction w generalizing z with
  | nil => exact H
  | cons d w ih => exact ih (boxStep H d.1 d.2)

theorem parWalk {z : F} (H : box1 z) (w : Address) :
    dotProduct par (bit (walk z w)) = dotProduct par (bit z) := by
  induction w generalizing z with
  | nil => rfl
  | cons d w ih =>
    refine (ih (boxStep H d.1 d.2)).trans ?_
    have e := bitStep H d
    rw [show bit (T tau unit d.1 d.2 z) = (M d).mulVec (bit z) from e,Matrix.dotProduct_mulVec,parKeep]

theorem octetBit {z : F} (H : box1 z) :
    bit (walk z octet) = dotProduct par (bit z) • hitsTo := by
  let step (d : Bool × Bool) (z : F) := T tau unit d.1 d.2 z
  have s (d : Bool × Bool) {z : F} (H : box1 z) : box1 (step d z) := boxStep H d.1 d.2
  have b (d : Bool × Bool) {z : F} (H : box1 z) : bit (step d z) = (M d).mulVec (bit z) := bitStep H d
  have h1 := s (false,false) H
  have h2 := s (false,false) h1
  have h3 := s (true,false) h2
  have h4 := s (false,true) h3
  have h5 := s (false,true) h4
  have h6 := s (true,true) h5
  have h7 := s (false,false) h6
  change bit (step (true,false) (step (false,false) (step (true,true) (step (false,true)
    (step (false,true) (step (true,false) (step (false,false) (step (false,false) z)))))))) = _
  rw [b _ h7,b _ h6,b _ h5,b _ h4,b _ h3,b _ h2,b _ h1,b _ H]
  simp only [Matrix.mulVec_mulVec]
  rw [m00,m01,m10,m11]
  simp only [← Matrix.mul_assoc]
  simp only [Matrix.mul_assoc]
  rw [p2,p3,p4,p5,p6,p7,p8]
  funext g
  simp only [Matrix.mulVec,Matrix.vecMulVec_apply,dotProduct,Pi.smul_apply,smul_eq_mul,
    Finset.sum_mul,mul_assoc,← Finset.mul_sum]
  rw [mul_comm]; simp only [Finset.sum_mul,mul_assoc]

theorem bitZero {z : F} (H : box1 z) (h : bit z = 0) (g : Grid) : ‖z g‖ ≤ 1/2 := by
  by_cases o : 4 ≤ rad g
  · exact boxOut H g o
  · unfold rad at o
    have e := congrFun h (⟨g.1,by omega⟩,⟨g.2,by omega⟩)
    exact (resIff (boxOne H g)).mp e

-- An even state loses a factor 2 along the word.
theorem even {z : F} (H : box1 z) (h : dotProduct par (bit z) = 0) :
    ‖walk z octet‖ ≤ 1/2 := by
  refine (bound _ _ (by norm_num)).mpr (bitZero (boxWalk H _) ?_)
  rw [octetBit H,h,zero_smul]

-- An odd state keeps its size for ever.
theorem oddLock {z : F} (H : box1 z) (h : dotProduct par (bit z) ≠ 0) (w : Address) :
    1/2 < ‖walk z w‖ := by
  by_contra! c
  apply h
  rw [← parWalk H w]
  apply Finset.sum_eq_zero
  intro s _
  rw [show bit (walk z w) s = 0 from resHalf ((coord _ _).trans c),mul_zero]
end
end Local
#print axioms Local.even
#print axioms Local.oddLock
