import Bands
import Align
import Seed
/-! The interval formula from single visits, including the wrap from
field n to the first axis. The induction records all partial advances. -/
namespace Gasket.Interval
open Settlement Bands SeedProof
variable {n : Nat} {I L : Type} {M : Model n I L}
open Classical
noncomputable section
theorem prev (j i : Fin n) : i = Raw.pred j ↔ nx i = j := by
  rw [← Fin.val_inj,← Fin.val_inj (a := nx i),next_val]
  unfold Raw.pred
  dsimp
  split <;> split <;> omega

def front (v d : Vec n) (k : Nat) : Vec n := fun r => if r.val < k then d r else v r
def hit (i : Fin n) (v d : Vec n) (k : Nat) (l : Fin n) :=
  l.val < k ∧ allows i v d l
def strand (B : Atom n L) (i : Fin n) (v d : Vec n) (k : Nat) (l : Fin n) :=
  if hit i v d k l then B l (add (front v d k) (interval i l)) else nilv
def visit (d : Vec n) (j : Fin n) : Pulses.Visit n := ⟨Raw.pred j,j,d j⟩

theorem front_next (v d : Vec n) (j : Fin n) :
    Pulses.write (front v d j.val) j (d j) = front v d (j.val+1) := by
  funext k
  by_cases h : k = j
  · simp [h,Pulses.write,front]
  · simp [Pulses.write,front,h,show (k.val < j.val+1) = (k.val < j.val) by apply propext; omega]

theorem advance (i j : Fin n) (v d : Vec n) (h : allows i v d j) :
    add (front v d (j.val+1)) (interval i j) =
      if nx i = j then front v d j.val else
        add (front v d j.val) (interval i (Raw.pred j)) := by
  funext r
  have he := h.1
  by_cases e : r = j
  · subst r
    have ne := h.2 j he (by omega)
    split
    · simp [front,add,interval,he,Bool.eq_not_of_ne ne]
    · have hlt : (Raw.pred j).val < j.val := by unfold Raw.pred; dsimp; split <;> omega
      simp [front,add,interval,he,show ¬ j.val ≤ (Raw.pred j).val by omega,Bool.eq_not_of_ne ne]
  · have hl : (r.val < j.val+1) = (r.val < j.val) := by apply propext; omega
    split
    · rename_i eq
      have no : ¬ ((nx i).val ≤ r.val ∧ r.val ≤ j.val) := by omega
      simp [front,add,interval,hl,no]
    · have hp : (Raw.pred j).val + 1 = j.val := by unfold Raw.pred; dsimp; split <;> omega
      simp [front,add,interval,hl,show (r.val ≤ (Raw.pred j).val) = (r.val ≤ j.val) by apply propext; omega]

def gain (B : Atom n L) (i : Fin n) (v d : Vec n) (j : Fin n) :=
  if hit i v d j.val (Raw.pred j) ∧ v j ≠ d j then
    B j (add (front v d j.val) (interval i (Raw.pred j))) else nilv

theorem strand_step (R : Pulses.Axis M) (i j : Fin n) (v d : Vec n) :
    R.step (visit d j) (total (strand R.atom i v d j.val)) =
    add (total (fun l => if hit i v d j.val l then
      R.atom l (add (front v d (j.val+1)) (interval i l)) else nilv)) (gain R.atom i v d j) := by
  rw [hom _ (R.lin _)]
  let g := fun l => if l = Raw.pred j then gain R.atom i v d j else nilv
  have gg : total g = gain R.atom i v d j := by
    rw [only g (Raw.pred j) (by intro k ne; simp [g,ne])]; simp [g]
  rw [← gg,← sum_add]
  apply congrArg total
  funext l
  by_cases h : hit i v d j.val l
  · have le := h.1
    have eq : Pulses.write (add (front v d j.val) (interval i l)) j (d j) =
        add (front v d (j.val+1)) (interval i l) := by
      rw [← front_next]; funext r
      by_cases e : r = j
      · simp [e,add,Pulses.write,interval,show ¬ j.val ≤ l.val by omega]
      · simp [Pulses.write,add,e]
    rw [strand,ite_eq_left h,R.rule,ite_eq_left h]
    simp only [visit,eq]
    by_cases e : l = Raw.pred j
    · subst l
      simp [g,gain,h,add,front,interval,show ¬ j.val ≤ (Raw.pred j).val by omega]
    · simp [e,g]
  · rw [strand,ite_eq_right h,(R.lin _).zero,ite_eq_right h]
    by_cases e : l = Raw.pred j
    · subst l; simp [g,gain,h]
    · simp [g,e]

