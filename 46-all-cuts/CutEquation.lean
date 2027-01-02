import CutTau
import CutSeries
open Six Reach Formal PowerSeries
open Mult (Series)
namespace CutEq
noncomputable section

def rot (q : ℕ) (s : Series) := Formal.flip (Ymap (hom (Cut.Z q) (Cut.z0 q)) s)
def a (q : ℕ) := ax (Cut.A q)
def d (q : ℕ) := ay (Cut.A q)
theorem rotA (q : ℕ) : rot q (a q) = d q := by
  unfold rot a
  rw [axFixed _ (fun c => subst_C c)]
  rfl
theorem rotProd (q : ℕ) (u v : Series) :
    rot q (prod u v) = prod (rot q u) (rot q v) := by
  rw [rot,yProduct,transposeProd]; rfl
theorem rotSub (q : ℕ) (u v : Series) : rot q (u-v) = rot q u - rot q v := by
  rw [eq_sub_iff_add_eq]
  have h (r s : Series) : rot q (r+s) = rot q r + rot q s := by
    rw [rot,yAdd]; rfl
  rw [← h,sub_add_cancel]
theorem rotRead (q : ℕ) (s : Series) (i j : ℕ) :
    rot q s (i,j) = ∑ l ∈ Finset.range (i+1), s (j,l) * Cut.powers (Cut.root q) l i := by
  simp only [rot,Formal.flip,Ymap,expand,Formal.get,Cut.powerCoeff]
theorem twice (q : ℕ) (s : Series) (k m : ℕ) :
    rot q (rot q s) (k,m) = Cut.sub q s k m := by
  simp only [rotRead,Cut.sub,Finset.sum_mul,mul_assoc]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  rw [mul_comm (Cut.powers (Cut.root q) j m)]

def inner (q : ℕ) (s : Series) :=
  prod (a q) s + prod (s-a q) (rot q (rot q s))
def two (q : ℕ) (s : Series) := a q - prod (d q) (inner q s)
def half (q : ℕ) (s : Series) := a q - prod (a q) (prod s (rot q s))

theorem corrected (q p s k m : ℕ) :
    Cut.corr q (Cut.coeff q) p s k m =
    (Cut.coeff q-a q) (p,s) * rot q (rot q (Cut.coeff q)) (k,m) := by
  rw [twice]
  cases s with
  | zero => simp [Cut.corr,a,ax,Cut.A,Cut.axis]
  | succ s =>
    match p with
    | 0 => simp [Cut.corr,a,ax,Cut.noX]
    | 1 => simp [Cut.corr,a,ax,Cut.linearX]
    | p+2 => simp [Cut.corr,a,ax]

theorem entry (q i j : ℕ) : inner q (Cut.coeff q) (i,j) =
    (Mult.D i fun l p => Cut.eps q l * Cut.coeff q (p,j)) +
    (Mult.D i fun p k => Mult.D j fun s m => Cut.corr q (Cut.coeff q) p s k m) := by
  rw [inner,Pi.add_apply,a,axProduct]
  simp only [Cut.A,coeff_mk,prod,Ink.box,Finset.sum_product,Mult.D,corrected,Prod.mk_sub_mk,a]

