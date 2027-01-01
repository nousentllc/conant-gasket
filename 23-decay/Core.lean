import Soft
import Fair
open Reach Escape Mult Six MeasureTheory Filter
open scoped Topology
namespace Page
noncomputable section

-- m bounds the square and the high line residuals. The part removed by Q
-- need only satisfy the weaker estimate 2^n m on an exterior line n.
def light (R : ℕ) (x : F) (m : ℝ) :=
  ∀ row n, R < n →
    (∀ k, k < 2 → ‖slice row x n k‖ ≤ 2^n*m) ∧
    (∀ k, edge row n k → ‖Q (slice row x n) k‖ ≤ m)

def topAt (R : ℕ) (x : F) (a : Grid) :=
  rad a ≤ R ∧ ∀ k, rad k ≤ R → ‖x k‖ ≤ ‖x a‖

theorem chooseTop (R : ℕ) (x : F) : ∃ a, topAt R x a := by
  let S := Finset.range (R+1) ×ˢ Finset.range (R+1)
  have mem (k : Grid) : k ∈ S ↔ rad k ≤ R := by
    simp [S,rad,max_le_iff]
  obtain ⟨a,ha,h⟩ := Finset.exists_max_image S (fun k => ‖x k‖)
    ⟨(0,0),(mem _).mpr (by simp [rad])⟩
  exact ⟨a,(mem _).mp ha,fun k hk => h k ((mem _).mpr hk)⟩

theorem edgeBound (u : ℕ → K) (n k : ℕ) (m : ℝ) (hm : 0 ≤ m)
    (h : ∀ i, i < 2 → ‖u i‖ ≤ 2^n*m) (q : ‖Q u k‖ ≤ m) : ‖u k‖ ≤ 2^n*m := by
  by_cases a : k < 2
  · exact h k a
  rw [Q,ite_eq_right a] at q
  let v := (-1:K)^k * 2^ReachBudget.tri k * u 1
  have hv : ‖v‖ ≤ 2^n*m := by
    unfold v
    rw [norm_mul,qfactor]
    exact (mul_le_of_le_one_left (norm_nonneg _) (by
      unfold dy; exact pow_le_one₀ (by norm_num) (by norm_num))).trans (h 1 (by decide))
  have z : ‖u k + v‖ ≤ 2^n*m :=
    q.trans (le_mul_of_one_le_left hm (one_le_pow₀ (by norm_num)))
  simpa using subB z hv

theorem coreEnvelope (R : ℕ) (x : F) (a : Grid) (t : topAt R x a)
    (l : light R x ‖x a‖) : envelope x ‖x a‖ := by
  rintro ⟨i,j⟩
  by_cases b : rad (i,j) ≤ R
  · exact (t.2 _ b).trans (le_mul_of_one_le_left (norm_nonneg _) (one_le_pow₀ (by norm_num)))
  change ¬max i j ≤ R at b
  rcases le_or_gt i j with h|h
  · have c := l false j (by omega)
    rw [rad,max_eq_right (show (i,j).1 ≤ (i,j).2 from h)]
    exact edgeBound (slice false x j) j i _ (norm_nonneg _) c.1 (c.2 i (by simpa [edge]))
  · have c := l true i (by omega)
    rw [rad,max_eq_left (show (i,j).2 ≤ (i,j).1 from h.le)]
    exact edgeBound (slice true x i) i j _ (norm_nonneg _) c.1 (c.2 j (by simp [edge]; omega))

theorem coreWeak (R : ℕ) (x : F) (a : Grid) (t : topAt R x a)
    (l : light R x ‖x a‖) (ne : x ≠ 0) : weakCorner R 0 x := by
  have h := coreEnvelope R x a t l
  have p : 0 < ‖x a‖ := by
    by_contra! hn
    have zero := le_antisymm hn (norm_nonneg _)
    apply ne
    apply ZeroAtInftyContinuousMap.ext
    intro k
    have hi := h k
    rw [zero,mul_zero] at hi
    exact norm_le_zero_iff.mp hi
  refine ⟨a.1,a.2,(le_max_left _ _).trans t.1,(le_max_right _ _).trans t.1,?_,p⟩
  simpa using h

theorem twoCases {μ : Measure Addr} (good : Good signal) (fair : Fair μ)
    (R r : ℕ) (ρ : ℝ) (x : F) (ne : x ≠ 0)
    (fast : ∀ a, topAt R x a → ¬light R x ‖x a‖ → Hits R r ρ μ x) :
    min (1/budget (R+1) (R+2)) (ρ*(1/budget R r)) ≤ (μ (stays x)).toReal := by
  obtain ⟨a,t⟩ := chooseTop R x
  by_cases h : light R x ‖x a‖
  · exact (min_le_left _ _).trans (weakMass good fair R 0 _ (coreWeak R x a t h ne))
  · exact (min_le_right _ _).trans (restart good fair R r ρ x (fast a t h))

theorem reducedDecay {μ : Measure Addr} (good : Good signal) (fair : Fair μ)
    (R r : ℕ) (ρ : ℝ) (hp : 0 < ρ)
    (ne : ∀ u, walk blank u ≠ 0)
    (fast : ∀ u a, topAt R (walk blank u) a → ¬light R (walk blank u) ‖walk blank u a‖ →
      Hits R r ρ μ (walk blank u))
    (B : ℕ → Set Addr) (ready : ∀ k, B k ≤ᵐ[μ] ever k) :
    Tendsto (μ ∘ B) atTop (𝓝 0) := by
  have h := budgetPos R r
  have g := budgetPos (R+1) (R+2)
  apply bubbleLimit μ fair.fin (min (1/budget (R+1) (R+2)) (ρ*(1/budget R r)))
    (by positivity) _ B ready
  intro t v
  let u := List.ofFn v
  rw [← cellList v,mul_comm]
  have sub : stays blank ∩ cyl u ⊆ cyl u \ lost :=
    fun _ hw => ⟨hw.2, staysOutside hw.1⟩
  have U := ENNReal.toReal_mono (fair.fin _) (measure_mono (μ:=μ) sub)
  rw [fair.restart] at U
  exact (mul_le_mul_of_nonneg_left (twoCases good fair R r ρ _ (ne u) (fast u))
    ENNReal.toReal_nonneg).trans U
end
end Page
