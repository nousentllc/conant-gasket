import Core
open Reach Escape Mult Six MeasureTheory Filter ReachBudget
open scoped Topology
namespace Page
noncomputable section

abbrev Pens := Grid → ℤ
def weightR (i : Grid) := tri (i.1+1) + tri i.2
def scaled (p : Pens) (i : Grid) : K := (p i : K)*2^wt i
def records (x : F) (p q : Pens) :=
  ∀ k, x k = scaled p k + ∑ i ∈ Finset.range (k.1+1) ×ˢ Finset.range (k.2+1),
    convEntry tau k i * scaled q i
-- k is K-1 in the paper. A truncated subtraction produces divisibility by 1
-- automatically for weights at least k.
def readyAt (k : ℕ) (p q : Pens) :=
  (∀ i, (2:ℤ)^(k-wt i) ∣ p i) ∧ (∀ i, (2:ℤ)^(k-weightR i) ∣ q i)
theorem atOrigin {x : F} {p q : Pens} (h : records x p q) : x (0,0) = (p (0,0) : K) := by
  rw [h]
  simp [scaled,wt,tri,convEntry,divX]
theorem penNonzero {x : F} {p q : Pens} (h : records x p q) (hp : p (0,0) ≠ 0) : x ≠ 0 := by
  intro z
  have H := atOrigin h
  rw [z] at H
  exact hp (Int.cast_eq_zero.mp H.symm)

theorem divScaled (k w : ℕ) (a : ℤ) (h : (2:ℤ)^(k-w) ∣ a) :
    ‖(a:K)*2^w‖ ≤ dy k := by
  obtain ⟨m,rfl⟩ := h
  rw [Int.cast_mul,Int.cast_pow,Int.cast_ofNat,mul_comm _ (m:K),mul_assoc,← pow_add,
    norm_mul,norm_pow,normTwo]
  apply (mul_le_of_le_one_left (by positivity) (show ‖(m:K)‖ ≤ 1 from
    Padic.norm_int_le_one (p:=2) m)).trans
  exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)

theorem extraX (k i : Grid) (lt : i.1 < k.1) :
    weightR i ≤ wt i + cross k i := by
  have c : i.1 ≤ i.1*(k.1-i.1) := by
    simpa using Nat.mul_le_mul_left i.1 (show 1 ≤ k.1-i.1 by omega)
  unfold weightR wt cross
  rw [tri]
  omega

theorem readyTerm (n : ℕ) (q : Pens) (h : ∀ i, (2:ℤ)^(n-weightR i) ∣ q i)
    (k i : Grid) : ‖convEntry tau k i * scaled q i‖ ≤ dy n := by
  unfold convEntry
  split
  · rename_i le
    rcases lt_or_eq_of_le le.1 with lt|eq
    · have hw := extraX k i lt
      have hd : (2:ℤ)^(n-(wt i+cross k i)) ∣ q i :=
        dvd_trans (pow_dvd_pow _ (by omega)) (h i)
      rw [scaled,mul_assoc,mul_comm ((2:K)^cross k i),mul_assoc,← pow_add]
      rw [norm_mul]
      exact (mul_le_of_le_one_left (norm_nonneg _) ((coord tau _).trans unit)).trans
        (divScaled _ _ _ hd)
    · have z : k-i = (0,k.2-i.2) := Prod.ext (show k.1-i.1=0 by omega) rfl
      rw [z,divX,zero_mul,zero_mul,norm_zero]; exact (dypos _).le
  · rw [zero_mul,norm_zero]; exact (dypos _).le

theorem fromReady {x : F} {p q : Pens} {n : ℕ} (h : records x p q) (hr : readyAt n p q) :
    ‖x‖ ≤ dy n := by
  apply (bound _ _ (dypos _).le).mpr
  intro k
  rw [h]
  apply (Padic.nonarchimedean _ _).trans
  exact max_le (divScaled _ _ _ (hr.1 k)) (sumBound _ _ _ (dypos _).le
    (fun i _ => readyTerm n q hr.2 k i))

def reachesReady (n : ℕ) := {w : Addr | ∃ t p q, records (orbit w t) p q ∧ readyAt n p q}
theorem toEver (n : ℕ) : reachesReady n ⊆ ever n := by
  rintro w ⟨t,p,q,h,hr⟩
  exact Set.mem_iUnion.mpr ⟨t,fromReady h hr⟩
end
end Page
