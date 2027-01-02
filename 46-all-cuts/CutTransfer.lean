import CutShift
open Six PowerSeries Formal CutOps
open Mult (Series)
namespace CutShift
noncomputable section

theorem yS (q e : ℕ) (r : Series) :
    Ymap (S q e) r = prod (ay (E e)) (Ymap (substG q) r) := by
  apply Formal.rows
  intro i
  rw [runY,S,ayProduct,runY]
theorem xS (q e : ℕ) (r : Series) :
    Xmap (S q e) r = prod (ax (E e)) (Xmap (substG q) r) := by
  rw [Xmap,yS,transposeProd]; rfl

theorem pull (q e f : ℕ) (r : Series) :
    embed (Ymap (S q f) (Xmap (S q e) (prod (Cut.coeff q) r))) =
    T q * embed (Ymap (S q f) (Xmap (S q e) r)) := by
  have rule (s : Series) :
      Ymap (S q f) (Xmap (S q e) s) =
        prod (ay (E f)) (prod (ax (E e)) (swing q s)) := by
    rw [xS,yS,yProduct,axFixed (substG q) (fun c => subst_C c)]
    rfl
  rw [rule,rule,swProd,T]
  repeat rw [product]
  ring

theorem liftX (q f : ℕ) (u v : W) (m n : Series)
    (h : prod (ax u) m = prod (ax v) n) :
    embed (ax u) * embed (Ymap (S q f) m) =
    embed (ax v) * embed (Ymap (S q f) n) := by
  have eq := congrArg (Ymap (substG q)) h
  rw [yProduct,yProduct,axFixed (substG q) (fun c => subst_C c),
      axFixed (substG q) (fun c => subst_C c)] at eq
  have z := congrArg embed eq
  rw [product,product] at z
  rw [yS,yS,product,product,mul_left_comm,z,mul_left_comm]

theorem xOnly (q e : ℕ) (m : Series) (zero : row m 0 = 0) :
    prod (ax (G q)) (Xmap (J q e) m) = prod (ax (B q)) (Xmap (S q e) m) := by
  have hh : prod (ay (G q)) (Ymap (J q e) (Formal.flip m)) =
      prod (ay (B q)) (Ymap (S q e) (Formal.flip m)) := by
    apply Formal.rows
    intro i
    rw [ayProduct,ayProduct,runY,runY]
    apply clearJ
    rw [← coeff_zero_eq_constantCoeff,Formal.get,Formal.flip,← Formal.get m 0 i,zero,map_zero]
  have eq := congrArg Formal.flip hh
  rw [transposeProd,transposeProd] at eq
  exact eq

theorem xRule (q e f : ℕ) (r : Series) :
    U q * embed (Ymap (S q f) (Xmap (J q e) (prod (Cut.coeff q) r))) =
    x q * embed (Ymap (S q f) (Xmap (S q e) (prod (Cut.coeff q) r))) := by
  apply liftX q f (G q) (B q)
  apply xOnly
  have h : row (Cut.coeff q) 0 = 0 := by
    apply PowerSeries.ext
    intro i
    rw [Formal.get,Cut.noX,map_zero]
  rw [rowProduct]
  simp [h]

theorem boundary (q e : ℕ) (r : Series) (i : ℕ) :
    Xmap (J q e) (prod (Cut.coeff q) r) (i,0) = Xmap (S q e) r (i,0) := by
  have h : row (Formal.flip (prod (Cut.coeff q) r)) 0 = Cut.A q * row (Formal.flip r) 0 := by
    rw [transposeProd,rowProduct]
    have eq : row (Formal.flip (Cut.coeff q)) 0 = Cut.A q := by
      apply PowerSeries.ext
      intro n
      rw [Formal.get]; exact (Cut.axis q n).trans (coeff_mk n _).symm
    simp [eq]
  change coeff i (J q e (row (Formal.flip (prod (Cut.coeff q) r)) 0)) =
    coeff i (S q e (row (Formal.flip r) 0))
  rw [h,onAxis]