theorem nextEntry (q i j : ℕ) : prod (d q) (inner q (Cut.coeff q)) (i,j+1) =
    Mult.D j (fun l z =>
      (Mult.D i fun u p => Cut.eps q (l+1) * Cut.eps q u * Cut.coeff q (p,z)) +
      (Mult.D i fun p k => Mult.D z fun s m => Cut.eps q (l+1) * Cut.corr q (Cut.coeff q) p s k m)) := by
  rw [d,← Formal.get (prod _ _) i (j+1),ayProduct,mulDD,Mult.D,Finset.sum_range_succ']
  simp only [coeff_zero_eq_constantCoeff,Cut.a0,zero_mul,add_zero]
  apply Finset.sum_congr rfl
  intro k _
  rw [Formal.get,entry]
  simp only [Nat.succ_sub_succ_eq_sub,Cut.A,coeff_mk,Mult.D,mul_add,Finset.mul_sum,mul_assoc]

theorem doubleLaw (q : ℕ) : Cut.coeff q = two q (Cut.coeff q) := by
  funext k
  rcases k with ⟨i,_|j⟩
  · have h : prod (d q) (inner q (Cut.coeff q)) (i,0) = 0 := by
      rw [d,← Formal.get (prod _ _) i 0,ayProduct,coeff_zero_eq_constantCoeff,map_mul,Cut.a0,zero_mul]
    rw [two,Pi.sub_apply,h,sub_zero,Cut.axis]
    simp [a,ax,Cut.A]
  · rw [two,Pi.sub_apply,nextEntry,Cut.fixed]
    cases i
    · simp [Cut.step,a,ax,Mult.D,Cut.noX,Cut.corr]
    · simp [Cut.step,a,ax]

def deg (p : Grid) := p.1 + p.2
def Agree (n : ℕ) (u v : Series) := ∀ p, deg p < n → u p = v p
variable {n : ℕ} {u v w z : Series}
theorem same (x : Series) : Agree n x x := fun _ _ => rfl
theorem plus (h : Agree n u v) (g : Agree n w z) : Agree n (u+w) (v+z) :=
  fun p hp => congrArg₂ (·+·) (h p hp) (g p hp)
theorem minus (h : Agree n u v) (g : Agree n w z) : Agree n (u-w) (v-z) :=
  fun p hp => congrArg₂ (·-·) (h p hp) (g p hp)
theorem times (h : Agree n u v) (g : Agree n w z) : Agree n (prod u w) (prod v z) := by
  rintro ⟨i,j⟩ hp
  simp only [prod,Ink.box,Finset.sum_product,Prod.mk_sub_mk]
  simp only [deg] at hp
  apply Finset.sum_congr rfl
  intro k hk
  apply Finset.sum_congr rfl
  intro l hl
  simp only [Finset.mem_range] at hk hl
  rw [h (k,l) (by simp only [deg]; omega),g (i-k,j-l) (by simp only [deg]; omega)]
theorem turn (q : ℕ) (h : Agree n u v) : Agree n (rot q u) (rot q v) := by
  rintro ⟨i,j⟩ hp
  rw [rotRead,rotRead]
  apply Finset.sum_congr rfl
  intro k hk
  have := Finset.mem_range.mp hk
  simp only [deg] at hp
  rw [h (j,k) (by simp only [deg]; omega)]

theorem delay {f : Series} (hf : f (0,0) = 0) (p : Grid) (h : Agree (deg p) u v) :
    prod f u p = prod f v p := by
  rcases p with ⟨i,j⟩
  simp only [prod,Ink.box,Finset.sum_product,Prod.mk_sub_mk]
  apply Finset.sum_congr rfl
  intro k hk
  apply Finset.sum_congr rfl
  intro l hl
  simp only [Finset.mem_range] at hk hl
  by_cases he : k = 0 ∧ l = 0
  · simp [he.1,he.2,hf]
  rw [h (i-k,j-l) (by simp only [deg]; omega)]

theorem triHalf (q : ℕ) : Mult.Triangular deg (half q) := by
  intro p u v h
  exact congrArg (a q p - ·) (delay (f:=a q) (by simp [a,ax,Cut.a0]) p (times h (turn q h)))
theorem triTwo (q : ℕ) : Mult.Triangular deg (two q) := by
  intro p u v h
  exact congrArg (a q p - ·) (delay (f:=d q) (by simp [d,ay,Formal.flip,ax,Cut.a0]) p
    (plus (times (same _) h) (times (minus h (same _)) (turn q (turn q h)))))

theorem only {f : Series → Series} (ht : Mult.Triangular deg f)
    (hu : u = f u) (hv : v = f v) : u = v := by
  suffices ∀ n, Agree n u v from funext fun p => this (deg p+1) p (by omega)
  intro n
  induction n with
  | zero => intro p hp; omega
  | succ n ih =>
    intro p hp
    rw [hu,hv]
    exact ht p u v (fun k hk => ih k (by omega))

theorem bridge (q : ℕ) (h : u = half q u) : u = two q u := by
  have r := congrArg (rot q) h
  rw [half,rotSub,rotProd,rotProd,rotA] at r
  have rr := congrArg embed r
  rw [map_sub,product,product] at rr
  have hh := congrArg embed h
  rw [half,map_sub,product,product] at hh
  apply faithful
  rw [two,inner,map_sub,product,map_add,product,product,map_sub]
  linear_combination (1 + embed (d q)*embed (rot q (rot q u))) * hh -
    embed (a q)*embed u * rr

theorem halfLaw (q : ℕ) : Cut.coeff q = half q (Cut.coeff q) := by
  let t := Mult.fix deg (half q)
  have ht : t = half q t := funext (Mult.equation (triHalf q))
  have e := only (triTwo q) (doubleLaw q) (bridge q ht)
  rw [e]; exact ht

theorem uniqueHalf (q : ℕ) (h : u = half q u) : u = Cut.coeff q :=
  only (triHalf q) h (halfLaw q)
end
end CutEq
