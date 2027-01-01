import Direct
import Interval
import Canonical
import Kernel
import Project
/-! Realize each abstract hypothesis on the cyclic binary moment arrays.
The full input has n fields and one order in {0,1,2} at each axis. -/
namespace Gasket.Cyclic
open Settlement SeedProof High High.Face
open scoped Gasket.Canonical
variable {n : Nat}
abbrev Full (n : Nat) := Space (Raw.Coord n)
abbrev Low (n : Nat) := Space (Canonical.Coord n)

structure Projection (n : Nat) where
  map : Full n → Low n
  lin : Linear map
  onTensor : ∀ i : Fin n, ∀ x, map (E (Raw.tensor n) n (inc n i.val) x) =
    if ∀ j : Fin n, x j.val ≠ t then Canonical.atom i (fun j => decide (x j.val = v)) else nilv

variable (P : Projection n)
theorem column (i : Fin n) :
    P.map (Raw.constants (unit i)) = Canonical.constants (unit i) := by
  have e : (fun j : Fin n => decide (inc n j.val = inc n i.val)) = unit i := by
    funext j
    have iff : inc n j.val = inc n i.val ↔ j = i := by
      constructor
      · intro eq
        apply Fin.ext
        unfold inc at eq
        split at eq <;> split at eq <;> omega
      · rintro rfl; rfl
    simp [unit,iff]
  have h := P.onTensor i (fun _ => a)
  rw [Raw.const,e] at h
  rw [h,← Canonical.columns]
  simp; rfl

theorem onConstants (x : Vec n) :
    P.map (Raw.constants x) = Canonical.constants x := by
  rw [← Bands.units x,Bands.hom Raw.constants (Raw.kLin n),Bands.hom P.map P.lin,
    Bands.hom Canonical.constants (Canonical.constants_lin n)]
  apply congrArg Bands.total
  funext i
  rw [(Raw.kLin n).scale,P.lin.scale,column,(Canonical.constants_lin n).scale]

/-- The single-axis interface is indexed by the embedding of constants.
Use the stationary action to supply that embedding before proving the
commuting square for the actual sweep. -/
def stationary (P : Projection n) (h : 0 < n) : Model n (Raw.Coord n) (Canonical.Coord n) where
  step _ := id
  qstep _ := id
  project := P.map
  K := Raw.constants
  H := Canonical.circ n
  z := Raw.corner n
  stepLin _ _ _ := rfl
  qLin _ _ _ := rfl
  pLin := P.lin
  kLin := Raw.kLin n
  factor _ _ := rfl
  nz := Raw.corner_ne n h
  fixes _ := rfl

def elementary (P : Projection n) (h : 0 < n) : Pulses.Axis (stationary P h) :=
  Canonical.axis (funext (onConstants P))

theorem factor (h : 0 < n) (d : Vec n) (s : Full n) :
    P.map (Raw.sweep d s) = Pulses.act (elementary P h) (Align.sweep d) (P.map s) := by
  have lin := Pulses.act_lin (elementary P h) (Align.sweep d)
  refine Synth.span (fun s => P.map (Raw.sweep d s) =
    Pulses.act (elementary P h) (Align.sweep d) (P.map s)) ?_ ?_ ?_ s
  · rw [(Raw.sweep_lin _).zero,P.lin.zero,lin.zero]
  · intro x y hx hy
    rw [Raw.sweep_lin _ _ _,P.lin _ _,P.lin _ _,lin _ _,hx,hy]
  · intro k hk x
    let i := Raw.pred (⟨k,hk⟩ : Fin n)
    have e : inc n i.val = k := (Project.src i ⟨k,hk⟩).mpr rfl
    exact e ▸ Project.raw_act (elementary P h) P.map P.lin P.onTensor d i x

def model (P : Projection n) (h : 0 < n) : Model n (Raw.Coord n) (Canonical.Coord n) where
  step := Raw.sweep
  qstep d := Pulses.act (elementary P h) (Align.sweep d)
  project := P.map
  K := Raw.constants
  H := Canonical.circ n
  z := Raw.corner n
  stepLin := Raw.sweep_lin
  qLin _ := Pulses.act_lin _ _
  pLin := P.lin
  kLin := Raw.kLin n
  factor := factor P h
  nz := Raw.corner_ne n h
  fixes := Raw.fixes


theorem compatible (h : 0 < n) :
    Align.Compatible (Canonical.axis (M := model P h) (funext (onConstants P))) := by
  let R := Canonical.axis (M := model P h) (funext (onConstants P))
  suffices aux : ∀ l x, Pulses.act (elementary P h) l x = Pulses.act R l x from
    fun d x => aux _ x
  intro l
  induction l with
  | nil => intro x; rfl
  | cons j l ih => intro x; rw [Pulses.act,Pulses.act]; exact ih _

theorem basis (h : 0 < n) : Bands.Basis (model P h) Canonical.atom where
  columns i := by
    change _ = P.map (Raw.constants (unit i))
    rw [column,Canonical.columns]
  circulating := rfl
  independent := Canonical.independent (funext (onConstants P)) rfl h
  spans := Canonical.spans
  sweep i v d := Interval.sweep (elementary P h) i v d

theorem rules (h : 0 < n) : Rules (model P h) (Raw.tensor n) :=
  (Raw.local_rules rfl rfl).rules

theorem endpoint (h : 0 < n) : Raw.tensor n (pole n) = (model P h).z := by
  change Raw.tensor n (pole n) = Raw.tensor n (pack n 0 (fun _ => t))
  simp [pole,pack,List.map_const']

theorem cleanup (h : 0 < n) : Cleanup (model P h) :=
  Direct.cleanup (rules P h) (endpoint P h) (Kernel.kernel P.map P.lin P.onTensor)

theorem gates (hn : 3 ≤ n) : Gates (model P (by omega)) :=
  Align.gates hn (rules P _) (compatible P _) (Bands.laws (by omega) (basis P _))

include P in
theorem conclusion (hn : 3 ≤ n) :
    ∃ w : Word n, (∀ s, run Raw.sweep w s = nilv ∨ run Raw.sweep w s = Raw.corner n) ∧
      (∃ p, run Raw.sweep (p ++ w) (Raw.constants allv) = nilv) ∧
       ∃ p, run Raw.sweep (p ++ w) (Raw.constants allv) = Raw.corner n := by
  have pos : 0 < n := by omega
  obtain ⟨w,sw,z,o,_⟩ := twoOutcomes hn (Bands.laws (by omega) (basis P pos)) (gates P hn)
    (cleanup P pos) (Raw.seed (M := model P pos) rfl rfl (by omega))
    (Direct.protect (rules P pos) (endpoint P pos))
  exact ⟨w,sw.2,z,o⟩
end Gasket.Cyclic

