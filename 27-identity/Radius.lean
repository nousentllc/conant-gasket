import Bridge
open Reach Six Page Escape Ink MeasureTheory Filter
open scoped Topology
namespace Free
noncomputable section

-- One projected coefficient, on any sufficiently high line. The source
-- radius, target line, prefix and continuation length may all differ.
def peak (y : F) := ∃ (row : Bool) (l k : ℕ), 22 ≤ l ∧ k ≤ l ∧
  0 < ‖y‖ ∧ ‖y‖ ≤ 32 * ‖Q (slice row y l) k‖

theorem grow {x : F} {R : ℕ} (hR : 22 ≤ R) (h : Hits 22 6 (1/512) law x) :
    Hits R 6 (1/512) law x := by
  obtain ⟨s,d,q,m⟩ := h
  refine ⟨s,d,?_,m⟩
  intro u hu
  obtain ⟨i,j,hi,hj,a,b⟩ := q _ hu
  exact ⟨i,j,hi.trans hR,hj.trans hR,a,b⟩

theorem hit {x : F} {R : ℕ} (hR : 22 ≤ R) (w : Address) (hw : w.length ≤ 4)
    (p : peak (walk x w)) : Hits R 6 (1/512) law x := by
  obtain ⟨r,l,k,hl,hk,hx,h⟩ := p
  apply grow hR
  apply Bit.exposedHits
  refine ⟨r,w,l-22,hw,22,k,by decide,le_rfl,by omega,hx,?_⟩
  rwa [Nat.add_sub_of_le hl]

def ExposureAt (R : ℕ) := ∀ v : Address, ∀ a, topAt R (walk Page.blank v) a →
    ¬light R (walk Page.blank v) ‖walk Page.blank v a‖ →
    ∃ w : Address, w.length ≤ 4 ∧ peak (walk (walk Page.blank v) w)

theorem heavy {R : ℕ} (hR : 22 ≤ R) (h : ExposureAt R) :
    HeavyHits R 6 (1/512) law := by
  intro v a top bad
  obtain ⟨w,hw,hp⟩ := h v a top bad
  exact hit hR w hw hp

theorem decay (o : Origin) (h : ∃ R ≥ 22, ExposureAt R) :
    law (⋂ k, B k) = 0 ∧ Tendsto (law ∘ B) atTop (𝓝 0) := by
  obtain ⟨R,hR,e⟩ := h
  have lim := bubbleDecay o R 6 (1/512) (by norm_num) (heavy hR e)
  exact ⟨le_antisymm (ge_of_tendsto lim (Eventually.of_forall
    fun k => measure_mono (Set.iInter_subset B k))) bot_le,lim⟩
end
end Free
