import Reindex
open Real
noncomputable section
namespace Atlas
open Lineage.Histogram
def z (s : Bool) := readout D1.spec s D1.spec.sink

theorem identifies (s : Bool) {i : ℕ} (h : i < D1.spec.types.width) :
    readout D1.spec s i = z s ↔ i = D1.spec.sink := by
  cases s
  · exact Iff.rfl
  · exact maps D1.fit h (by decide +kernel)

theorem flowCong {f g : ℕ → ℝ} (h : ∀ i < D1.spec.types.width, f i = g i) (n : ℕ) :
    flow D1.spec f n 0 = flow D1.spec g n 0 :=
  le_antisymm (mono D1.fit (fun i hi => (h i hi).le) n 0 (originOK D1.fit).1.1)
    (mono D1.fit (fun i hi => (h i hi).ge) n 0 (originOK D1.fit).1.1)

theorem atSink (s : Bool) (n : ℕ) :
    fullCount s n (z s) = 8^n - M D1.spec n ∧ qty D1.spec s n (z s) = 0 := by
  constructor
  · rw [M,← totalFlow D1.spec n 0,← subFlow]
    apply flowCong
    intro i hi
    simp only [live,identifies s hi]; split <;> norm_num
  · have u : qty D1.spec s n (z s) = flow D1.spec (fun i => (0:ℝ) * live D1.spec i) n 0 := by
      apply flowCong
      intro i hi
      simp only [cell,identifies s hi,live,zero_mul]; split <;> rfl
    rw [u,scaleFlow,zero_mul]

theorem elsewhere (s : Bool) (n j : ℕ) (h : j ≠ z s) :
    fullCount s n j = qty D1.spec s n j := by
  apply flowCong
  intro i hi
  rw [cell,live]
  split
  · next e =>
      have a : i ≠ D1.spec.sink := fun u => h (e.symm.trans ((identifies s hi).mpr u))
      rw [ite_eq_right a]
  · rfl

theorem wholeLaw (s : Bool) (n : ℕ) : whole s n = entropy D1.spec s n := by
  have u : z s ∈ Finset.range (bins D1.spec s) := Finset.mem_range.mpr
    (within F s (i:=D1.spec.sink) (by decide +kernel))
  let l := Finset.range (bins D1.spec s)
  have t := Finset.sum_congr (s₁:=l.erase (z s)) rfl
    (f:=fun j => negMulLog (fullCount s n j / 8^n))
    (g:=fun j => negMulLog (qty D1.spec s n j / 8^n))
    (fun j hj => by rw [elsewhere s n j (Finset.mem_erase.mp hj).1])
  unfold whole entropy
  rw [← Finset.add_sum_erase _ (fun j => negMulLog (fullCount s n j / 8^n)) u,
      ← Finset.add_sum_erase _ (fun j => negMulLog (qty D1.spec s n j / 8^n)) u,
      (atSink s n).1,(atSink s n).2,zero_div,negMulLog_zero,zero_add,sub_div,
      div_self (by positivity)]
  unfold l at t
  rw [t]; rfl

theorem realTable {v n : ℕ} {a b : Data} {p r : Sorter}
    (hn : n ≤ 17) (e : vector n = v) (h : checkData v n a b p r = true) :
    entropy D1.spec false n = hist (counts a) (8^17) ∧
    entropy D1.spec true n = hist (counts b) (8^17) := by
  subst v
  simp only [checkData,Bool.and_eq_true,beq_iff_eq] at h
  rw [← wholeLaw,← wholeLaw true,← h.1.2,← h.2]
  exact ⟨(readHist false n hn p h.1.1.1).symm,(readHist true n hn r h.1.1.2).symm⟩

theorem compareBits {a b : Data} {k : ℕ}
    (h : Lineage.Entropy.higher (counts a) (counts b)) (t : cert a k = true) :
    hist (counts b) (8^17) < hist (counts a) (8^17) := by
  have x : (counts a).sum = 8^17 := (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp t).1).2
    |> beq_iff_eq.mp
  have z := higherBits _ _ h (by rw [x]; decide)
  rw [← h.1,x,Nat.cast_pow,Nat.cast_ofNat] at z
  exact z
end Atlas
