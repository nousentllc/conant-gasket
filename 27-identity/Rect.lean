import RadicalLaw
open Six Reach Ink PowerSeries
open Mult (Series)
namespace Formal
noncomputable section

def row (r : Series) (i : ℕ) : W := mk fun j => r (i,j)
def flip (r : Series) : Series := fun k => r (k.2,k.1)
def Ymap (f : W → W) (r : Series) : Series := fun k => coeff k.2 (f (row r k.1))
def Xmap (f : W → W) (r : Series) := flip (Ymap f (flip r))
def ax (f : W) : Series := fun k => if k.2=0 then coeff k.1 f else 0
def ay (f : W) : Series := flip (ax f)

theorem get (r : Series) (i j : ℕ) : coeff j (row r i) = r (i,j) := coeff_mk _ _
theorem invol (r : Series) : flip (flip r) = r := rfl

theorem transposeProd (a b : Series) : flip (prod a b) = prod (flip a) (flip b) := by
  funext p
  simp only [flip,prod,box,Finset.sum_product,Prod.fst_sub,Prod.snd_sub]
  rw [Finset.sum_comm]; rfl

theorem runY (f : W → W) (r : Series) (i : ℕ) :
    row (Ymap f r) i = f (row r i) := by
  apply PowerSeries.ext
  intro j
  rw [get]; rfl

theorem rows {a b : Series} (h : ∀ i, row a i = row b i) : a=b := by
  funext k
  rw [← get a k.1 k.2,← get b k.1 k.2,h]

theorem rowProduct (a b : Series) (i : ℕ) :
    row (prod a b) i = ∑ j ∈ Finset.range (i+1), row a j * row b (i-j) := by
  apply PowerSeries.ext
  intro k
  rw [get,prod,box,Finset.sum_product,map_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [mulDD]
  simp only [Mult.D,get,Prod.mk_sub_mk]

theorem yProduct (f : W →+* W) (a b : Series) :
    Ymap f (prod a b) = prod (Ymap f a) (Ymap f b) := by
  apply rows
  intro i
  simp only [runY,rowProduct,map_sum,map_mul]

theorem xProduct (f : W →+* W) (a b : Series) :
    Xmap f (prod a b) = prod (Xmap f a) (Xmap f b) := by
  rw [Xmap,transposeProd,yProduct,transposeProd]
  rfl

theorem rowAy (f : W) (i : ℕ) : row (ay f) i = if i=0 then f else 0 := by
  apply PowerSeries.ext
  intro j
  rw [get]
  by_cases h : i=0 <;> simp [ay,ax,flip,h]

theorem embedY (f : W) : embed (ay f) = C f := by
  apply PowerSeries.ext
  intro i
  rw [coeff_C]
  apply PowerSeries.ext
  intro j
  rw [read,← rowAy,get]

theorem embedX (f : W) : embed (ax f) = PowerSeries.map C f := by
  apply PowerSeries.ext
  intro i
  rw [coeff_map]
  apply PowerSeries.ext
  intro j
  rw [read,coeff_C]; rfl

theorem ayProduct (f : W) (r : Series) (i : ℕ) :
    row (prod (ay f) r) i = f*row r i := by
  rw [rowProduct]
  simp [rowAy]

theorem axProduct (f : W) (r : Series) (i j : ℕ) :
    prod (ax f) r (i,j) = Mult.D i (fun a b => coeff a f * r (b,j)) := by
  have h := congrArg (coeff i) (ayProduct f (flip r) j)
  rw [get,ay,← transposeProd,mulDD] at h
  simpa only [Mult.D,get,flip] using h

theorem ayAxis (f : W →+* W) (a : W) : Ymap f (ay a) = ay (f a) := by
  apply rows
  intro i
  rw [runY,rowAy,rowAy]
  split <;> simp

theorem axFixed (f : W →+* W) (h : ∀ c, f (C c) = C c) (a : W) :
    Ymap f (ax a) = ax a := by
  apply rows
  intro i
  have eq : row (ax a) i = C (coeff i a) := by
    apply PowerSeries.ext
    intro j
    rw [get,coeff_C]; rfl
  rw [runY,eq,h]

theorem sx (a : W) : Ymap sq (Xmap sq (ax a)) = ax (sq a) := by
  unfold Xmap
  rw [show flip (ax a) = ay a from rfl,ayAxis]
  exact axFixed sq (fun c => subst_C c) _

theorem sy (a : W) : Ymap sq (Xmap sq (ay a)) = ay (sq a) := by
  unfold Xmap ay
  rw [invol,axFixed sq (fun c => subst_C c)]
  exact ayAxis _ _

def swing (r : Series) := Ymap sq (Xmap sq r)

theorem swingProd (a b : Series) : swing (prod a b) = prod (swing a) (swing b) := by
  rw [swing,xProduct,yProduct]; rfl

theorem yAdd (f : W →+* W) (a b : Series) : Ymap f (a+b) = Ymap f a + Ymap f b := by
  have eq (u v : Series) (i : ℕ) : row (u+v) i = row u i + row v i := by
    apply PowerSeries.ext
    intro j
    rw [map_add,get,get,get]; rfl
  apply rows
  intro i
  rw [eq,runY,eq,map_add,runY,runY]

theorem swingAdd (a b : Series) : swing (a+b) = swing a + swing b := by
  have eq (u v : Series) : flip (u+v) = flip u + flip v := rfl
  simp only [swing,Xmap,eq,yAdd]

theorem swingSub (a b : Series) : swing (a-b) = swing a - swing b := by
  rw [eq_sub_iff_add_eq,← swingAdd,sub_add_cancel]
end
end Formal
