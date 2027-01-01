import Query
namespace Gasket.Query
open Settlement Machine
variable {n : Nat} {A : Type} [Add A] [Zero A]

-- The additive fragment suffices, including real vector coefficients.
structure Laws (A : Type) [Add A] [Zero A] : Prop where
  zeroL (x : A) : 0+x=x
  zeroR (x : A) : x+0=x
  exchange (x y z t : A) : (x+y)+(z+t)=(x+z)+(y+t)
  twice (x : A) : x+x=0 → x=0

def comb (T : Vec n → Vec n → Bool) (c : Vec n → A) (x : Vec n) : List (Vec n) → A
| [] => 0
| a::l => (if T a x then c a else 0) + comb T c x l

variable {T : Vec n → Vec n → Bool}
def cut (T : Vec n → Vec n → Bool) (c : Vec n → A) (y a : Vec n) :=
  if T a y then 0 else c a

theorem difference (law : Laws A) (c : Vec n → A) (x y : Vec n) (l : List (Vec n))
    (ok : ∀ a ∈ l, additive (T a)) :
    comb T c x l + comb T c (add x y) l =
      (comb T (cut T c y) x l + comb T (cut T c y) x l) + comb T c y l := by
  induction l with
  | nil => simp [comb,law.zeroL]
  | cons a l ih =>
    have t := ok a (by simp) x y
    have z := ih (fun b h => ok b (by simp [h]))
    simp only [comb,t]
    rw [law.exchange,z,law.exchange (if T a x then cut T c y a else 0),
      law.exchange _ _ (if T a y then c a else 0)]
    unfold cut
    cases T a x <;> cases T a y <;> simp [law.zeroL,law.zeroR]

theorem isolate (law : Laws A) (l : List (Vec n)) (nd : l.Nodup)
    (ok : ∀ a ∈ l, additive (T a)) (units : ∀ a ∈ l, ∀ i : Fin n, T a (unit i.rev) = a i)
    (a : Vec n) (ha : a ∈ l) (nz : a ≠ nilv)
    (c : Vec n → A) (rel : ∀ x, comb T c x l = 0) : c a = 0 := by
  have hit (b : Vec n) (ne : b ≠ nilv) : ∃ i, b i = true := by
    apply Classical.byContradiction
    intro no
    apply ne
    funext i
    cases e : b i with
    | false => rfl
    | true => exact False.elim (no ⟨i,e⟩)
  obtain ⟨i,hi⟩ := hit a nz
  have split (b : Vec n) (hb : b ∈ l) (ne : b ≠ a) (nb : b ≠ nilv) :
      ∃ y, T a y = false ∧ T b y = true := by
    obtain ⟨j,hj⟩ := hit b nb
    by_cases e : a j = false
    · exact ⟨unit j.rev,by rw [units a ha,e],by rw [units b hb,hj]⟩
    have diff : ∃ k, b k ≠ a k := by
      apply Classical.byContradiction
      intro no
      exact ne (funext fun k => Classical.byContradiction fun h => no ⟨k,h⟩)
    obtain ⟨k,hk⟩ := diff
    cases u : a k <;> cases v : b k
    · simp [u,v] at hk
    · exact ⟨unit k.rev,by rw [units a ha,u],by rw [units b hb,v]⟩
    · refine ⟨add (unit k.rev) (unit j.rev),?_,?_⟩ <;>
        simp [ok a ha _ _,ok b hb _ _,units a ha,units b hb,u,v,hj,show a j=true by simpa using e]
    · simp [u,v] at hk
  have elim (s : List (Vec n)) : ∃ d : Vec n → A, d a = c a ∧ (∀ x, comb T d x l = 0) ∧
      ∀ b ∈ s, b ∈ l → b ≠ a → b ≠ nilv → d b = 0 := by
    induction s with
    | nil => exact ⟨c,rfl,rel,by simp⟩
    | cons b s ih =>
      obtain ⟨d,h,r,g⟩ := ih
      by_cases q : b ∈ l ∧ b ≠ a ∧ b ≠ nilv
      · obtain ⟨y,ay,by'⟩ := split b q.1 q.2.1 q.2.2
        refine ⟨cut T d y,by simp [cut,ay,h],fun x => ?_,?_⟩
        · have z := difference law d x y l ok
          rw [r,r,r,law.zeroL,law.zeroR] at z
          exact law.twice _ z.symm
        · intro u hu hl un uz
          rcases List.mem_cons.mp hu with rfl|hu
          · simp [cut,by']
          · simp [cut,g u hu hl un uz]
      · refine ⟨d,h,r,?_⟩
        intro u hu hl un uz
        rcases List.mem_cons.mp hu with rfl|hu
        · exact False.elim (q ⟨hl,un,uz⟩)
        · exact g _ hu hl un uz
  obtain ⟨d,h,r,g⟩ := elim l
  classical
  have aux (s : List (Vec n)) (sub : ∀ b ∈ s, b ∈ l) (uniq : s.Nodup) :
      comb T d (unit i.rev) s = if a ∈ s then d a else 0 := by
    classical
    induction s with
    | nil => simp [comb]
    | cons b s ih =>
      obtain ⟨u,v⟩ := List.nodup_cons.mp uniq
      have bl := sub b (by simp)
      rw [comb,ih (fun z hz => sub z (by simp [hz])) v,units b bl]
      by_cases e : b = a
      · subst b; simp [hi,u,law.zeroR]
      · by_cases z : b = nilv
        · simp [Ne.symm e,show b i = false by rw [z]; rfl,law.zeroL]
        · simp [g b bl bl e z,Ne.symm e,law.zeroL]
  have z := aux l (fun _ t => t) nd
  simpa [r,ha,h] using z.symm

theorem exponential (hn : 3 ≤ n) :
    ∃ (H Q : Vec n → Word n) (T : Vec n → Vec n → Bool) (l k : Nat) (cols : List (Vec n)),
      (∀ x, (H x).length = l) ∧ cols.Nodup ∧ cols.length = 2^n-1 ∧
      (∀ a, a ∈ cols ↔ a ≠ nilv) ∧
      (∀ a ∈ cols, (Q a).length = k ∧ additive (T a) ∧ (∀ i : Fin n, T a (unit i.rev) = a i) ∧
        ∀ x u, (¬bubble (n+1) (play (H x ++ Q a ++ u) (frame n)) ↔ T a x = true)) ∧
      (∀ (K : Type) [Add K] [Zero K], Laws K → ∀ c : Vec n → K,
        (∀ x, comb T c x cols = 0) → ∀ a ∈ cols, c a = 0) := by
  classical
  obtain ⟨H,Q,F,l,k,hl,hf⟩ := table hn
  let cols := (bitTable n).erase nilv
  have nd : cols.Nodup := (bitTable_nodup n).erase _
  have mem (a : Vec n) : a ∈ cols ↔ a ≠ nilv := by
    simp [cols,(bitTable_nodup n).mem_erase_iff,in_bitTable]
  have len (d : Nat) : (bitTable d).length = 2^d := by
    induction d with
    | zero => rfl
    | succ d ih => simp [bitTable,ih,Nat.pow_succ,Nat.mul_two]
  refine ⟨H,Q,F,l,k,cols,hl,nd,by unfold cols; rw [List.length_erase_of_mem (in_bitTable _),len],
    mem,fun a h => hf a ((mem a).mp h),?_⟩
  intro K _ _ law c rel a h
  exact isolate law cols nd (fun b hb => (hf b ((mem b).mp hb)).2.1)
    (fun b hb => (hf b ((mem b).mp hb)).2.2.1) a h ((mem a).mp h) c rel
end Gasket.Query
