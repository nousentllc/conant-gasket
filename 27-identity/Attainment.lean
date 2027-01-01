import Tracking
open Reach Six Escape Page Filter
namespace Fast
noncomputable section

def weight (x : F) (r : Bool) (n k : ℕ) :=
  if k < 2 then ‖slice r x n k‖ / 2^n else ‖Q (slice r x n) k‖

theorem tests {R : ℕ} {x : F} {M : ℝ} (hR : 5 ≤ R) (p : 0 ≤ M) :
    light R x M ↔ ∀ r n k, R < n → edge r n k → weight x r n k ≤ M := by
  constructor
  · intro l r n k hn hk
    rw [weight]
    split
    · rw [div_le_iff₀ (by positivity),mul_comm]; exact (l r n hn).1 k (by assumption)
    · exact (l r n hn).2 k hk
  · intro l r n hn
    constructor
    · intro i hi
      have h := l r n i hn (by cases r <;> simp [edge] <;> omega)
      rwa [weight,ite_eq_left hi,div_le_iff₀ (by positivity),mul_comm] at h
    · intro k hk
      by_cases h : k < 2
      · simpa [Q,h] using p
      · simpa [weight,h] using l r n k hn hk

theorem attained {R : ℕ} {x : F} (hR : 5 ≤ R) (p : 0 < cap R x) :
    ∃ r n k, R < n ∧ edge r n k ∧ weight x r n k = cap R x := by
  have hh := Metric.tendsto_nhds.mp (zero_at_infty x) (cap R x / 2) (by positivity)
  rw [cocompact_eq_cofinite, eventually_cofinite] at hh
  obtain ⟨m,hm⟩ := (hh.image rad).bddAbove
  let L := max m (R+1)
  let s : Finset (Bool × ℕ × ℕ) :=
    (Finset.univ ×ˢ (Finset.range (L+1) ×ˢ Finset.range (L+1))).filter
      fun a => R < a.2.1 ∧ a.2.2+a.1.toNat ≤ a.2.1
  have mem (r : Bool) (n k : ℕ) : (r,n,k) ∈ s ↔ R < n ∧ edge r n k ∧ n ≤ L := by
    simp [s,edge]; omega
  obtain ⟨⟨r,n,k⟩,ht,high⟩ := Finset.exists_max_image s (fun a => weight x a.1 a.2.1 a.2.2)
    ⟨(false,R+1,0),(mem _ _ _).mpr (by simp [edge,L])⟩
  obtain ⟨hn,hk,_⟩ := (mem _ _ _).mp ht
  refine ⟨r,n,k,hn,hk,le_antisymm ((tests hR p.le).mp (least R x).2 r n k hn hk) ?_⟩
  let b := max (cap R x/2) (weight x r n k)
  have hb : 0 ≤ b := (show 0 ≤ cap R x / 2 by positivity).trans (le_max_left _ _)
  have small : b ∈ budgets R x := by
    refine ⟨hb,(tests hR hb).mpr ?_⟩
    intro t j i hj hi
    by_cases u : j ≤ L
    · exact (high (t,j,i) ((mem _ _ _).mpr ⟨hj,hi,u⟩)).trans (le_max_right _ _)
    have h (a : ℕ) : ‖slice t x j a‖ ≤ cap R x / 2 := by
      by_contra! bad
      have v : rad (point t j a) ≤ m := hm ⟨_,by simpa [slice] using bad.le,rfl⟩
      unfold L at u
      cases t <;> simp [point,rad] at v <;> omega
    apply le_trans _ (le_max_left _ _)
    rw [weight]
    split
    · exact (div_le_self (norm_nonneg _) (one_le_pow₀ (by norm_num))).trans (h i)
    · exact qBound _ _ h i
  have t : cap R x ≤ b := csInf_le (show BddBelow (budgets R x) from ⟨0,fun _ h => h.1⟩) small
  exact (le_max_iff.mp t).resolve_left (by linarith)
end
end Fast
