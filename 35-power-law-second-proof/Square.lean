import Drift
import Parity
import Mathlib.NumberTheory.Padics.RingHoms
open Six Reach ReachBudget Mult
-- Step 3: modulo 2 one level acts on the square 0..3.
namespace Local
noncomputable section

def zp (y : K) (h : ‖y‖ ≤ 1) : ℤ_[2] := Subtype.mk y h
def res (y : K) : ZMod 2 := if h : ‖y‖ ≤ 1 then PadicInt.toZMod (zp y h) else 0

theorem resOf {y : K} (h : ‖y‖ ≤ 1) : res y = PadicInt.toZMod (zp y h) := dite_eq_left h
theorem prodOne {a b : K} (ha : ‖a‖ ≤ 1) (hb : ‖b‖ ≤ 1) : ‖a*b‖ ≤ 1 := by
  rw [norm_mul]; exact (mul_le_of_le_one_left (norm_nonneg _) ha).trans hb
theorem resAdd {a b : K} (ha : ‖a‖ ≤ 1) (hb : ‖b‖ ≤ 1) : res (a+b) = res a + res b := by
  have h : ‖a+b‖ ≤ 1 := (Padic.nonarchimedean _ _).trans (max_le ha hb)
  rw [resOf h,resOf ha,resOf hb]
  exact map_add PadicInt.toZMod (zp a ha) (zp b hb)
theorem resMul {a b : K} (ha : ‖a‖ ≤ 1) (hb : ‖b‖ ≤ 1) : res (a*b) = res a * res b := by
  rw [resOf (prodOne ha hb),resOf ha,resOf hb]
  exact map_mul PadicInt.toZMod (zp a ha) (zp b hb)
theorem resNat (n : ℕ) : res (n:K) = n := by
  have h : ‖(n:K)‖ ≤ 1 := by simpa using Padic.norm_int_le_one (p:=2) n
  rw [resOf h]
  exact map_natCast (PadicInt.toZMod (p:=2)) n
theorem resIff {y : K} (h : ‖y‖ ≤ 1) : res y = 0 ↔ ‖y‖ ≤ 1/2 := by
  have a : PadicInt.toZMod (zp y h) = 0 ↔ zp y h ∈ RingHom.ker (PadicInt.toZMod (p:=2)) := Iff.rfl
  rw [resOf h,a,PadicInt.ker_toZMod,PadicInt.maximalIdeal_eq_span_p,
    ← pow_one ((2:ℕ):ℤ_[2]),← PadicInt.norm_le_pow_iff_mem_span_pow]
  have e : ((2:ℕ):ℝ)^(-((1:ℕ):ℤ)) = 1/2 := by norm_num
  rw [e]; exact Iff.rfl
theorem resHalf {y : K} (h : ‖y‖ ≤ 1/2) : res y = 0 := (resIff (h.trans (by norm_num))).mpr h
theorem resSum {α : Type} (s : Finset α) (g : α → K) (h : ∀ i ∈ s, ‖g i‖ ≤ 1) :
    res (∑ i ∈ s, g i) = ∑ i ∈ s, res (g i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using resNat 0
  | @insert a s ha ih =>
    have k := fun i hi => h i (Finset.mem_insert_of_mem hi)
    rw [Finset.sum_insert ha,Finset.sum_insert ha,
      resAdd (h a (Finset.mem_insert_self _ _)) (sumBound _ _ _ zero_le_one k),ih k]

def jN (e : Bool) (k i : ℕ) : ℕ :=
  if 2*i < k then 0 else if i = k+1 then 1 else
  if i = 0 then e.toNat else poly (1+e.toNat) (i-1) k * 2^(tri k-tri i)
def pN (e : Bool) (k i : ℕ) : ℕ :=
  if 2*i+1 < k then 0 else poly e.toNat i k * 2^(tri k-tri i)
theorem jCast (e : Bool) (k i : ℕ) : j e k i = (jN e k i : K) := by
  unfold j jN; split_ifs <;> push_cast <;> rfl
theorem pCast (e : Bool) (k i : ℕ) : pull e k i = (pN e k i : K) := by
  unfold pull pN; split_ifs <;> push_cast <;> rfl

def box1 (z : F) := ∀ h, ‖z h‖ * 2^out h ≤ 1
theorem boxNear {z : F} (H : box1 z) : near z 1 := fun h =>
  (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num) (by omega)) (norm_nonneg _)).trans (H h)
