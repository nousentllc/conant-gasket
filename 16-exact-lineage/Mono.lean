import Model1
import Model2
namespace Atlas
variable {c : Sample}

theorem line (p : witness c = true) {i : Nat} (h : i < c.types.width) :
    (∀ j ∈ outputs c.types i, j < c.types.width) ∧
    (i = c.sink → (∀ j ∈ outputs c.types i, j = i) ∧ awake c.types i = false ∧ H c i = 0) ∧
    (i ≠ c.sink → flight c.types (get 21 c.fromRoot i) 7 0 = i ∧
      flight c.types (get 12 c.toRoot i) 4 i = 0 ∧
      0 < H c i ∧ c.low * H c i ≤ 100000000000 * ((outputs c.types i).map (H c)).sum ∧
      100000000000 * ((outputs c.types i).map (H c)).sum ≤ c.high * H c i) := by
  simp only [witness,Bool.and_eq_true] at p
  have a := each p.1.2 i h
  by_cases e : i = c.sink <;>
    simp [checkLine,e,List.all_eq_true] at a ⊢ <;> grind

theorem originOK (p : witness c = true) :
    admissible c 0 ∧ awake c.types 0 = true ∧ label c.types 0 = 0 := by
  simp only [witness,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at p
  exact ⟨p.1.1.1.1,p.1.1.1.2,p.1.1.2⟩

theorem member (q : Types) (i j : Nat) (h : j < 8) : daughter q i j ∈ outputs q i :=
  List.mem_map.mpr ⟨j,List.mem_range.mpr h,rfl⟩

theorem inside (p : witness c = true) {i : Nat} (hi : i < c.types.width)
    (a n : Nat) : flight c.types a n i < c.types.width := by
  induction n with
  | zero => exact hi
  | succ k ih =>
    rw [flight]
    exact (line p ih).1 _ (member _ _ _ (Nat.lt_of_le_of_lt Nat.and_le_right (by decide :
      2^3-1 < (8:Nat))))

theorem tagProjection (p : witness c = true) {i : Nat} (hi : i < c.graph.n)
    (phase : tag c.graph i = 0) :
    label c.free i = grouping c.graph c.types c.free (label c.types i) := by
  simp only [witness,Bool.and_eq_true] at p
  simpa [phase] using each p.2 _ hi

theorem maps (p : witness c = true) {i : Nat} (h : i < c.types.width)
    (hs : c.sink < c.types.width) :
    grouping c.graph c.types c.free i = grouping c.graph c.types c.free c.sink ↔ i = c.sink := by
  simp only [witness,Bool.and_eq_true] at p
  have a := each p.1.2 i h
  simp only [checkLine,Bool.and_eq_true,Bool.or_eq_true,beq_iff_eq,decide_eq_true_eq] at a
  exact by simpa using Bool.eq_iff_iff.mp (a.2.resolve_right (by omega))
end Atlas
