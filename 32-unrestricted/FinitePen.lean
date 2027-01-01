import ConantGasket.PrimePower
import Identity
open Conant Reach Six Escape Ink Page
namespace Ladder
noncomputable section

abbrev Z (k : ℕ) := ZMod (2^(k+1))
abbrev Memory (k : ℕ) := Fin (k+2) → Fin (k+2) → Z k × Z k

def dataAt (k : ℕ) (u : Address) := (sums u).map (Int.castRingHom (Z k))
def memory (k : ℕ) (u : Address) : Memory k := fun i j =>
  ((dataAt k u).p i.val j.val, (dataAt k u).r i.val j.val)

theorem readStep (k : ℕ) (u : Address) (d : Digit) :
    dataAt k (u++[d]) = (dataAt k u).child 2 d.1.toNat d.2.toNat := by
  rw [dataAt,stepSums,← St.child_map]; rfl

theorem equivalent (k : ℕ) (u v : Address) :
    memory k u = memory k v ↔ St.Low (k+1) (St.lin (-1) (dataAt k u) (dataAt k v)) := by
  constructor
  · intro h i hi j hj
    have z := congrFun (congrFun h ⟨i,by omega⟩) ⟨j,by omega⟩
    simp only [memory,Prod.mk.injEq] at z
    simp [St.lin,z.1,z.2]
  · intro h
    funext i j
    obtain ⟨a,b⟩ := h i.val (by omega) j.val (by omega)
    simp only [St.lin,neg_one_mul,neg_add_eq_zero] at a b
    exact Prod.ext a b

theorem advance (k : ℕ) {u v : Address} (eq : memory k u = memory k v) (w : Address) :
    memory k (u++w) = memory k (v++w) := by
  induction w using List.reverseRecOn with
  | nil => simpa using eq
  | append_singleton w d ih =>
    have h : ((2:ℕ) : Z k)^(k+1) = 0 := by
      rw [← Nat.cast_pow]
      exact ZMod.natCast_self _
    rw [← List.append_assoc,← List.append_assoc,equivalent,readStep,readStep,← St.child_lin]
    exact St.Low.child (dvd_refl 2) h le_rfl ((equivalent _ _ _).mp ih) _ _

theorem sameBubble (k : ℕ) {u v : Address} (eq : memory k u = memory k v) :
    white k u ↔ white k v := by
  rw [whiteIff,whiteIff]
  apply forall_congr'
  intro w
  have a := congrArg Prod.fst (congrFun (congrFun (advance k eq w) 0) 0)
  change (countP (u++w) : Z k) = (countP (v++w) : Z k) at a
  have f (s : Address) : (2:ℤ)^(k+1) ∣ countP s ↔ (countP s : Z k) = 0 := by
    simpa [Z] using (ZMod.intCast_zmod_eq_zero_iff_dvd (countP s) (2^(k+1))).symm
  rw [f,f,a]

def states (k : ℕ) := ((2^(k+1))^2)^((k+2)^2)

theorem cardinal (k : ℕ) : Fintype.card (Memory k) = states k := by
  simp only [Memory,Fintype.card_fun,Fintype.card_prod,Fintype.card_fin,Z,ZMod.card,states]
  rw [sq,sq,pow_mul]

theorem shortcut (k : ℕ) (u : Address) (ok : ∃ w : Address, white k (u++w)) :
    ∃ w : Address, w.length ≤ states k ∧ white k (u++w) := by
  classical
  have ex : ∃ n, ∃ w : Address, w.length = n ∧ white k (u++w) :=
    ok.elim fun w h => ⟨_,w,rfl,h⟩
  obtain ⟨w,len,hit⟩ := Nat.find_spec ex
  refine ⟨w,?_,hit⟩
  by_contra! big
  let f := fun i : Fin (w.length+1) => memory k (u++w.take i.val)
  obtain ⟨i,j,ne,e⟩ := Fintype.exists_ne_map_eq_of_card_lt f
    (by rw [Fintype.card_fin,cardinal]; omega)
  have loop (a b : Fin (w.length+1)) (lt : a < b) (same : f a = f b) : False := by
    have h := (sameBubble k (advance k same (w.drop b.val))).mpr
      (by rw [List.append_assoc,List.take_append_drop]; exact hit)
    rw [List.append_assoc] at h
    have bound := Nat.find_min' ex ⟨_,rfl,h⟩
    rw [List.length_append,List.length_take,List.length_drop] at bound
    omega
  exact ne.lt_or_gt.elim (fun h => loop i j h e) (fun h => loop j i h e.symm)
end
end Ladder
