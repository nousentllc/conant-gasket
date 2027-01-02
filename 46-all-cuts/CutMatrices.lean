import CutTransfer
open Six Formal PowerSeries
namespace CutOps
noncomputable section

def sm (q e : ℕ) : Ink.Mat := fun n i => (Conant.kap (Cut.b q) e i n : K)
def jm (q e : ℕ) : Ink.Mat := fun n i => (Conant.jap (Cut.b q) e i n : K)
theorem smCoeff (q e n i : ℕ) : sm q e n i = coeff n (E e * G q ^ i) := by
  let p : Polynomial ℤ := (1+Polynomial.X)^e * Conant.Qp (Cut.b q)^i
  change (p.coeff n : K) = _
  have h := Polynomial.coeff_map (p:=p) (Int.castRingHom K) n
  rw [Int.coe_castRingHom] at h
  rw [← h,← Polynomial.coeff_coe]
  simp [p,Conant.Qp,G,E]

theorem truncS (q n k : ℕ) (hk : k ≤ n) (f : W) :
    coeff k (substG q f) = coeff k (∑ i ∈ Finset.range (n+2), C (coeff i f)*G q^i) := by
  rw [substG,expand,map_sum]
  simp only [coeff_C_mul]
  apply Finset.sum_subset (Finset.range_mono (by omega))
  intro i _ hi
  rw [Finset.mem_range] at hi
  have z := X_pow_dvd_iff.mp (pow_dvd_pow_of_dvd (X_dvd_iff.mpr (g0 q)) i) k (by omega)
  rw [z,mul_zero]

theorem asS (q e : ℕ) : lin (sm q e) = S q e := by
  funext f
  apply PowerSeries.ext
  intro n
  let t : W := ∑ i ∈ Finset.range (n+2), C (coeff i f)*G q^i
  have eq : coeff n (S q e f) = coeff n (E e*t) := by
    rw [S,mulDD,mulDD]
    apply Mult.dc
    intro i j h
    rw [truncS q n j (by omega)]
  rw [eq,lin,coeff_mk]
  unfold t
  rw [Finset.mul_sum,map_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [smCoeff,mul_left_comm _ (C _),coeff_C_mul,mul_comm]

theorem shiftJ (q e : ℕ) (f : W) : J q e f = drop (S q e f) - S q e (drop f) := by
  have h := congrArg (substG q) (expandDrop f)
  rw [map_mul,subX,map_sub,show substG q (C (constantCoeff f)) = C (constantCoeff f)
      from subst_C _] at h
  apply X_mul_cancel
  rw [mul_sub,mul_comm X (drop _),expandDrop,S,map_mul,E0,substG,constHom,one_mul,S,J]
  have k := expandDrop (E e)
  rw [E0,map_one] at k
  rw [← shift] at h
  unfold substG at *
  linear_combination C (constantCoeff f)*k + E e*h

theorem asJ (q e : ℕ) : lin (jm q e) = J q e := by
  funext f
  rw [shiftJ,← asS]
  apply PowerSeries.ext
  intro n
  rw [map_sub,drop,coeff_mk,lin,lin,lin,coeff_mk,coeff_mk,coeff_mk]
  have a (i : ℕ) : jm q e n i = sm q e (n+1) i - (if i=0 then 0 else sm q e n (i-1)) := by
    by_cases h : i = 0 <;> simp [jm,sm,Conant.jap,h]
  simp only [a,sub_mul,Finset.sum_sub_distrib]
  congr 1
  · rw [Finset.sum_range_succ _ (n+2)]
    simp [sm,Conant.kap_eq_zero _ _ (Nat.lt_succ_self (n+1))]
  · rw [Finset.sum_range_succ' _ (n+1),Finset.sum_range_succ _ (n+1)]
    simp [drop,sm,Conant.kap_eq_zero _ _ (Nat.lt_succ_self n)]

theorem basisS (q e n i : ℕ) : coeff n (S q e (X^i)) = sm q e n i := by
  rw [S,map_pow,subX,smCoeff]
theorem basisJ (q e n i : ℕ) : coeff n (J q e (X^i)) = jm q e n i := by
  rw [shiftJ,map_sub,drop,coeff_mk,basisS]
  cases i with
  | zero =>
    have h : drop (X^0) = 0 := by ext k; simp [drop,coeff_one]
    rw [h]
    simp [S,jm,sm,Conant.jap]
  | succ i =>
    have h : drop (X^(i+1)) = X^i := by
      ext k
      rw [drop,coeff_mk,pow_succ',coeff_succ_X_mul]
    rw [h,basisS]
    simp [jm,sm,Conant.jap]

theorem scaleS (q e n i : ℕ) : matrix (S q e) n i * 2^ReachBudget.tri i =
    sm q e n i * 2^ReachBudget.tri n := by
  rw [matrix,basis,(scale q e _ _).1,coeff_C_mul,basisS]; field_simp
theorem scaleJ (q e n i : ℕ) : matrix (J q e) n i * 2^ReachBudget.tri i =
    jm q e n i * 2^ReachBudget.tri n := by
  rw [matrix,basis,(scale q e _ _).2,coeff_C_mul,basisJ]; field_simp
end
end CutOps
