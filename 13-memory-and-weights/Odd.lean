import Memory
namespace Gasket.Odd
open Machine Settlement SeedProof Sheet
variable {n : Nat}
abbrev Coeff (n : Nat) := Fin n → Nat
-- The edge coefficient is 1 + 2*c j.
def extra (c : Coeff n) (j : Fin n) (e : Bool) (x : State n) : State n :=
  fun l y => if inc n j.val = l.val then
    2 * (c j * row true (y j) e (fun r => x j (putAt y j r))) else 0

def pre (c : Coeff n) (d : Vec n) (x : State n) : Nat → State n
| 0 => x
| j+1 => if h : j < n then
    let k : Fin n := ⟨j,h⟩
    let s := pre c d x j
    addS (axis k (d k) s) (extra c k (d k) s)
  else x

def act (c : Coeff n) (w : Word n) (x : State n) :=
  w.foldl (fun s d => pre c d s n) x

def quietW (c : Coeff n) (h : Nat) (x : State n) :=
  ∀ (w : Word n) (d : Vec n) (j : Fin n), 2^h ∣ pre c d (act c w x) j.val j (origin n)

theorem catW (c : Coeff n) (v w : Word n) (x : State n) :
    act c (v ++ w) x = act c w (act c v x) := List.foldl_append

