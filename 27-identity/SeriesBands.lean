import Rect
open Six Reach Ink PowerSeries
open Mult (Series)
namespace Formal
noncomputable section
def lin (a : Ink.Mat) (f : W) : W :=
  mk fun n => ∑ i ∈ Finset.range (n+2), a n i * coeff i f

theorem linSub (a : Ink.Mat) (f g : W) : lin a (f-g) = lin a f - lin a g := by
  apply PowerSeries.ext
  intro n
  simp only [lin,coeff_mk,map_sub,mul_sub,Finset.sum_sub_distrib]

theorem rect (a b : Ink.Mat) (r : Series) : two a b r = Ymap (lin b) (Xmap (lin a) r) := by
  funext p
  rw [two,Finset.sum_product_right]
  simp only [Ymap,Xmap,flip,lin,coeff_mk,get,Finset.mul_sum,mul_assoc]
  apply Finset.sum_congr rfl; intro j _; apply Finset.sum_congr rfl; intro i _; exact mul_left_comm _ _ _

theorem revRect (a b : Ink.Mat) (r : Series) : two a b r = Xmap (lin a) (Ymap (lin b) r) := by
  funext p
  rw [two,Finset.sum_product]
  simp only [Ymap,Xmap,flip,lin,coeff_mk,get,Finset.mul_sum,mul_assoc]

theorem kapCoeff (e i n : ℕ) :
    (Conant.kap 2 e i n : K) = coeff n ((1+X:W)^e * q^i) := by
  let p : Polynomial ℤ := (1+Polynomial.X)^e * Conant.Qp 2^i
  change (p.coeff n : K) = _
  have h := Polynomial.coeff_map (p:=p) (Int.castRingHom K) n
  rw [Int.coe_castRingHom] at h
  rw [← h,← Polynomial.coeff_coe]
  simp [p,Conant.Qp,q]

theorem trunc (n k : ℕ) (hk : k ≤ n) (f : W) :
    coeff k (sq f) = coeff k (∑ i ∈ Finset.range (n+2), C (coeff i f)*q^i) := by
  rw [sq,expand,map_sum]
  simp only [coeff_C_mul]
  apply Finset.sum_subset (Finset.range_mono (by omega))
  intro i _ hi
  rw [Finset.mem_range] at hi
  have z := X_pow_dvd_iff.mp (pow_dvd_pow_of_dvd (X_dvd_iff.mpr q0) i) k (by omega)
  rw [z,mul_zero]

theorem pullFormula (e : ℕ) (f : W) :
    lin (fun n i => (Conant.kap 2 e i n : K)) f = (1+X)^e * sq f := by
  apply PowerSeries.ext
  intro n
  let t : W := ∑ i ∈ Finset.range (n+2), C (coeff i f)*q^i
  have eq : coeff n ((1+X)^e * sq f) = coeff n ((1+X)^e * t) := by
    rw [mulDD,mulDD]
    apply Mult.dc
    intro i j h
    rw [trunc n j (by omega)]
  rw [eq,lin,coeff_mk]
  unfold t
  rw [Finset.mul_sum,map_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [kapCoeff,mul_left_comm _ (C _),coeff_C_mul,mul_comm]

theorem linPull (e : Bool) (f : W) :
    lin (PP e) f = (1+X)^e.toNat * sq f := pullFormula _ _

theorem zeroJ (e : Bool) (g : W) :
    lin (JJ e) (X*g) = (1+X)^(1+e.toNat)*sq g := by
  rw [← pullFormula]
  apply PowerSeries.ext
  intro n
  rw [lin,lin,coeff_mk,coeff_mk,Finset.sum_range_succ']
  simp only [coeff_zero_eq_constantCoeff,map_mul,constantCoeff_X,zero_mul,mul_zero,add_zero,
    coeff_succ_X_mul,JJ,japSucc]
  rw [Finset.sum_range_succ (n:=n+1) (f:=fun i =>
    (Conant.kap 2 (1+e.toNat) i n : K)*coeff i g),Conant.kap_eq_zero _ _ (Nat.lt_succ_self n)]
  simp

theorem clearJ (e : Bool) (f : W) (h : constantCoeff f = 0) :
    q * lin (JJ e) f = (1+X) * lin (PP e) f := by
  obtain ⟨g,rfl⟩ := X_dvd_iff.mpr h
  rw [zeroJ,linPull,map_mul,sqX,pow_add]; ring

theorem onAxis (e : Bool) (f : W) :
    lin (JJ e) (eps*f) = lin (PP e) f := by
  apply mul_left_cancel₀ (show q ≠ 0 from axisNZ (by norm_num))
  rw [clearJ e _ (by simp [eps0]),linPull,linPull,map_mul,← sqEps]
  ring

theorem pullZero (r : Series) : two (PP false) (PP false) r = swing r := by
  have eq : lin (PP false) = sq := by funext f; simp [linPull]
  rw [rect,eq]; rfl

theorem yLin (e : Bool) (r : Series) :
    Ymap (lin (PP e)) r = prod (ay ((1+X)^e.toNat)) (Ymap sq r) := by
  apply rows
  intro i
  rw [runY,linPull,ayProduct,runY]

theorem xLin (e : Bool) (r : Series) :
    Xmap (lin (PP e)) r = prod (ax ((1+X)^e.toNat)) (Xmap sq r) := by
  rw [Xmap,yLin,transposeProd]; rfl

theorem pullRule (e f : Bool) (r : Series) :
    embed (two (PP e) (PP f) (mulTau r)) = T * embed (two (PP e) (PP f) r) := by
  have rule (s : Series) :
      two (PP e) (PP f) s =
        prod (ay ((1+X)^f.toNat)) (prod (ax ((1+X)^e.toNat)) (swing s)) := by
    rw [rect,xLin,yLin,yProduct,axFixed sq (fun c => subst_C c)]
    rfl
  have eq : mulTau r = prod Mult.coeff r := faithful ((multiply r).trans (product _ _).symm)
  rw [rule,rule,eq,swingProd,T,pullZero]
  repeat rw [product]
  ring
end
end Formal
