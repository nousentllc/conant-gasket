import R19Cross
open Six Reach Ink Formal PowerSeries
open Mult (Series)
namespace Sprint
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 4096

def halfMap (s : Series) := flip (Ymap sr s)
theorem halfProd (a b : Series) :
    halfMap (prod a b) = prod (halfMap a) (halfMap b) := by
  unfold halfMap; rw [yProduct,transposeProd]
theorem halfPlus (a b : Series) : halfMap (a+b) = halfMap a + halfMap b := by
  unfold halfMap; rw [yAdd]; rfl
theorem halfMinus (a b : Series) : halfMap (a-b) = halfMap a - halfMap b := by
  apply eq_sub_iff_add_eq.mpr; rw [← halfPlus,sub_add_cancel]
theorem halfAxis : halfMap (ax eps) = ay eps := by
  unfold halfMap
  rw [axFixed sr (by intro c; change subst rt (C c) = _; rw [subst_C]; rfl)]
  rfl
theorem halfTwice (x : Series) : halfMap (halfMap x) = subRoot x := by
  rw [toRoot]; rfl

def defect (x : Series) := (x - ax eps) + prod (ax eps) (prod x (halfMap x))

theorem recur : defect Mult.coeff =
    prod (ax eps) (prod Mult.coeff (halfMap (defect Mult.coeff))) -
    prod (ay eps) (prod (subRoot Mult.coeff) (defect Mult.coeff)) := by
  apply faithful
  have h := congrArg embed fixedSeries
  unfold defect
  simp only [halfPlus,halfMinus,halfAxis,halfProd,halfTwice,map_add,map_sub,product]
  simp only [Formal.factor,map_add,map_sub,product] at h
  linear_combination h

def Below (s : Series) (n : ℕ) := ∀ p, p.1+p.2 < n → s p = 0
theorem lowProd {x : Series} {n : ℕ} (h : Below x n) (a : Series) : Below (prod a x) n := by
  intro p hp
  apply Finset.sum_eq_zero
  intro i hi
  rw [h (p-i) (by simp only [Prod.fst_sub,Prod.snd_sub]; omega),mul_zero]
theorem raiseProd {x a : Series} {n : ℕ} (h : Below x n) (b : a (0,0) = 0) :
    Below (prod a x) (n+1) := by
  intro p hp
  apply Finset.sum_eq_zero
  intro i hi
  by_cases z : i = (0,0)
  · rw [z,b,zero_mul]
  have r := Finset.mem_product.mp hi
  simp only [Finset.mem_range] at r
  have y : i.1 ≠ 0 ∨ i.2 ≠ 0 := by by_contra! e; exact z (Prod.ext e.1 e.2)
  rw [h (p-i) (by simp only [Prod.fst_sub,Prod.snd_sub]; omega),mul_zero]
theorem lowHalf {x : Series} {n : ℕ} (h : Below x n) : Below (halfMap x) n := by
  rintro ⟨i,j⟩ hp
  change i+j < n at hp
  change Ymap sr x (j,i) = 0
  rw [yRoot]
  apply Finset.sum_eq_zero
  intro l hl
  rw [h (j,l) (by have := Finset.mem_range.mp hl; dsimp; omega),zero_mul]

theorem vanishDefect (n : ℕ) : Below (defect Mult.coeff) n := by
  induction n with
  | zero => intro p h; omega
  | succ n ih =>
    have b : ax eps (0,0) = 0 := by simp [ax,coeff_zero_eq_constantCoeff,eps0]
    have c : ay eps (0,0) = 0 := b
    intro p hp
    rw [recur,Pi.sub_apply,raiseProd (lowProd (lowHalf ih) Mult.coeff) b p hp,
      raiseProd (lowProd ih (subRoot Mult.coeff)) c p hp,sub_zero]

theorem lemma819 :
    Formal.tau * (1 + embed (ax eps) * embed (halfMap Mult.coeff)) = embed (ax eps) := by
  have z : defect Mult.coeff = 0 := by
    funext p; exact vanishDefect (p.1+p.2+1) p (by omega)
  have e := congrArg embed z
  simp only [defect,map_add,map_sub,product,map_zero] at e
  unfold Formal.tau
  linear_combination e
#print axioms Sprint.lemma819