theorem boxStep {z : F} (H : box1 z) (e f : Bool) : box1 (T tau unit e f z) :=
  drift (boxNear H) e f
theorem boxOne {z : F} (H : box1 z) (h : Grid) : ‖z h‖ ≤ 1 := nearLe (boxNear H) h
theorem boxOut {z : F} (H : box1 z) (h : Grid) (o : 4 ≤ rad h) : ‖z h‖ ≤ 1/2 := by
  have a := small.mp (H h)
  refine a.trans (one_div_le_one_div_of_le (by norm_num) ?_)
  calc (2:ℝ) = 2^1 := (pow_one _).symm
    _ ≤ _ := pow_le_pow_right₀ (by norm_num) (by unfold out; omega)

abbrev Sq := Fin 4 × Fin 4
def bit (z : F) (s : Sq) : ZMod 2 := res (z (s.1.val,s.2.val))

-- A finite sum over what an operator reads, as a sum over the square.
theorem toSquare (A B : Band) (a b : ℕ → ℕ → ZMod 2)
    (ha : ∀ k i, res (A.coeff k i) = a k i) (hb : ∀ k i, res (B.coeff k i) = b k i)
    (za : ∀ k i, k+2 ≤ i → a k i = 0) (zb : ∀ k i, k+2 ≤ i → b k i = 0)
    {z : F} (H : box1 z) (k l : Fin 4) :
    res ((tensor A B).op z (k.val,l.val)) = ∑ s : Sq, a k s.1 * b l s.2 * bit z s := by
  let g : Grid → ZMod 2 := fun i => a k i.1 * b l i.2 * res (z i)
  have r : res ((tensor A B).op z (k.val,l.val)) =
      ∑ i ∈ Finset.range (k.val+2) ×ˢ Finset.range (l.val+2), g i := by
    change res (∑ i ∈ Finset.range (k.val+2) ×ˢ Finset.range (l.val+2),
      A.coeff k i.1 * B.coeff l i.2 * z i) = _
    have u (i : Grid) : ‖A.coeff k i.1 * B.coeff l i.2‖ ≤ 1 := (tensor A B).unit (k.val,l.val) i
    rw [resSum _ _ fun i _ => prodOne (u i) (boxOne H i)]
    exact Finset.sum_congr rfl fun i _ => by
      rw [resMul (u i) (boxOne H i),resMul (A.unit _ _) (B.unit _ _),ha,hb]
  have big : ∑ i ∈ Finset.range (k.val+2) ×ˢ Finset.range (l.val+2), g i =
      ∑ i ∈ Finset.range 5 ×ˢ Finset.range 5, g i := by
    apply Finset.sum_subset
    · intro i; simp only [Finset.mem_product,Finset.mem_range]; omega
    · rintro ⟨i,m⟩ _ no
      simp only [Finset.mem_product,Finset.mem_range,not_and_or,not_lt] at no
      rcases no with h|h
      · simp only [g,za _ _ h,zero_mul]
      · simp only [g,zb _ _ h,mul_zero,zero_mul]
  have sm : ∑ i ∈ Finset.range 4 ×ˢ Finset.range 4, g i =
      ∑ i ∈ Finset.range 5 ×ˢ Finset.range 5, g i := by
    apply Finset.sum_subset
    · intro i; simp only [Finset.mem_product,Finset.mem_range]; omega
    · rintro ⟨i,m⟩ _ no
      simp only [Finset.mem_product,Finset.mem_range,not_and_or,not_lt] at no
      simp only [g]
      rw [resHalf (boxOut H (i,m) (by simp only [rad]; omega)),mul_zero]
  rw [r,big,← sm,Finset.sum_product,Fintype.sum_prod_type,
    ← Fin.sum_univ_eq_sum_range (fun i => ∑ m ∈ Finset.range 4, g (i,m))]
  exact Finset.sum_congr rfl fun i _ =>
    (Fin.sum_univ_eq_sum_range (fun m => g (i.val,m)) 4).symm

