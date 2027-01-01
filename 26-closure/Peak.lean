import Pairing
open Six Reach
namespace Bit
noncomputable section
open Classical
abbrev Bits := List Bool
def paths : ℕ → Finset Bits
  | 0 => {[]}
  | t+1 => (paths t).image (false :: ·) ∪ (paths t).image (true :: ·)

theorem splitCard (U V : Finset Bits) :
    ((U.image (false :: ·)) ∪ (V.image (true :: ·))).card = U.card + V.card := by
  rw [Finset.card_union_of_disjoint, Finset.card_image_of_injective,
      Finset.card_image_of_injective]
  · exact fun _ _ h => (List.cons.inj h).2
  · exact fun _ _ h => (List.cons.inj h).2
  · simp [Finset.disjoint_left]

theorem lengthPath {t : ℕ} {v : Bits} (hv : v ∈ paths t) : v.length = t := by
  induction t generalizing v with
  | zero => simp [paths] at hv; simp [hv]
  | succ t ih =>
    simp only [paths,Finset.mem_union,Finset.mem_image] at hv
    rcases hv with ⟨w,hw,rfl⟩|⟨w,hw,rfl⟩ <;> simp [ih hw]

theorem cardPaths (t : ℕ) : (paths t).card = 2^t := by
  induction t with
  | zero => simp [paths]
  | succ t ih => rw [paths,splitCard,ih,pow_succ]; omega

def goodAt (B : ℕ) (s : S) (t : ℕ) :=
  (paths t).filter fun w => ∃ i ≤ B, (1:ℝ)/2 ≤ ‖unforced s w i‖

theorem splitGood (B : ℕ) (s : S) (t : ℕ) :
    (goodAt B s (t+1)).card =
    (goodAt B (A false s) t).card + (goodAt B (A true s) t).card := by
  unfold goodAt
  rw [paths, Finset.filter_union, Finset.filter_image, Finset.filter_image, splitCard]
  rfl

theorem endGood {B i : ℕ} (s : S) (hi : i ≤ B) (h : (1:ℝ)/2 ≤ ‖s i‖) :
    (goodAt B s 0).card = 1 := by
  have H : ∃ j ≤ B, (1:ℝ)/2 ≤ ‖unforced s [] j‖ := ⟨i,hi,h⟩
  simp only [goodAt, paths, Finset.filter_singleton,H, ite_true,Finset.card_singleton]

theorem twoPeaks {B : ℕ} (hB : 2 ≤ B) (s : S) (hz : normalized s)
    (h : supB s 1) (hu : ‖s 2‖=1) (n : ℕ) :
    2^n ≤ 2*(goodAt B s n).card := by
  cases n with
  | zero => rw [endGood s hB (by rw [hu]; norm_num)]; decide
  | succ n =>
    rw [splitGood,pow_succ]
    have sub : paths n ⊆ goodAt B (A false s) n ∪ goodAt B (A true s) n := by
      intro w hw
      rcases pair s hz h hu w with u|u
      · exact Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨hw,2,hB,u⟩)
      · exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨hw,2,hB,u⟩)
    have H := (Finset.card_le_card sub).trans (Finset.card_union_le _ _)
    rw [cardPaths] at H
    omega

theorem localized {B : ℕ} (hB : 2 ≤ B) (s : S) (hz : normalized s) (h : supB s 1)
    (m : ℕ) (hm : 2 ≤ m) (hu : ‖s m‖=1) (n : ℕ) (fit : m ≤ B+n) :
    2^n ≤ 2*(goodAt B s n).card := by
  induction n generalizing s m with
  | zero => rw [endGood s (i:=m) (by omega) (by rw [hu]; norm_num)]; decide
  | succ n ih =>
    by_cases u : ‖s 2‖=1
    · exact twoPeaks hB s hz h u _
    have next (e : Bool) : 2^n ≤ 2*(goodAt B (A e s) n).card := by
      by_cases hi : m=3
      · subst m
        apply twoPeaks hB _ (normA _ _) (nonexp _ _ h _)
        rw [second s hz,add_comm]
        have z : ‖s 2‖ < 1 := lt_of_le_of_ne (h 2) u
        exact (protect _ _ ‖s 2‖ (by rw [add_sub_cancel_left,norm_mul,odd,one_mul])
          (by rwa [hu])).trans hu
      have hh : 4 ≤ m := by
        by_contra! bad
        have : m=2 := by omega
        exact u (this ▸ hu)
      apply ih _ (normA _ _) (nonexp _ _ h _) (m-1) (by omega) _ (by omega)
      have p := qShift e s 1 (by norm_num) h (m-1) (by omega)
      rw [Nat.sub_add_cancel (by omega : 1 ≤ m)] at p
      exact (protect _ _ _ p (by rw [hu]; norm_num)).trans hu
    rw [splitGood,pow_succ]
    have := next true
    have := next false
    omega
end
end Bit
