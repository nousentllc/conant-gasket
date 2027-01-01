import Pens
import Truncate
import Residue
open Reach Escape Mult Six MeasureTheory Filter
open scoped Topology
namespace Page
noncomputable section

-- This records the precise remaining finite arithmetic obligation. It compares
-- the actual infinite-space output with the final, checked residue vector.
def matchesTable (x : F) : Prop :=
  ∀ i j : ℕ, ∀ hi : i < 6, ∀ hj : j < 6,
    ‖x (i,j) - (Residue.v8 ⟨6*i+j,by omega⟩ : K)‖ ≤ 1/8

def Calibration := matchesTable signal

theorem fourNorm : ‖(4:K)‖ = 1/4 := by
  rw [show (4:K) = 2*2 by norm_num,norm_mul,normTwo]
  norm_num

theorem smallResidue (l : Fin 36) : ‖(Residue.v8 l : K)‖ ≤ 1/4 := by
  obtain ⟨m,hm⟩ := Nat.dvd_of_mod_eq_zero (Residue.signal.1 l)
  rw [hm,Nat.cast_mul,Nat.cast_ofNat,norm_mul,fourNorm]
  exact mul_le_of_le_one_right (by norm_num) (by simpa using Padic.norm_int_le_one (p:=2) m)

theorem finiteFacts (x : F) (c : matchesTable x) :
    (∀ k : Grid, rad k < 6 → ‖x k‖ ≤ 1/4) ∧ ‖x (2,2)‖ = 1/4 ∧
    (∀ i j, 2 ≤ i → i < 6 → 2 ≤ j → j < 6 →
      (i ≠ 2 ∨ j ≠ 2) → ‖x (i,j)‖ ≤ 1/8) := by
  refine ⟨?_,?_,?_⟩
  · rintro ⟨i,j⟩ hk
    change max i j < 6 at hk
    have a := (c i j (by omega) (by omega)).trans (show (1:ℝ)/8 ≤ 1/4 by norm_num)
    have b := smallResidue ⟨6*i+j,by omega⟩
    simpa using (Padic.nonarchimedean _ _).trans (max_le a b)
  · have a := c 2 2 (by decide) (by decide)
    have he : (⟨6*2+2,by decide⟩ : Fin 36) = 14 := by decide
    rw [he] at a
    rw [Residue.signal.2.1,Nat.cast_ofNat] at a
    exact (protect _ _ _ a (by rw [fourNorm]; norm_num)).trans fourNorm
  · intro i j hi hi' hj hj' ne
    let l : Fin 36 := ⟨6*i+j,by omega⟩
    have z := Residue.signal.2.2 l (by unfold l; simp; omega) (by unfold l; simp; omega)
      (by unfold l; simp; omega)
    have a := c i j hi' hj'
    change ‖x (i,j) - (Residue.v8 l : K)‖ ≤ 1/8 at a
    rw [z,Nat.cast_zero,sub_zero] at a
    exact a

theorem calibrated (c : Calibration) : Good signal := by
  have f := finiteFacts signal c
  exact finiteSignal f.1 f.2.1 f.2.2

def PenWitness := ∀ u, ∃ p q, records (walk blank u) p q ∧ p (0,0) ≠ 0
def HeavyHits (R r : ℕ) (ρ : ℝ) (μ : Measure Addr) :=
  ∀ u a, topAt R (walk blank u) a → ¬light R (walk blank u) ‖walk blank u a‖ →
    Hits R r ρ μ (walk blank u)

theorem conclusion {μ : Measure Addr} (c : Calibration) (fair : Fair μ)
    (R r : ℕ) (ρ : ℝ) (hp : 0 < ρ) (pen : PenWitness) (fast : HeavyHits R r ρ μ)
    (B : ℕ → Set Addr) (ready : ∀ k, B k ≤ᵐ[μ] reachesReady k) :
    Tendsto (μ ∘ B) atTop (𝓝 0) := by
  apply reducedDecay (calibrated c) fair R r ρ hp _ fast B
  · intro k
    filter_upwards [ready k] with w hw
    exact fun hw' => toEver k (hw hw')
  · intro u
    obtain ⟨p,q,h,ne⟩ := pen u
    exact penNonzero h ne
end
end Page