def a (e : Bool) (k i : ℕ) : ZMod 2 := (jN e k i : ZMod 2)
def p (e : Bool) (k i : ℕ) : ZMod 2 := (pN e k i : ZMod 2)
theorem aRes (e : Bool) (k i : ℕ) : res ((J e).coeff k i) = a e k i := by
  change res (j e k i) = _; rw [jCast,resNat]; rfl
theorem pRes (e : Bool) (k i : ℕ) : res ((P e).coeff k i) = p e k i := by
  change res (pull e k i) = _; rw [pCast,resNat]; rfl
theorem polyOut (e i k : ℕ) (h : k < i) : poly e i k = 0 :=
  Finset.sum_eq_zero fun a _ => ite_eq_right (by omega)
theorem aOut (e : Bool) (k i : ℕ) (h : k+2 ≤ i) : a e k i = 0 := by
  unfold a jN
  rw [ite_eq_right (by omega),ite_eq_right (by omega),ite_eq_right (by omega),polyOut _ _ _ (by omega),zero_mul,Nat.cast_zero]
theorem pOut (e : Bool) (k i : ℕ) (h : k+2 ≤ i) : p e k i = 0 := by
  unfold p pN
  rw [ite_eq_right (by omega),polyOut _ _ _ (by omega),zero_mul,Nat.cast_zero]

def M (d : Bool × Bool) : Matrix Sq Sq (ZMod 2) := fun g s =>
  a d.1 g.1 s.1 * a d.2 g.2 s.2 + p d.1 g.1 s.1 * p d.2 g.2 s.2 +
  (if g.1 = 0 then 0 else a d.1 0 s.1 * p d.2 g.2 s.2)

theorem axisOdd (k : Fin 4) (h : k ≠ 0) : res (tau (k.val,0)) = 1 := by
  have e : tau (k.val,0) = eps k.val * 2^tri k.val := by
    change coeff (k.val,0) * 2^(tri k.val + tri 0) = _
    rw [axis]; rfl
  have e0 : eps 0 = 0 := epsZero
  have r0 : root 0 = 0 := by rw [rootEq]; rfl
  have r1 : root 1 = 1/2 := by rw [rootEq]; rfl
  have r2 : root 2 = -1/8 := by
    rw [rootEq]; norm_num [rtStep,D,Finset.sum_range_succ,r1]
  have e1 : eps 1 = 1 := by rw [epsEq]; rfl
  have e2 : eps 2 = -1/2 := by rw [epsEq]; norm_num [epsStep,D,Finset.sum_range_succ,e1,r1]
  have e3 : eps 3 = 3/8 := by
    rw [epsEq]; norm_num [epsStep,D,Finset.sum_range_succ,e1,e2,r1,r2]
  rw [e]
  have one := resNat 1
  have three := resNat 3
  have neg : res (-1:K) = 1 := by
    have n1 : ‖(-1:K)‖ ≤ 1 := by simp
    have q := resMul n1 n1
    rw [show (-1:K)*(-1) = ((1:ℕ):K) by norm_num,one] at q
    revert q; generalize res (-1:K) = t; revert t; decide
  fin_cases k
  · exact absurd rfl h
  · rw [show eps _ * 2^tri _ = ((1:ℕ):K) by norm_num [e1,tri],one]; rfl
  · rw [show eps _ * 2^tri _ = (-1:K) by norm_num [e2,tri],neg]
  · rw [show eps _ * 2^tri _ = ((3:ℕ):K) by norm_num [e3,tri],three]; rfl

