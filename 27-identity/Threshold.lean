import Kill
import Radius
open Reach Six Page Escape MeasureTheory Ink Filter
open scoped Topology
namespace Fast
noncomputable section

def budgets (R : ℕ) (x : F) := {b : ℝ | 0 ≤ b ∧ light R x b}
def cap (R : ℕ) (x : F) := sInf (budgets R x)

theorem feasible (R : ℕ) (x : F) : ‖x‖ ∈ budgets R x := by
  refine ⟨norm_nonneg _,?_⟩
  intro r n _
  constructor
  · intro i _
    exact (coord x _).trans (le_mul_of_one_le_left (norm_nonneg _) (one_le_pow₀ (by norm_num)))
  · exact fun k _ => qBound _ _ (fun _ => coord x _) k

theorem least (R : ℕ) (x : F) : cap R x ∈ budgets R x := by
  have ne : (budgets R x).Nonempty := ⟨_,feasible R x⟩
  refine ⟨le_csInf ne (fun _ h => h.1),?_⟩
  intro r n hn
  constructor
  · intro i hi
    rw [mul_comm,← div_le_iff₀ (by positivity : (0:ℝ)<2^n)]
    apply le_csInf ne
    intro b hb
    rw [div_le_iff₀ (by positivity),mul_comm]
    exact (hb.2 r n hn).1 i hi
  · intro k hk
    exact le_csInf ne (fun _ h => (h.2 r n hn).2 k hk)

theorem sharp {R : ℕ} {x : F} {a : Grid} (bad : ¬light R x ‖x a‖) :
    ‖x a‖ < cap R x := by
  by_contra! h
  apply bad
  intro r n hn
  have t := (least R x).2 r n hn
  exact ⟨fun i hi => (t.1 _ hi).trans (mul_le_mul_of_nonneg_left h (by positivity)),
    fun i hi => (t.2 _ hi).trans h⟩

-- Only the lower signal estimate remains here. The input can have
-- arbitrarily large fast coefficients relative to cap R x.
def SignalAt (R : ℕ) (x : F) :=
  ∃ w : Address, killing w ∧ w.length ≤ 4 ∧
    ∃ r l k, 22 ≤ l ∧ k ≤ l ∧ cap R x ≤ 2*‖Q (slice r (walk x w) l) k‖

theorem signalPeak {R : ℕ} (hR : 5 ≤ R) {x : F} {a : Grid} (top : topAt R x a)
    (bad : ¬light R x ‖x a‖) (s : SignalAt R x) :
    ∃ w : Address, w.length ≤ 4 ∧ Free.peak (walk x w) := by
  obtain ⟨w,hw,len,r,l,k,hl,hk,h⟩ := s
  have strong := sharp bad
  have p := (norm_nonneg _).trans_lt strong
  have upper := shortBound hR p.le (least R x).2
    (fun i hi => (top.2 i hi).trans strong.le) w hw len
  have q : ‖Q (slice r (walk x w) l) k‖ ≤ ‖walk x w‖ :=
    qBound _ _ (fun _ => coord _ _) k
  exact ⟨w,len,r,l,k,hl,hk,by linarith,by linarith⟩

def Signals (R : ℕ) := ∀ v : Address, ∀ a, topAt R (walk blank v) a →
    ¬light R (walk blank v) ‖walk blank v a‖ → SignalAt R (walk blank v)

theorem fromSignals (o : Origin) (s : ∃ R ≥ 22, Signals R) :
    law (⋂ k, B k) = 0 ∧ Tendsto (law ∘ B) atTop (𝓝 0) := by
  obtain ⟨R,hR,h⟩ := s
  exact Free.decay o ⟨R,hR,fun v a t b => signalPeak (by omega) t b (h v a t b)⟩
end
end Fast