theorem gain_eq (B : Atom n L) (i j : Fin n) (v d : Vec n) :
    add (if nx i = j ∧ v j ≠ d j then B j (front v d j.val) else nilv)
      (gain B i v d j) = strand B i v d (j.val+1) j := by
  have hprev : hit i v d j.val (Raw.pred j) ∧ v j ≠ d j ↔
      nx i ≠ j ∧ allows i v d j := by
    constructor
    · rintro ⟨⟨hl,ha,hv⟩,hne⟩
      have he : (Raw.pred j).val + 1 = j.val := by unfold Raw.pred at hl ⊢; dsimp at hl ⊢; split at hl <;> split <;> omega
      refine ⟨by omega, by omega, ?_⟩
      intro k hk hj
      by_cases h : k = j
      · exact h ▸ hne
      · exact hv k hk (by omega)
    · rintro ⟨ne,ha,hv⟩
      have he : (Raw.pred j).val + 1 = j.val := by unfold Raw.pred; dsimp; split <;> omega
      exact ⟨⟨by omega,by omega,fun k h h' => hv k h (by omega)⟩,hv j ha (by omega)⟩
  unfold gain strand
  simp only [hprev]
  by_cases h : nx i = j
  · have hiff : allows i v d j ↔ v j ≠ d j := by
      exact ⟨fun a => a.2 j a.1 (by omega),
        fun e => ⟨by omega, fun k hk hl => (show j = k by omega) ▸ e⟩⟩
    by_cases a : allows i v d j
    · simp [advance i j v d a,hit,a,h,hiff.mp a]
    · simp [hit,a,h,mt hiff.mpr a]
  · by_cases a : allows i v d j
    · simp [hit,h,a,advance i j v d a]
    · simp [hit,h,a]

theorem next_step (R : Pulses.Axis M) (i j : Fin n) (v d : Vec n) :
    R.step (visit d j) (add (R.atom i (front v d j.val)) (total (strand R.atom i v d j.val))) =
    add (R.atom i (front v d (j.val+1))) (total (strand R.atom i v d (j.val+1))) := by
  rw [R.lin _ _ _,strand_step,R.rule]
  simp only [visit,front_next,prev,show front v d j.val j = v j by simp [front]]
  rw [addSwap,gain_eq]
  have assoc (x y z : Space L) : add (add x y) z = add x (add y z) := by
    funext; simp [add]
  rw [assoc]
  apply congrArg (add _)
  let g := fun l => if l = j then strand R.atom i v d (j.val+1) j else nilv
  have gg : total g = strand R.atom i v d (j.val+1) j := by
    rw [only g j (by intro k ne; simp [g,ne])]; simp [g]
  rw [← gg,← sum_add]
  apply congrArg total
  funext l
  by_cases h : l = j
  · subst l; simp [g,hit]
  · have eq : hit i v d (j.val+1) l ↔ hit i v d j.val l := by
      unfold hit; exact and_congr_left' (by omega)
    simp [g,h,strand,eq]


theorem sweep (R : Pulses.Axis M) (i : Fin n) (v d : Vec n) :
    Pulses.act R (Align.sweep d) (R.atom i v) =
      add (R.atom i d) (total (Bands.extra R.atom i v d)) := by
  have aux (k : Nat) (hk : k ≤ n) :
      Pulses.act R (((List.finRange n).take k).map (visit d)) (R.atom i v) =
      add (R.atom i (front v d k)) (total (strand R.atom i v d k)) := by
    induction k with
    | zero =>
      have h (j : Fin n) : strand R.atom i v d 0 j = nilv := by simp [strand,hit]
      rw [only _ i (fun j _ => h j),h,add_nil]
      simp [Pulses.act,show front v d 0 = v by funext j; simp [front]]
    | succ k ih =>
      have len : k < (List.finRange n).length := by simp; omega
      rw [List.take_succ_eq_append_getElem len,List.map_append,Align.act_append,ih (by omega)]
      rw [List.getElem_finRange]
      exact next_step R i ⟨k, by omega⟩ v d
  have h := aux n (by omega)
  rw [List.take_of_length_le (by simp),show front v d n = d by funext j; simp [front,j.isLt]] at h
  have ss : strand R.atom i v d n = Bands.extra R.atom i v d := by
    funext l
    simp [strand,hit,l.isLt,Bands.extra,show front v d n = d by funext j; simp [front,j.isLt]]
  rw [ss] at h
  exact h
end
end Gasket.Interval