theorem third {y : F} (hy : ∀ h, ‖y h‖ ≤ 1) (k l : Fin 4) :
    res ((convolution tau unit).op y (k.val,l.val)) =
      if k = 0 then 0 else res (y (0,l.val)) := by
  have u (i : Grid) : ‖convEntry tau (k.val,l.val) i‖ ≤ 1 := (convolution tau unit).unit _ i
  have r : res ((convolution tau unit).op y (k.val,l.val)) =
      ∑ i ∈ Finset.range (k.val+1) ×ˢ Finset.range (l.val+1),
        res (convEntry tau (k.val,l.val) i) * res (y i) := by
    change res (∑ i ∈ Finset.range (k.val+1) ×ˢ Finset.range (l.val+1),
      convEntry tau (k.val,l.val) i * y i) = _
    rw [resSum _ _ fun i _ => prodOne (u i) (hy i)]
    exact Finset.sum_congr rfl fun i _ => resMul (u i) (hy i)
  rw [r,Finset.sum_eq_single (0,l.val)]
  · have e : convEntry tau (k.val,l.val) (0,l.val) = tau (k.val,0) := by
      rw [convEntry,ite_eq_left (show ((0,l.val):Grid) ≤ (k.val,l.val) from ⟨Nat.zero_le _,le_rfl⟩)]
      simp [cross]
    rw [e]
    split
    · rename_i h; subst h
      rw [show tau (((0:Fin 4)).val,0) = 0 from divX 0,show res (0:K) = 0 by simpa using resNat 0,zero_mul]
    · rename_i h; rw [axisOdd k h,one_mul]
  · rintro ⟨i,m⟩ hm ne
    simp only [Finset.mem_product,Finset.mem_range] at hm
    have le : ((i,m):Grid) ≤ (k.val,l.val) := ⟨show i ≤ k.val by omega,show m ≤ l.val by omega⟩
    rw [resHalf,zero_mul]
    by_cases hl : m = l.val
    · have hi : i ≠ 0 := fun h => ne (by rw [h,hl])
      by_cases hk : i = k.val
      · subst hk; subst hl
        rw [convEntry,ite_eq_left le,show ((k.val,l.val):Grid)-(k.val,l.val) = (0,0) from
          Prod.ext (Nat.sub_self _) (Nat.sub_self _),divX,zero_mul,norm_zero]
        norm_num
      · have b := tauEntry (k.val,l.val) (i,m) le
        refine b.trans ?_
        have c : 1 ≤ cross (k.val,l.val) (i,m) := by
          have := Nat.mul_le_mul (show 1 ≤ i by omega) (show 1 ≤ k.val-i by omega)
          unfold cross; dsimp only; omega
        calc _ ≤ dy 1 := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
          _ = 1/2 := by norm_num [dy]
    · exact (convLe _ _ _).trans (Escape.tauY _ (show 0 < l.val-m by omega))
  · intro h; exact absurd (by simp) h

theorem bitStep {z : F} (H : box1 z) (d : Bool × Bool) :
    bit (T tau unit d.1 d.2 z) = (M d).mulVec (bit z) := by
  funext g
  obtain ⟨k,l⟩ := g
  have A1 := toSquare (J d.1) (J d.2) _ _ (aRes _) (aRes _) (aOut _) (aOut _) H k l
  have A2 := toSquare (P d.1) (P d.2) _ _ (pRes _) (pRes _) (pOut _) (pOut _) H k l
  have A3 := toSquare (J d.1) (P d.2) _ _ (aRes _) (pRes _) (aOut _) (pOut _) H 0 l
  have n1 (A B : Band) (h : Grid) : ‖(tensor A B).op z h‖ ≤ 1 :=
    (coord _ h).trans (((tensor A B).contraction z).trans ((bound _ _ zero_le_one).mpr (boxOne H)))
  have A4 := third (n1 (J d.1) (P d.2)) k l
  have n3 : ‖(convolution tau unit).op ((tensor (J d.1) (P d.2)).op z) (k.val,l.val)‖ ≤ 1 :=
    (coord _ _).trans (((convolution tau unit).contraction _).trans
      ((bound _ _ zero_le_one).mpr (n1 _ _)))
  change res ((tensor (J d.1) (J d.2)).op z (k.val,l.val) + (tensor (P d.1) (P d.2)).op z (k.val,l.val) +
    (convolution tau unit).op ((tensor (J d.1) (P d.2)).op z) (k.val,l.val)) = _
  rw [resAdd ((Padic.nonarchimedean _ _).trans (max_le (n1 _ _ _) (n1 _ _ _))) n3,
    resAdd (n1 _ _ _) (n1 _ _ _),A1,A2,A4]
  change _ = ∑ s : Sq, M d (k,l) s * bit z s
  have A3' : res ((tensor (J d.1) (P d.2)).op z (0,l.val)) =
      ∑ s : Sq, a d.1 0 s.1 * p d.2 l s.2 * bit z s := A3
  rw [A3']
  simp only [M,add_mul,Finset.sum_add_distrib]
  congr 1
  split
  · simp
  · rfl
end
end Local
#print axioms Local.bitStep
