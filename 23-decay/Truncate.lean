import Corner
open Reach Six Mult
namespace Escape
noncomputable section

-- In scaled coordinates, divisibility by eight outside the six by six square.
def closed8 (x : F) := ‖x‖ ≤ 1 ∧ tail x 6 3
def dec6 (A : Band) := ∀ k i, 6 ≤ k → i < 6 → ‖A.coeff k i‖ ≤ dy 3
theorem j6 (e : Bool) : dec6 (J e) :=
  fun k i hk hi => jdec e k i 3 (by omega) (by omega)
theorem p6 (e : Bool) : dec6 (P e) :=
  fun k i hk _ => pdec e k i 3 (by omega)

theorem smallEntry (L : Kernel Grid)
    (h : ∀ k i, 6 ≤ rad k → rad i < 6 → ‖L.entry k i‖ ≤ dy 3)
    (x : F) (hx : closed8 x) : closed8 (L.op x) := by
  refine ⟨(L.contraction x).trans hx.1, ?_⟩
  intro k hk
  change ‖L.run x k‖ ≤ _
  apply sumBound _ _ _ (dypos _).le
  intro i _
  rw [norm_mul]
  by_cases hi : 6 ≤ rad i
  · exact (mul_le_of_le_one_left (norm_nonneg _) (L.unit _ _)).trans (hx.2 _ hi)
  · exact (mul_le_of_le_one_right (norm_nonneg _) ((coord x i).trans hx.1)).trans
      (h _ _ hk (by omega))

theorem tensor6 (A B : Band) (ha : dec6 A) (hb : dec6 B)
    (x : F) (hx : closed8 x) : closed8 ((tensor A B).op x) := by
  apply smallEntry _ _ _ hx
  intro k i hk hi
  change ‖A.coeff k.1 i.1 * B.coeff k.2 i.2‖ ≤ _
  rw [norm_mul]
  unfold rad at *
  rcases le_max_iff.mp hk with h|h
  · exact (mul_le_of_le_one_right (norm_nonneg _) (B.unit _ _)).trans (ha _ _ h (by omega))
  · exact (mul_le_of_le_one_left (norm_nonneg _) (A.unit _ _)).trans (hb _ _ h (by omega))

theorem cross6 (k i : ℕ) (h : 6 ≤ k) (hi : i < 6) (hl : k-i < 6) : 3 ≤ i*(k-i) := by
  rcases (show i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 by omega) with rfl|rfl|rfl|rfl|rfl <;> omega

theorem conv6 (x : F) (hx : closed8 x) : closed8 ((convolution tau unit).op x) := by
  apply smallEntry _ _ _ hx
  intro k i hk hi
  change ‖convEntry tau k i‖ ≤ _
  by_cases hs : 6 ≤ rad (k-i)
  · apply (convLe _ _ _).trans
    apply (decays _).trans
    unfold rad at hs
    exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  have c : 3 ≤ cross k i := by
    unfold rad at hk hi hs
    change ¬ 6 ≤ max (k.1-i.1) (k.2-i.2) at hs
    unfold cross
    rcases le_max_iff.mp hk with h|h
    · have := cross6 k.1 i.1 h (by omega) (by omega)
      omega
    · have := cross6 k.2 i.2 h (by omega) (by omega)
      omega
  unfold convEntry
  split
  · rw [norm_mul,norm_pow,normTwo]
    exact (mul_le_of_le_one_left (by positivity) ((coord tau _).trans unit)).trans
      (pow_le_pow_of_le_one (by norm_num) (by norm_num) c)
  · rw [norm_zero]; exact (dypos _).le

theorem plus6 {x y : F} (a : closed8 x) (b : closed8 y) : closed8 (x+y) :=
  ⟨addBound _ _ _ a.1 b.1, fun k hk => (Padic.nonarchimedean (x k) (y k)).trans
    (max_le (a.2 k hk) (b.2 k hk))⟩
theorem minus6 {x y : F} (a : closed8 x) (b : closed8 y) : closed8 (x-y) :=
  ⟨subF a.1 b.1, fun k hk => subB (a.2 k hk) (b.2 k hk)⟩

theorem transfer6 (e f : Bool) (x : F) (h : closed8 x) : closed8 (op e f x) :=
  plus6 (plus6 (tensor6 _ _ (j6 e) (j6 f) x h) (tensor6 _ _ (p6 e) (p6 f) x h))
    (conv6 _ (tensor6 _ _ (j6 e) (p6 f) x h))
theorem power6 (x : F) (h : closed8 x) (n : ℕ) : closed8 (power x n) := by
  induction n with
  | zero => exact h
  | succ n ih => exact plus6 (minus6 (minus6 (transfer6 true true _ ih)
      (transfer6 true false _ ih)) (transfer6 false true _ ih)) (transfer6 false false _ ih)
theorem walk6 (x : F) (h : closed8 x) (w : Address) : closed8 (walk x w) := by
  induction w generalizing x with
  | nil => exact h
  | cons d w ih => exact ih _ (transfer6 d.1 d.2 x h)
theorem signal6 : closed8 signal := by
  apply walk6
  apply power6
  refine ⟨(spikeNorm 1).trans (norm_one.le),?_⟩
  intro k h
  rw [spikeAt, ite_eq_right (show k ≠ (1,1) by intro eq; subst k; simp [rad] at h), norm_zero]
  exact (dypos _).le

-- All that remains for the parity test is inside the finite square.
theorem finiteSignal (small : ∀ k : Grid, rad k < 6 → ‖signal k‖ ≤ 1/4)
    (peak : ‖signal (2,2)‖ = 1/4)
    (others : ∀ i j, 2 ≤ i → i < 6 → 2 ≤ j → j < 6 →
      (i ≠ 2 ∨ j ≠ 2) → ‖signal (i,j)‖ ≤ 1/8) : Good signal := by
  have out (k : Grid) (h : 6 ≤ rad k) : ‖signal k‖ ≤ 1/8 :=
    (signal6.2 k h).trans (by norm_num [dy])
  refine ⟨(bound _ _ (by norm_num)).mpr ?_,peak,?_⟩
  · intro k
    rcases lt_or_ge (rad k) 6 with h|h
    · exact small _ h
    · exact (out k h).trans (by norm_num)
  · intro i j hi hj h
    by_cases a : 6 ≤ rad (i,j)
    · exact out _ a
    simp only [rad] at a
    exact others _ _ hi (by omega) hj (by omega) h
end
end Escape