theorem yRule (q e f : ℕ) (r : Series) :
    V q * (embed (Ymap (J q f) (Xmap (J q e) (prod (Cut.coeff q) r))) -
       embed (Ymap (J q f) (Xmap (S q e) r))) =
    y q * (embed (Ymap (S q f) (Xmap (J q e) (prod (Cut.coeff q) r))) -
       embed (Ymap (S q f) (Xmap (S q e) r))) := by
  rw [V,y,← map_sub,← map_sub,← product,← product]
  apply congrArg embed
  apply Formal.rows
  intro i
  have eq (a b : Series) : row (a-b) i = row a i - row b i := by
    ext n
    rw [map_sub,Formal.get,Formal.get,Formal.get]; rfl
  rw [ayProduct,ayProduct,eq,eq,runY,runY,runY,runY]
  have jsub (a b : W) : J q f a - J q f b = J q f (a-b) := by
    have dr : drop (a-b) = drop a - drop b := by ext n; simp [drop]
    simp only [J,dr,map_sub]; ring
  have ssub (a b : W) : S q f a - S q f b = S q f (a-b) := by simp [S,mul_sub]
  rw [jsub,ssub]
  apply clearJ
  rw [← coeff_zero_eq_constantCoeff,map_sub,Formal.get,Formal.get,boundary,sub_self]

def phi (q : ℕ) (p r : Series) := p + prod (Cut.coeff q) r
def Q (q e : ℕ) (p r : Series) := Xmap (S q e) r + Xmap (J q e) p
def nextR (q e f : ℕ) (p r : Series) := Ymap (S q f) (Q q e p r)
def nextP (q e f : ℕ) (p r : Series) :=
  Ymap (S q f) (Xmap (S q e) p) + Ymap (J q f) (Q q e p r)
def transfer (q e f : ℕ) (s : Series) :=
  Ymap (J q f) (Xmap (J q e) s) + Ymap (S q f) (Xmap (S q e) s) +
    prod (Cut.coeff q) (Ymap (S q f) (Xmap (J q e) s))

theorem colour (q : ℕ) (p r : Series) : phi q p r (0,0) = p (0,0) := by
  simp [phi,prod,Ink.box,Cut.noX]

theorem child (q e f : ℕ) (p r : Series) :
    phi q (nextP q e f p r) (nextR q e f p r) = transfer q e f (phi q p r) := by
  have D (a b : W) : drop (a+b) = drop a + drop b := by ext n; simp [drop]
  have addS (i : ℕ) (a b : W) : S q i (a+b) = S q i a + S q i b := by simp [S,mul_add]
  have addJ (i : ℕ) (a b : W) : J q i (a+b) = J q i a + J q i b := by
    simp only [J,D,map_add]; ring
  have ya (g : W → W) (h : ∀ a b, g (a+b) = g a + g b) (s t : Series) :
      Ymap g (s+t) = Ymap g s + Ymap g t := by
    have rowAdd (a b : Series) (i : ℕ) : row (a+b) i = row a i + row b i := by
      ext n; rw [map_add,Formal.get,Formal.get,Formal.get]; rfl
    apply Formal.rows
    intro i
    rw [rowAdd,runY,rowAdd,h,runY,runY]
  have xa (g : W → W) (h : ∀ a b, g (a+b) = g a + g b) (s t : Series) :
      Xmap g (s+t) = Xmap g s + Xmap g t := by
    rw [Xmap,show Formal.flip (s+t) = Formal.flip s + Formal.flip t from rfl,ya g h]; rfl
  have residual := Ink.clearAction _ _ _ _ _ _ _ _ _ _ _ (reg q) (star q)
    (pull q e f r) (xRule q e f r) (yRule q e f r)
  apply faithful
  simp only [phi,nextP,nextR,transfer,Q,xa _ (addS e),xa _ (addJ e),
    ya _ (addS f),ya _ (addJ f),map_add,product]
  unfold t at residual
  linear_combination -residual
end
end CutShift