theorem liftExtra (c : Coeff n) (k : Fin n) (e : Bool) (x : State n) (h : Nat)
    (p : layer k.val h x) : layer (k.val+1) (h+1) (extra c k e x) := by
  intro l y
  unfold extra
  split
  · have g (r : Nat) := p k (putAt y k r)
    simp only [pieces] at g
    have z := weighted true _ _ _ h (y k) e _ (by simp [offset,gap] : offset true + gap k.val k k ≤ 1)
      (rest_le k l k y (.inr rfl)) g
    have a := Nat.mul_dvd_mul (Nat.dvd_refl 2) (Nat.dvd_mul_left_of_dvd z (c k))
    rw [← Nat.pow_succ'] at a
    refine Nat.dvd_trans (Nat.pow_dvd_pow _ ?_) a
    unfold weight
    rw [take_out _ k]
    have t := mono (Nat.le_add_right (y k) (gap (k.val+1) l k))
    unfold rest
    omega
  · exact Nat.dvd_zero _

theorem join {x y : State n} {j h k : Nat} (p : layer j h x) (q : layer j k y)
    (hk : h ≤ k) : layer j h (addS x y) :=
  fun l a => Nat.dvd_add (p l a) (Nat.dvd_trans (Nat.pow_dvd_pow _ (by omega)) (q l a))

theorem shadow (c : Coeff n) (d : Vec n) (x z : State n) (h : Nat)
    (p : layer 0 h x) (q : layer 0 (h+1) z) (j : Nat) (hj : j ≤ n) :
    ∃ t, layer j (h+1) t ∧ pre c d (addS x z) j = addS (before d x j) t := by
  induction j with
  | zero => exact ⟨z,q,rfl⟩
  | succ j ih =>
    obtain ⟨t,ht,eq⟩ := ih (by omega)
    let k : Fin n := ⟨j,by omega⟩
    have b := join (partial_layer d x h j (by omega) p) ht (by omega)
    refine ⟨_,join (preserved k (d k) t _ ht) (liftExtra c k (d k) _ _ b) (by omega),?_⟩
    simp only [pre,show j < n by omega,dite_true,before,eq,axis_add]
    funext l y
    exact Nat.add_assoc _ _ _

theorem playShadow (c : Coeff n) (w : Word n) (x : State n) (h : Nat) (p : layer 0 h x) :
    ∃ t, layer 0 (h+1) t ∧ act c w x = addS (play w x) t := by
  have aux (v : Word n) (s z : State n) (a : layer 0 h s) (b : layer 0 (h+1) z) :
      ∃ t, layer 0 (h+1) t ∧ act c v (addS s z) = addS (play v s) t := by
    induction v generalizing s z with
    | nil => exact ⟨z,b,rfl⟩
    | cons d v ih =>
      obtain ⟨t,ht,e⟩ := shadow c d s z h a b n (by omega)
      have eq : gap n = @gap n 0 := by
        funext l i; simp [gap,Nat.not_le.mpr i.isLt,Nat.not_le.mpr l.isLt]
      unfold layer weight at ht
      rw [eq] at ht
      change ∃ u, _ ∧ act c v (pre c d (addS s z) n) = addS (play v (sweep d s)) u
      rw [e,done]
      exact ih _ t (invariant _ _ _ a) ht
  exact aux w x (fun _ _ => 0) p (fun _ _ => Nat.dvd_zero _)

theorem forceW (c : Coeff n) (hn : 2 ≤ n) (h : Nat) (le : h ≤ n) :
    ∃ w : Word n, ∀ x, layer 0 h (act c w x) := by
  obtain ⟨b,hb⟩ := force hn
  induction h with
  | zero => exact ⟨[],fun x l y => by simp⟩
  | succ h ih =>
    obtain ⟨w,hw⟩ := ih (by omega)
    refine ⟨w ++ b,fun x => ?_⟩
    rw [catW]
    obtain ⟨t,ht,e⟩ := playShadow c b _ _ (hw x)
    rw [e]
    exact join (fun l a => Nat.dvd_trans (Nat.pow_dvd_pow _ (by omega)) (hb _ l a)) ht (by omega)

theorem preRead (c : Coeff n) (d : Vec n) (x y : State n) (eq : read x = read y)
    (j : Nat) (hj : j ≤ n) : read (pre c d x j) = read (before d y j) := by
  induction j with
  | zero => exact eq
  | succ j ih =>
    have even (k : Fin n) (s : State n) :
        read (addS (axis k (d k) s) (extra c k (d k) s)) = read (axis k (d k) s) := by
      funext p
      simp only [Machine.read,addS,bit_add,extra]
      split <;> simp [bit]
    simp only [pre,before,show j<n by omega,dite_true,even,read_axis,ih (by omega)]

theorem parity (c : Coeff n) (w : Word n) (x : State n) :
    read (act c w x) = read (play w x) := by
  induction w generalizing x with
  | nil => rfl
  | cons d w ih =>
    change read (act c w (pre c d x n)) = read (play w (sweep d x))
    rw [ih,read_play,read_play,preRead c d x x rfl n (by omega),done]

theorem same (c : Coeff n) (h : Nat) (x : State n) (p : layer 0 h x) :
    quietW c (h+1) x ↔ bubble (h+1) x := by
  have aux (w : Word n) (d : Vec n) (j : Fin n) :
      2^(h+1) ∣ pre c d (act c w x) j.val j (origin n) ↔
      2^(h+1) ∣ before d (play w x) j.val j (origin n) := by
    obtain ⟨t,ht,e⟩ := playShadow c w x h p
    obtain ⟨u,hu,eu⟩ := shadow c d _ _ h (stable w x h p) ht j.val (by omega)
    have z (l : List (Fin n)) : (l.map (fun _ => 0 : Fin n → Nat)).sum = 0 := by
      induction l <;> simp_all
    have a : 2^(h+1) ∣ u j (origin n) := by
      simpa [weight,origin,activeGap,tri,sum,z] using hu j (origin n)
    rw [e,eu,addS]
    exact (Nat.dvd_add_iff_left a).symm
  exact ⟨fun f w d j => (aux w d j).mp (f w d j),fun f w d j => (aux w d j).mpr (f w d j)⟩

theorem stableW (c : Coeff n) (w : Word n) (x : State n) (h : Nat) (p : layer 0 h x) :
    layer 0 h (act c w x) := by
  obtain ⟨_,ht,e⟩ := playShadow c w _ _ p
  rw [e]
  exact join (stable _ _ _ p) ht (by omega)

theorem silentW (c : Coeff n) {h : Nat} {x : State n} (p : layer 0 h x) :
    quietW c h x := by
  cases h with
  | zero => intro w d j; simp
  | succ h =>
    apply (same c h x (fun l a => Nat.dvd_trans (Nat.pow_dvd_pow _ (by omega)) (p l a))).mpr
    exact silent p

theorem block (hn : 2 ≤ n) :
    ∃ w : Word n, ∀ (c : Coeff n) (x : State n) (u : Word n),
      quietW c (n+1) (act c (w ++ u) x) ↔ read (play w x) = nilv := by
  obtain ⟨s,hs,_,_⟩ := Cyclic.settlingReachability hn
  obtain ⟨r,hr⟩ := even_force hn
  have uniform (h : Nat) (le : h ≤ n) :
      ∃ b : Word n, ∀ (c : Coeff n) x, layer 0 h (act c b x) := by
    obtain ⟨b,hb⟩ := force hn
    induction h with
    | zero => exact ⟨[],fun _ _ _ _ => by simp⟩
    | succ h ih =>
      obtain ⟨w,hw⟩ := ih (by omega)
      refine ⟨w ++ b,fun c x => ?_⟩
      rw [catW]
      obtain ⟨t,ht,e⟩ := playShadow c b _ _ (hw c x)
      rw [e]
      exact join (fun l a => Nat.dvd_trans (Nat.pow_dvd_pow _ (by omega)) (hb _ l a)) ht (by omega)
  obtain ⟨b,hb⟩ := uniform n (by omega)
  let v := b ++ s
  refine ⟨v ++ r,fun c x u => ?_⟩
  have p : layer 0 n (act c v x) := by rw [show v = b ++ s from rfl,catW]; exact stableW _ _ _ _ (hb c x)
  have lim : read (play v x) = nilv ∨ read (play v x) = Raw.corner n := by
    unfold v
    rw [read_play,Settlement.cat]
    exact hs _
  rw [catW,catW,Machine.cat,read_play r]
  rcases lim with e|e
  · rw [e,(linRun Raw.sweep_lin r).zero]
    obtain ⟨t,ht,eq⟩ := playShadow c r _ _ p
    rw [eq]
    exact iff_of_true (silentW c (stableW _ _ _ _ (join (hr _ ((parity _ _ _).trans e)) ht (by omega)))) rfl
  · rw [e,Cyclic.preserves]
    apply iff_of_false _ (Raw.corner_ne _ (by omega))
    intro q
    refine excludes hn _ ?_ ((same c n _ (stableW _ _ _ _ (stableW _ _ _ _ p))).mp q)
    rw [parity,read_play,parity,read_play,parity,e,Cyclic.preserves,Cyclic.preserves]
end Gasket.Odd
