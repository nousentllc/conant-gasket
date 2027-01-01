import Trial
import Pilot

namespace Lineage.Histogram
theorem powers (l : Data) (h : checks l = true) :
    (counts l).all (· != 0) = true ∧ Entropy.lower K (counts l) = lower l := by
  induction l with
  | nil => exact ⟨rfl,rfl⟩
  | cons p l ih =>
    obtain ⟨n,b⟩ := p
    simp only [checks,List.all_cons,Bool.and_eq_true,beq_iff_eq,Nat.shiftRight_eq_div_pow] at h
    have pos := Nat.two_pow_pos b
    have lo := (Nat.le_div_iff_mul_le pos).mp (show 1 ≤ n^K / 2^b by omega)
    have hi := (Nat.div_lt_iff_lt_mul pos).mp (show n^K / 2^b < 2 by omega)
    rw [Nat.one_mul] at lo
    rw [← Nat.pow_succ'] at hi
    have nz : n^K ≠ 0 := by omega
    have npos : n ≠ 0 := by
      intro e
      exact nz (by rw [e,Nat.zero_pow (show 0 < K by decide)])
    have eq : (n^K).log2 = b := by
      have := (Nat.le_log2 nz).mpr lo
      have := (Nat.log2_lt nz).mpr hi
      omega
    have H := ih (by simpa [checks,Nat.shiftRight_eq_div_pow] using h.2)
    rw [show counts ((n,b)::l) = n :: counts l by rfl]
    exact ⟨by simp [npos,H.1],by rw [Entropy.lower,eq,H.2]; simp [lower]⟩

theorem convertCert (l : Data) (v : Nat) (h : cert l v = true) :
    Entropy.cert (counts l) v = true := by
  simp only [cert,Bool.and_eq_true,beq_iff_eq] at h
  obtain ⟨a,b⟩ := powers l h.1.1
  simp only [Entropy.cert,Bool.and_eq_true,beq_iff_eq]
  exact ⟨⟨a,h.1.2⟩,b.trans h.2⟩
end Lineage.Histogram
namespace Lineage.Entropy
def ord1 := Histogram.counts Histogram.ord1
def ord10 := Histogram.counts Histogram.ord10
theorem cert_ord1 : cert ord1 55340232221128654848 = true :=
  Histogram.convertCert _ _ Histogram.cert_ord1
theorem cert_ord10 : cert ord10 50781336964698210304 = true :=
  Histogram.convertCert _ _ Histogram.cert_ord10
end Lineage.Entropy
