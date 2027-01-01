import Network
namespace Gasket.Network
open Machine Settlement Sheet
variable {n : Nat}

theorem box {I : Type} (keys : List I) (m : Nat) :
    ∃ L : List (I → Nat), ∀ f : I → Nat, (∀ i, f i < m) →
      ∃ t ∈ L, ∀ i ∈ keys, t i = f i := by
  classical
  induction keys with
  | nil => exact ⟨[fun _ => 0],fun f _ => ⟨_,List.mem_cons_self,by simp⟩⟩
  | cons k ks ih =>
    obtain ⟨L,hL⟩ := ih
    refine ⟨L.flatMap (fun t => (List.range m).map fun a i => if i=k then a else t i),?_⟩
    intro f hf
    obtain ⟨t,ht,e⟩ := hL f hf
    refine ⟨fun i => if i=k then f k else t i,
      List.mem_flatMap.mpr ⟨t,ht,List.mem_map.mpr ⟨f k,List.mem_range.mpr (hf k),rfl⟩⟩,?_⟩
    intro i hi
    dsimp only
    split
    · congr 1; grind
    · apply e; grind

theorem finiteTrim (n h : Nat) :
    ∃ L : List (State n), ∀ x : State n, trim h x ∈ L := by
  obtain ⟨O,ho⟩ := box (List.finRange n) (h+2)
  let keys := (List.finRange n).flatMap fun l => O.map (fun y => (l,y))
  obtain ⟨B,hb⟩ := box keys (2^h)
  refine ⟨B.map (fun t l y => if cost y < h then t (l,y) else 0),fun x => ?_⟩
  obtain ⟨t,ht,e⟩ := hb (fun p => trim h x p.1 p.2) (by
    intro p
    exact Nat.lt_of_lt_of_le (Nat.mod_lt _ (Nat.two_pow_pos _))
      (Nat.pow_le_pow_right (by decide) (by omega)))
  apply List.mem_map.mpr
  refine ⟨t,ht,?_⟩
  funext l y
  split
  · rename_i low
    have bound (i : Fin n) : y i < h+2 := by
      have a := tri_lower (y i)
      unfold cost at low
      rw [take_out _ i] at low
      omega
    obtain ⟨v,hv,ev⟩ := ho y bound
    have eq : v = y := by funext i; exact ev i (by simp)
    subst v
    exact e (l,y) (List.mem_flatMap.mpr ⟨l,by simp,List.mem_map.mpr ⟨y,hv,rfl⟩⟩)
  · rename_i high
    unfold trim; rw [Nat.sub_eq_zero_of_le (Nat.le_of_not_gt high),Nat.pow_zero,Nat.mod_one]

def accessible (g : Graph n) (h : Nat) (x : State n) :=
  ∀ a, ∃ b, quiet g h (runG g (a ++ b) x)

def reset (g : Graph n) (h : Nat) (x : State n) :=
  ∃ b, ∀ a, quiet g h (runG g (a ++ b) x)

theorem synchronize (g : Graph n) (h : Nat) (x : State n) :
    accessible g h x ↔ reset g h x := by
  constructor
  · intro hyp
    have aux (L : List (State n)) : ∃ w, ∀ a, trim h (runG g a x) ∈ L →
        quiet g h (runG g (a ++ w) x) := by
      induction L with
      | nil => exact ⟨[],by simp⟩
      | cons s l ih =>
        obtain ⟨w,hw⟩ := ih
        by_cases r : ∃ p, trim h (runG g p x) = s
        · obtain ⟨p,hp⟩ := r
          obtain ⟨u,hu⟩ := hyp (p ++ w)
          refine ⟨w ++ u,fun a ha => ?_⟩
          rcases List.mem_cons.mp ha with e|e
          · rw [List.append_assoc,catG g p] at hu
            rw [catG g a]
            exact (future g h _ _ (hp.trans e.symm) _).mp hu
          · rw [← List.append_assoc,catG g (a ++ w)]
            exact hereditary g h _ (hw a e) u
        · exact ⟨w,fun a ha => hw a ((List.mem_cons.mp ha).resolve_left (fun e => r ⟨a,e⟩))⟩
    obtain ⟨L,hl⟩ := finiteTrim n h
    obtain ⟨w,hw⟩ := aux L
    exact ⟨w,fun a => hw a (hl _)⟩
  · rintro ⟨w,hw⟩ a
    exact ⟨w,hw a⟩
end Gasket.Network
