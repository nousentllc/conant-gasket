import CutMatrices
import Precision
open Six Reach ReachBudget Ink Filter Formal
open scoped Topology
namespace CutNorm
noncomputable section
structure Rows (a : Ink.Mat) where
  ent : Ink.Mat
  unit : ∀ n i, ‖ent n i‖ ≤ 1
  scale : ∀ n i, ent n i * 2^tri i = a n i * 2^tri n
  cap : ℕ → ℕ
  stop : ∀ n i, cap i < n → a n i = 0

variable {a b : Ink.Mat}
theorem Rows.zero (A : Rows a) (n i : ℕ) (h : A.cap i < n) : A.ent n i = 0 := by
  apply mul_right_cancel₀ (show (2:K)^tri i ≠ 0 by positivity)
  rw [A.scale,A.stop _ _ h,zero_mul,zero_mul]

def cap (q e i : ℕ) :=
  ((1+Polynomial.X)^e * Conant.Qp (Cut.b q)^i : Polynomial ℤ).natDegree
theorem kapStop (q e i n : ℕ) (h : cap q e i < n) :
    Conant.kap (Cut.b q) e i n = 0 := Polynomial.coeff_eq_zero_of_natDegree_lt h

def sRow (q e : ℕ) : Rows (CutOps.sm q e) where
  ent := CutOps.matrix (CutOps.S q e)
  unit n i := by rw [CutOps.matrixS]; exact Precision.natNorm _
  scale := CutOps.scaleS q e
  cap := cap q e
  stop n i h := by rw [CutOps.sm,kapStop _ _ _ _ h,Int.cast_zero]

def jRow (q e : ℕ) : Rows (CutOps.jm q e) where
  ent := CutOps.matrix (CutOps.J q e)
  unit n i := by rw [CutOps.matrixJ]; exact Precision.natNorm _
  scale := CutOps.scaleJ q e
  cap i := max (cap q e i) (cap q e (i-1))
  stop n i h := by
    rw [CutOps.jm,Conant.jap,kapStop q e i (n+1) (by omega),
      kapStop q e (i-1) n (by omega)]
    simp

def pair (A : Rows a) (B : Rows b) : Kernel Grid where
  support k := Finset.range (k.1+2) ×ˢ Finset.range (k.2+2)
  entry k i := A.ent k.1 i.1 * B.ent k.2 i.2
  unit k i := by
    rw [norm_mul]
    exact (mul_le_of_le_one_left (norm_nonneg _) (A.unit _ _)).trans (B.unit _ _)
  fade i := by
    rw [cocompact_eq_cofinite]
    apply tendsto_const_nhds.congr'
    apply eventually_cofinite.mpr
    apply ((Set.finite_Iic (A.cap i.1)).prod (Set.finite_Iic (B.cap i.2))).subset
    intro k hk
    change ¬ (0:K) = A.ent k.1 i.1 * B.ent k.2 i.2 at hk
    exact ⟨le_of_not_gt (fun h => hk (by rw [A.zero _ _ h,zero_mul])),
      le_of_not_gt (fun h => hk (by rw [B.zero _ _ h,mul_zero]))⟩

theorem pairScale (A : Rows a) (B : Rows b) (x : F) (k : Grid) :
    two a b (raw x) k * 2^wt k = (pair A B).op x k := by
  change _ = (pair A B).run x k
  simp only [two,Kernel.run,pair,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  rw [← unscale x i,wt,wt,pow_add,pow_add]
  linear_combination - b k.2 i.2 * 2^tri k.2 * raw x i * A.scale k.1 i.1 -
    A.ent k.1 i.1 * 2^tri i.1 * raw x i * B.scale k.2 i.2

theorem rawPair (A : Rows a) (B : Rows b) (x : F) :
    raw ((pair A B).op x) = Ymap (lin b) (Xmap (lin a) (raw x)) := by
  rw [← rect]
  funext k
  apply mul_right_cancel₀ (by positivity : (2:K)^wt k ≠ 0)
  rw [unscale,pairScale A B]

theorem rawProd (t : F) (h : ‖t‖ ≤ 1) (x : F) :
    raw ((convolution t h).op x) = prod (raw t) (raw x) := by
  have comm : prod (raw t) (raw x) = prod (raw x) (raw t) := by
    apply faithful
    rw [product,product,mul_comm]
  rw [comm]
  funext k
  apply mul_right_cancel₀ (by positivity : (2:K)^wt k ≠ 0)
  rw [unscale,prod,Finset.sum_mul]
  change (convolution t h).run x k = _
  simp only [Kernel.run,convolution]
  apply Finset.sum_congr rfl
  intro i hi
  have hik : i ≤ k := by simpa [Prod.le_def] using hi
  rw [convEntry,ite_eq_left hik,← unscale t (k-i),← unscale x i]
  have v : (2:K)^wt k = 2^wt (k-i) * 2^cross k i * 2^wt i := by
    rw [← pow_add,← pow_add,splitWt _ _ hik]
  rw [v]; ring

def T (q e f : ℕ) : F →L[K] F :=
  (pair (jRow q e) (jRow q f)).op + (pair (sRow q e) (sRow q f)).op +
  (convolution (Cut.tau q) (Cut.unit q)).op.comp (pair (jRow q e) (sRow q f)).op

theorem rawAdd (u v : F) : raw (u+v) = raw u + raw v := by
  funext p
  change (u p+v p)/_ = u p/_ + v p/_
  rw [add_div]

theorem transferRaw (q e f : ℕ) (x : F) :
    raw (T q e f x) = CutShift.transfer q e f (raw x) := by
  change raw ((pair (jRow q e) (jRow q f)).op x + (pair (sRow q e) (sRow q f)).op x +
    (convolution (Cut.tau q) (Cut.unit q)).op ((pair (jRow q e) (sRow q f)).op x)) = _
  simp only [rawAdd,
    rawPair,rawProd,funext (Cut.rawEq q),CutOps.asJ,CutOps.asS,CutShift.transfer]

theorem concrete (q e f : ℕ) (x : F) : ‖T q e f x‖ ≤ ‖x‖ :=
  addBound _ _ _ (addBound _ _ _ ((pair (jRow q e) (jRow q f)).contraction x)
    ((pair (sRow q e) (sRow q f)).contraction x))
    (((convolution (Cut.tau q) (Cut.unit q)).contraction _).trans
      ((pair (jRow q e) (sRow q f)).contraction x))
end
end CutNorm
