import FacetChecks
/-! # From the shortest side to every side

`trip`, `ends` and `hit` are computed on a side of length `8 + c`.  Here they are shown to describe a side of length `2^K + c` for every `K ≥ 3`. -/
set_option linter.all false
namespace Facets

theorem ble_f {a b : ℕ} (h : b < a) : Nat.ble a b = false := by
  rw [Bool.eq_false_iff, Ne, Nat.ble_eq]; omega
theorem beq_f {a b : ℕ} (h : Nat.beq a b = false) : a ≠ b := by
  rintro rfl; simp at h

theorem cl_eq (W i : ℕ) : cl W i = if i < 3 then i else if W ≤ i + 3 then i + 8 - W else 3 + i % 2 := by
  unfold cl
  by_cases h : i < 3
  · rw [show Nat.blt i 3 = true by rw [Nat.blt_eq]; exact h, if_pos h, cond_true]
  · rw [if_neg h, show Nat.blt i 3 = false from ble_f (by omega), cond_false]
    by_cases h' : W ≤ i + 3
    · rw [show Nat.ble W (i + 3) = true by rw [Nat.ble_eq]; exact h', if_pos h', cond_true]
    · rw [ble_f (by omega), if_neg h', cond_false]

theorem pow_form {K : ℕ} (h : 3 ≤ K) : ∃ u, 1 ≤ u ∧ 2 ^ K = 8 * u := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le h
  exact ⟨2 ^ m, Nat.one_le_two_pow, by rw [pow_add]; norm_num⟩

theorem rep_cross {u c a b i : ℕ} (hu : 1 ≤ u) (hc : 1 ≤ c ∧ c ≤ 2) (ha : a ≤ 1) (hb : b ≤ 1) (hi : i < 2 * (8 * u + c) - a - b) :
    ∃ j < 2 * (8 + c) - a - b, cl (2 * (8 + c) - a - b) j = cl (2 * (8 * u + c) - a - b) i ∧
      cl (8 + c) ((a + j) / 2) = cl (8 * u + c) ((a + i) / 2) ∧ (a + j) % 2 = (a + i) % 2 := by
  by_cases h1 : i < 8
  · refine ⟨i, by omega, ?_, ?_, rfl⟩ <;> simp only [cl_eq] <;> split_ifs <;> omega
  by_cases h2 : 2 * (8 * u + c) - a - b ≤ i + 8
  · refine ⟨i - (16 * u - 16), by omega, ?_, ?_, by omega⟩ <;> simp only [cl_eq] <;> split_ifs <;> omega
  · refine ⟨if i % 4 < 2 then 8 + i % 4 else 4 + i % 4, by split_ifs <;> omega, ?_, ?_, by split_ifs <;> omega⟩ <;>
      simp only [cl_eq] <;> split_ifs <;> omega

theorem rep_pair {u c p : ℕ} (hu : 1 ≤ u) (hc : 1 ≤ c ∧ c ≤ 2) (hp : p + 1 < 8 * u + c) :
    ∃ q, q + 1 < 8 + c ∧ cl (8 + c) q = cl (8 * u + c) p ∧ cl (8 + c) (q + 1) = cl (8 * u + c) (p + 1) := by
  by_cases h1 : p < 3
  · refine ⟨p, by omega, ?_, ?_⟩ <;> simp only [cl_eq] <;> split_ifs <;> omega
  by_cases h2 : 8 * u + c ≤ p + 4
  · refine ⟨p - (8 * u - 8), by omega, ?_, ?_⟩ <;> simp only [cl_eq] <;> split_ifs <;> omega
  · refine ⟨4 - p % 2, by omega, ?_, ?_⟩ <;> simp only [cl_eq] <;> split_ifs <;> omega

theorem rep_place {u c X : ℕ} (hu : 1 ≤ u) (hc : 1 ≤ c ∧ c ≤ 2) (hX : X < 2 * (8 * u + c)) :
    ∃ Z < 2 * (8 + c), (Z = X ∧ X < 8 ∨ Z + 16 * u = X + 16 ∧ 2 * (8 * u + c) ≤ X + 8 ∨ 8 ≤ X ∧ X + 8 < 2 * (8 * u + c) ∧ 4 ≤ Z ∧ Z ≤ 10) ∧
      (1 ≤ Z ↔ 1 ≤ X) ∧ cl (8 + c) ((Z - 1) / 2) = cl (8 * u + c) ((X - 1) / 2) ∧ ((Z - 1) / 2 + 1 < 8 + c ↔ (X - 1) / 2 + 1 < 8 * u + c) := by
  by_cases h1 : X < 8
  · refine ⟨X, by omega, Or.inl ⟨rfl, h1⟩, Iff.rfl, ?_, by omega⟩; simp only [cl_eq] <;> split_ifs <;> omega
  by_cases h2 : 2 * (8 * u + c) ≤ X + 8
  · refine ⟨X - (16 * u - 16), by omega, Or.inr (Or.inl ⟨by omega, h2⟩), by omega, ?_, by omega⟩; simp only [cl_eq] <;> split_ifs <;> omega
  · refine ⟨7 + (X - 7) % 4, by omega, Or.inr (Or.inr ⟨by omega, by omega, by omega, by omega⟩), by omega, ?_, by omega⟩
    simp only [cl_eq]; split_ifs <;> omega

/-! ### The three descriptions -/

section
variable {L L' : Bool} {c c' d K p : ℕ} {s : Slab}

theorem mem_spots {W p : ℕ} (h : spot s W p = true) (hp : p < W) : p ∈ spots s W := by
  simp [spots, h, hp]

/-- A start on the long side, seen on the shortest one. -/
theorem rep_spot (hf : fits L c s L' c' d = true) (h0 : 1 ≤ c) (hL : L = true → c ≤ 2 ∧ 3 ≤ K) (hp : spot s (size L c K) p = true) :
    ∃ q ∈ spots s (size L c 3),
      (∀ i < width s (size L c K), ∃ j < width s (size L c 3), cls L' (width s (size L c 3)) j = cls L' (width s (size L c K)) i ∧
        cls L (size L c 3) ((start s (size L c 3) q + j) / 2) = cls L (size L c K) ((start s (size L c K) p + i) / 2) ∧
        (start s (size L c 3) q + j) % 2 = (start s (size L c K) p + i) % 2) ∧
      (outer c s = false → cls L (size L c 3) ((start s (size L c 3) q + width s (size L c 3)) / 2) = cls L (size L c K) ((start s (size L c K) p + width s (size L c K)) / 2) ∧
        (start s (size L c 3) q + width s (size L c 3)) % 2 = (start s (size L c K) p + width s (size L c K)) % 2 ∧
        start s (size L c K) p + width s (size L c K) < 2 * size L c K) ∧
      (outer c s = true → start s (size L c K) p + width s (size L c K) = 2 * size L c K) := by
  cases L with
  | false =>
    cases s with
    | fix l w =>
      simp only [fits, Bool.not_false, Bool.true_and, Bool.and_eq_true, Nat.ble_eq] at hf
      have e : p = 0 := by simpa [spot] using hp
      subst e
      refine ⟨0, mem_spots (by simp [spot]) (by simp only [size, cond_false]; omega), fun i hi => ⟨i, hi, rfl, rfl, rfl⟩, fun ho => ⟨rfl, rfl, ?_⟩, fun ho => ?_⟩
      · have : l + w ≠ 2 * c := beq_f ho
        simp only [start, width, size, cond_false]; omega
      · have : l + w = 2 * c := by simpa [outer] using ho
        simpa only [start, width, size, cond_false] using this
    | _ => simp [fits] at hf
  | true =>
    obtain ⟨hc, hK⟩ := hL rfl
    obtain ⟨u, hu, e⟩ := pow_form hK
    have e3 : size true c 3 = 8 + c := by simp [size]
    have eK : size true c K = 8 * u + c := by simp [size, e]
    rw [eK] at hp; rw [e3, eK]
    cases s with
    | fix l w => simp [fits] at hf
    | cross a b =>
      simp only [fits, Bool.true_and, Bool.and_eq_true, Nat.ble_eq, Nat.beq_eq] at hf
      obtain ⟨rfl, hs, ha, hb, hc'⟩ := hf
      have e : p = 0 := by simpa [spot] using hp
      subst e
      refine ⟨0, mem_spots (by simp [spot]) (by omega), fun i hi => ?_, fun ho => ?_, fun ho => ?_⟩
      · obtain ⟨j, hj, a1, a2, a3⟩ := rep_cross hu ⟨h0, hc⟩ ha hb hi
        exact ⟨j, hj, a1, a2, a3⟩
      · have : b ≠ 0 := beq_f ho
        simp only [start, width, cls, cond_true, cl_eq]
        refine ⟨?_, by omega, by omega⟩; split_ifs <;> omega
      · have : b = 0 := by simpa [outer] using ho
        simp only [start, width]; omega
    | left w =>
      simp only [fits, Bool.true_and, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true', Nat.beq_eq] at hf
      obtain ⟨rfl, hs, hw⟩ := hf
      have e : p = 0 := by simpa [spot] using hp
      subst e
      refine ⟨0, mem_spots (by simp [spot]) (by omega), fun i hi => ⟨i, hi, rfl, ?_, rfl⟩, fun ho => ⟨?_, rfl, ?_⟩, fun ho => by simp [outer] at ho⟩
      · simp only [width] at hi; simp only [start, cls, cond_true, cl_eq]; split_ifs <;> omega
      · simp only [start, width, cls, cond_true, cl_eq]; split_ifs <;> omega
      · simp only [start, width]; omega
    | right w =>
      simp only [fits, Bool.true_and, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true', Nat.beq_eq] at hf
      obtain ⟨rfl, hs, hw⟩ := hf
      have e : p = 0 := by simpa [spot] using hp
      subst e
      refine ⟨0, mem_spots (by simp [spot]) (by omega), fun i hi => ⟨i, hi, rfl, ?_, ?_⟩, fun ho => by simp [outer] at ho, fun ho => ?_⟩
      · simp only [width] at hi; simp only [start, cls, cond_true, cl_eq]; split_ifs <;> omega
      · simp only [start]; omega
      · simp only [start, width]; omega
    | pair cp =>
      simp only [spot, Bool.and_eq_true, Nat.beq_eq, Nat.blt_eq] at hp
      simp only [fits, Bool.true_and, Bool.and_eq_true, Bool.not_eq_true', Nat.beq_eq] at hf
      obtain ⟨rfl, hs⟩ := hf
      obtain ⟨q, hq, q1, q2⟩ := rep_pair hu ⟨h0, hc⟩ hp.2
      refine ⟨q, mem_spots (by simp [spot, Nat.blt_eq, q1, hp.1, hq]) (by omega), fun i hi => ⟨i, hi, rfl, ?_, ?_⟩, fun ho => ⟨?_, ?_, ?_⟩, fun ho => by simp [outer] at ho⟩
      · simp only [width] at hi
        simp only [start, cls, cond_true]
        interval_cases i
        · rw [show (2 * q + 1 + 0) / 2 = q by omega, show (2 * p + 1 + 0) / 2 = p by omega]; exact q1
        · rw [show (2 * q + 1 + 1) / 2 = q + 1 by omega, show (2 * p + 1 + 1) / 2 = p + 1 by omega]; exact q2
      · simp only [start]; omega
      · simp only [start, width, cls, cond_true]
        rw [show (2 * q + 1 + 2) / 2 = q + 1 by omega, show (2 * p + 1 + 2) / 2 = p + 1 by omega]; exact q2
      · simp only [start, width]; omega
      · simp only [start, width]; omega

theorem trip_mem (hf : fits L c s L' c' d = true) (h0 : 1 ≤ c) (hL : L = true → c ≤ 2 ∧ 3 ≤ K) (hp : spot s (size L c K) p = true)
    {i : ℕ} (hi : i < width s (size L c K)) :
    (cls L' (width s (size L c K)) i, cls L (size L c K) ((start s (size L c K) p + i) / 2), (start s (size L c K) p + i) % 2) ∈ trip L c s L' := by
  obtain ⟨q, hq, h, -⟩ := rep_spot hf h0 hL hp
  obtain ⟨j, hj, a1, a2, a3⟩ := h i hi
  simp only [trip, List.mem_flatMap, List.mem_map, List.mem_range]
  exact ⟨q, hq, j, hj, by rw [a1, a2, a3]⟩

theorem ends_mem (hf : fits L c s L' c' d = true) (h0 : 1 ≤ c) (hL : L = true → c ≤ 2 ∧ 3 ≤ K) (hp : spot s (size L c K) p = true)
    (ho : outer c s = false) (hodd : oddEnd L c s = true) :
    cls L (size L c K) ((start s (size L c K) p + width s (size L c K)) / 2) ∈ ends L c s ∧
      (start s (size L c K) p + width s (size L c K)) % 2 = 1 ∧ start s (size L c K) p + width s (size L c K) < 2 * size L c K := by
  obtain ⟨q, hq, -, h, -⟩ := rep_spot hf h0 hL hp
  obtain ⟨a1, a2, a3⟩ := h ho
  refine ⟨?_, ?_, a3⟩
  · simp only [ends, List.mem_map]; exact ⟨q, hq, a1⟩
  · rw [← a2]; exact Nat.eq_of_beq_eq_true (List.all_eq_true.1 hodd q hq)

theorem outer_end (hf : fits L c s L' c' d = true) (h0 : 1 ≤ c) (hL : L = true → c ≤ 2 ∧ 3 ≤ K) (hp : spot s (size L c K) p = true)
    (ho : outer c s = true) : start s (size L c K) p + width s (size L c K) = 2 * size L c K := by
  obtain ⟨q, hq, -, -, h⟩ := rep_spot hf h0 hL hp; exact h ho

theorem hit_rep (h0 : 1 ≤ c) (hL : L = true → c ≤ 2 ∧ 3 ≤ K) {X : ℕ} (hX : X < 2 * size L c K) :
    ∃ Z < 2 * size L c 3, ∀ s L' c' d, fits L c s L' c' d = true → hit s (size L c 3) Z = true → hit s (size L c K) X = true := by
  cases L with
  | false => exact ⟨X, hX, fun _ _ _ _ _ h => h⟩
  | true =>
    obtain ⟨hc, hK⟩ := hL rfl
    obtain ⟨u, hu, e⟩ := pow_form hK
    have e3 : size true c 3 = 8 + c := by simp [size]
    have eK : size true c K = 8 * u + c := by simp [size, e]
    rw [eK] at hX; rw [e3, eK]
    obtain ⟨Z, hZ, z1, z2, z3, z4⟩ := rep_place hu ⟨h0, hc⟩ hX
    refine ⟨Z, hZ, fun s L' c' d hf h => ?_⟩
    cases s with
    | fix l w => simp [fits] at hf
    | cross a b =>
      simp only [fits, Bool.true_and, Bool.and_eq_true, Nat.ble_eq, Nat.beq_eq] at hf
      simp only [hit, Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq] at h ⊢; omega
    | left w =>
      simp only [fits, Bool.true_and, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true', Nat.beq_eq] at hf
      simp only [hit, Nat.blt_eq] at h ⊢; omega
    | right w =>
      simp only [fits, Bool.true_and, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true', Nat.beq_eq] at hf
      simp only [hit, Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq] at h ⊢; omega
    | pair cp =>
      simp only [hit, Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq, Nat.beq_eq] at h ⊢
      exact ⟨z2.1 h.1, z3 ▸ h.2.1, z4.1 h.2.2⟩

theorem hit_spot {W X : ℕ} (hf : fits L c s L' c' d = true) (h : hit s W X = true) (hW : 2 ≤ W ∨ L = false) :
    ∃ p, spot s W p = true ∧ start s W p ≤ X ∧ X < start s W p + width s W := by
  cases s with
  | fix l w => refine ⟨0, by simp [spot], ?_⟩; simpa only [hit, start, width, Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq] using h
  | cross a b => refine ⟨0, by simp [spot], ?_⟩; simp only [hit, Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq] at h; simp only [start, width]; omega
  | left w => refine ⟨0, by simp [spot], ?_⟩; simp only [hit, Nat.blt_eq] at h; simp only [start, width]; omega
  | right w =>
    refine ⟨0, by simp [spot], ?_⟩; simp only [hit, Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq] at h; simp only [start, width]; omega
  | pair cp =>
    simp only [hit, Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq, Nat.beq_eq] at h
    refine ⟨(X - 1) / 2, by simp [spot, Nat.blt_eq, h.2.1, h.2.2], ?_⟩; simp only [start, width]; omega

/-- The length of a piece is that of the new side. -/
theorem width_eq {K' : ℕ} (hf : fits L c s L' c' d = true) (hc : 1 ≤ c)
    (hK : L' = true → K' = if L then K + 1 else 3 + d) (hd : L' = true → d ≤ 1) : width s (size L c K) = size L' c' K' := by
  cases L <;> cases L' <;> cases s <;>
    simp only [fits, Bool.true_and, Bool.false_and, Bool.not_true, Bool.not_false, Bool.and_eq_true, Nat.ble_eq, Nat.beq_eq, cond_true, cond_false, Bool.or_eq_true, Bool.false_eq_true, and_false, false_and] at hf
  · simpa [width, size] using hf.2
  · have h1 := hK rfl; have h2 := hd rfl
    simp only [Bool.false_eq_true, if_false] at h1; subst h1
    interval_cases d <;> simp_all [width, size]
  · simpa [width, size] using hf.1
  · simpa [width, size] using hf.1
  · simpa [width, size] using hf
  · have h1 := hK rfl; simp only [if_true] at h1; subst h1
    simp only [width, size, cond_true, pow_succ]; omega
end
end Facets
