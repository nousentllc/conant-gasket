import RiseCert
/-! Soundness of the checker. -/
namespace UnitStep
set_option maxHeartbeats 1600000

def dot (r : List ℕ) (v : List ℤ) : ℤ := match r, v with
  | x::xs, y::ys => x*y + dot xs ys
  | _, _ => 0
@[simp] theorem dot_nil (v : List ℤ) : dot [] v = 0 := by cases v <;> rfl
@[simp] theorem dot_nil' (r : List ℕ) : dot r [] = 0 := by cases r <;> rfl
@[simp] theorem dot_cons (x : ℕ) (r : List ℕ) (y : ℤ) (v : List ℤ) : dot (x::r) (y::v) = x*y + dot r v := rfl
def Cong (m : ℤ) (a b : ℤ) := m ∣ a - b
theorem Cong.rfl' (m a : ℤ) : Cong m a a := by simp [Cong]
theorem Cong.tr {m a b c : ℤ} (h : Cong m a b) (k : Cong m b c) : Cong m a c := by
  unfold Cong at *; have := dvd_add h k; rwa [sub_add_sub_cancel] at this
theorem Cong.sy {m a b : ℤ} (h : Cong m a b) : Cong m b a := by unfold Cong at *; rw [← dvd_neg,neg_sub]; exact h
theorem Cong.ad {m a b c d : ℤ} (h : Cong m a b) (k : Cong m c d) : Cong m (a+c) (b+d) := by
  unfold Cong at *; rw [show a+c-(b+d) = (a-b)+(c-d) by ring]; exact dvd_add h k
theorem Cong.mu {m a b : ℤ} (c : ℤ) (h : Cong m a b) : Cong m (c*a) (c*b) := by
  unfold Cong at *; rw [← mul_sub]; exact Dvd.dvd.mul_left h c
theorem natmod (x : ℕ) (z : ℤ) : Cong 64 (((x%64 : ℕ):ℤ)*z) (x*z) := by
  refine ⟨-((x/64:ℕ):ℤ)*z,?_⟩
  have e : (x:ℤ) = 64*((x/64:ℕ):ℤ) + ((x%64:ℕ):ℤ) := by exact_mod_cast (Nat.div_add_mod x 64).symm
  rw [e]; push_cast; ring_nf

theorem dot_addm (a b : List ℕ) (v : List ℤ) : Cong 64 (dot (addm a b) v) (dot a v + dot b v) := by
  induction a generalizing b v with
  | nil => simp [addm,Cong.rfl']
  | cons x a ih =>
    cases b with
    | nil => simp [addm,Cong.rfl']
    | cons y b =>
      cases v with
      | nil => simp [Cong.rfl']
      | cons z v =>
        change Cong 64 (((x+y)%64 : ℕ)*z + dot (addm a b) v) _
        have h := (natmod (x+y) z).ad (ih b v)
        convert h using 1; simp; ring
theorem dot_axpy (r : ℕ) (b a : List ℕ) (v : List ℤ) : Cong 64 (dot (axpy r b a) v) (dot a v + r * dot b v) := by
  induction b generalizing a v with
  | nil => simp [axpy,Cong.rfl']
  | cons y b ih =>
    cases v with
    | nil => simp [Cong.rfl']
    | cons z v =>
      cases a with
      | nil =>
        change Cong 64 (((r*y)%64 : ℕ)*z + dot (axpy r b []) v) _
        have h := (natmod (r*y) z).ad (ih [] v)
        convert h using 1; simp; ring
      | cons x a =>
        change Cong 64 (((x+r*y)%64 : ℕ)*z + dot (axpy r b a) v) _
        have h := (natmod (x+r*y) z).ad (ih a v)
        convert h using 1; simp; ring
theorem dot_rm (k : ℕ) (r : List ℕ) (A : List (List ℕ)) (v : List ℤ) :
    Cong 64 (dot (rm k r A) v) (k * dot r (A.map fun a => dot a v)) := by
  induction r generalizing A with
  | nil => cases A <;> simp [rm,Cong.rfl']
  | cons x r ih =>
    cases A with
    | nil => simp [rm,Cong.rfl']
    | cons a A =>
      cases x with
      | zero =>
        change Cong 64 (dot (rm k r A) v) _
        simpa using ih A
      | succ x =>
        change Cong 64 (dot (axpy (k*(x+1)) a (rm k r A)) v) _
        have h := (dot_axpy (k*(x+1)) a (rm k r A) v).tr ((ih A).ad (Cong.rfl' 64 _))
        convert h using 1
        simp only [List.map_cons,dot_cons]; push_cast; ring

/-- two vectors that agree modulo m -/
def Near (m : ℤ) := List.Forall₂ (Cong m)
theorem near_rfl (m : ℤ) (v : List ℤ) : Near m v v := by
  induction v with
  | nil => exact .nil
  | cons x v ih => exact .cons (Cong.rfl' _ _) ih
theorem Near.tr {m : ℤ} {a b c : List ℤ} (h : Near m a b) (k : Near m b c) : Near m a c := by
  induction h generalizing c with
  | nil => exact k
  | cons x h ih => cases k with | cons y k => exact .cons (x.tr y) (ih k)
theorem dot_near {m : ℤ} {v w : List ℤ} (h : Near m v w) (r : List ℕ) : Cong m (dot r v) (dot r w) := by
  induction h generalizing r with
  | nil => exact Cong.rfl' _ _
  | cons x h ih => cases r with
    | nil => simp [Cong.rfl']
    | cons y r => exact (x.mu _).ad (ih r)
theorem map_near {m : ℤ} {v w : List ℤ} (h : Near m v w) (A : List (List ℕ)) :
    Near m (A.map fun a => dot a v) (A.map fun a => dot a w) := by
  induction A with
  | nil => exact .nil
  | cons a A ih => exact .cons (dot_near h a) ih
/-- a product table acts like the two matrices one after the other -/
theorem prod_near (A B : List (List ℕ)) (v : List ℤ) :
    Near 64 ((A.map fun r => rm 1 r B).map fun a => dot a v) (A.map fun a => dot a (B.map fun b => dot b v)) := by
  induction A with
  | nil => exact .nil
  | cons a A ih => exact .cons (by simpa using dot_rm 1 a B v) ih
theorem get_near {m : ℤ} {v w : List ℤ} (h : Near m v w) (i : ℕ) : Cong m (v.getD i 0) (w.getD i 0) := by
  induction h generalizing i with
  | nil => exact Cong.rfl' _ _
  | cons x h ih => cases i with
    | zero => exact x
    | succ i => simpa using ih i
theorem pick_near {m : ℤ} {v w : List ℤ} (h : Near m v w) (l : List ℕ) :
    Near m (l.map fun i => v.getD i 0) (l.map fun i => w.getD i 0) := by
  induction l with
  | nil => exact .nil
  | cons a l ih => exact .cons (get_near h a) ih
theorem pick_row (A : List (List ℕ)) (l : List ℕ) (v : List ℤ) :
    ((l.map fun i => A.getD i []).map fun a => dot a v) = l.map fun i => (A.map fun a => dot a v).getD i 0 := by
  rw [List.map_map]
  apply List.map_congr_left
  intro i _
  simp only [Function.comp,List.getD_eq_getElem?_getD,List.getElem?_map]
  cases A[i]? <;> simp

def Prof30 (v : List ℤ) := List.Forall₂ (fun (w : ℕ) (x : ℤ) => (w:ℤ) ∣ x) ws v
theorem kills_dot {W : List ℕ} {v : List ℤ} (h : List.Forall₂ (fun (w : ℕ) (x : ℤ) => (w:ℤ) ∣ x) W v) (u : List ℕ)
    (k : kills u W = true) : (64:ℤ) ∣ dot u v := by
  induction h generalizing u with
  | nil => simp
  | @cons w x W v a h ih => cases u with
    | nil => simp
    | cons y u =>
      change (((y*w)%64).beq 0 && kills u W) = true at k
      rw [Bool.and_eq_true] at k
      obtain ⟨c,rfl⟩ := a
      rw [dot_cons]
      apply dvd_add _ (ih u k.2)
      have z : (64:ℕ) ∣ y*w := Nat.dvd_of_mod_eq_zero (Nat.eq_of_beq_eq_true k.1)
      have z : (64:ℤ) ∣ (y:ℤ)*w := by exact_mod_cast z
      rw [← mul_assoc]; exact Dvd.dvd.mul_right z c

/-- `v = k * l` modulo `m`, entry by entry, for a list of natural numbers -/
def Lab (m k : ℤ) (l : List ℕ) (v : List ℤ) := List.Forall₂ (fun (b : ℕ) (x : ℤ) => m ∣ x - k*b) l v
theorem lab_dot {m k : ℤ} {l : List ℕ} {v : List ℤ} (h : Lab m k l v) (r : List ℕ) : m ∣ dot r v - k * (dotN r l : ℤ) := by
  induction h generalizing r with
  | nil => cases r <;> simp [dotN]
  | @cons b x l v a h ih => cases r with
    | nil => simp [dotN]
    | cons y r =>
      change m ∣ _ - k * ((y*b + dotN r l : ℕ) : ℤ)
      rw [dot_cons]
      have := dvd_add (Dvd.dvd.mul_left a (y:ℤ)) (ih r)
      convert this using 1; push_cast; ring
theorem Near.sy {m : ℤ} {a b : List ℤ} (h : Near m a b) : Near m b a := by
  induction h with
  | nil => exact .nil
  | cons x h ih => exact .cons x.sy ih

def dbl (v : List ℤ) := v.map (2*·)
theorem dot_dbl (r : List ℕ) (v : List ℤ) : dot r (dbl v) = 2 * dot r v := by
  induction v generalizing r with
  | nil => simp [dbl]
  | cons x v ih => cases r with
    | nil => simp
    | cons y r =>
      change y*(2*x) + dot r (dbl v) = _
      rw [ih,dot_cons]; ring
theorem get_dbl (v : List ℤ) (i : ℕ) : (dbl v).getD i 0 = 2 * v.getD i 0 := by
  simp only [dbl,List.getD_eq_getElem?_getD,List.getElem?_map]
  cases v[i]? <;> simp
def pick (v : List ℤ) : List ℤ := posZ.map fun i => v.getD i 0
theorem pick_dbl (v : List ℤ) : pick (dbl v) = dbl (pick v) := by
  change _ = (posZ.map fun i => v.getD i 0).map (2*·)
  rw [List.map_map]
  apply List.map_congr_left; intro i _; exact get_dbl v i
theorem act_dbl (A : List (List ℕ)) (v : List ℤ) : (A.map fun a => dot a (dbl v)) = dbl (A.map fun a => dot a v) := by
  change _ = (A.map fun a => dot a v).map (2*·)
  rw [List.map_map]
  apply List.map_congr_left; intro a _; exact dot_dbl a v

/-- the eleven parities are those of label `y` -/
def Par (v : List ℤ) (a : List ℕ) := Lab 2 1 a (pick v)
/-- half of one level has the parities `y` -/
def Half (d : ℕ) (v : List ℤ) (y : List ℕ) := Lab 4 2 y ((tz d).map fun a => dot a v)

structure Tables : Prop where
  h : ∀ d t, d < 4 → t < 4 → hh d t = (tt d).map fun r => rm 1 r (tt t)
  g : ∀ d t, d < 4 → t < 4 → gg d t = (tz d).map fun r => rm 1 r (tt t)
  f : ∀ d t u, d < 4 → t < 4 → u < 4 → ff d t u = (gg d t).map fun r => rm 1 r (tt u)
theorem tablesOf (h : tablesOK = true) : Tables := by
  simp only [tablesOK,List.all_eq_true,List.mem_range,Bool.and_eq_true,decide_eq_true_eq] at h
  exact ⟨fun d t a b => (h d a t b).1.1,fun d t a b => (h d a t b).1.2,fun d t u a b c => (h d a t b).2 u c⟩

theorem entryEq (T : Tables) {u t d : ℕ} (hu : u < 4) (ht : t < 4) (hd : d < 4) {z X1 X2 : List ℤ} (p : Prof30 z)
    (h1 : Near 64 X1 ((tt u).map fun a => dot a z)) (h2 : Near 64 X2 ((tt t).map fun a => dot a X1))
    {g : List ℕ} {N : ℕ} (k : entryTest u t d g N = true) :
    (64:ℤ) ∣ (dot g X2 + 8 * dot (rr N) ((tz d).map fun a => dot a X2)) + (16 * dot (ss N) (pick X2) + 32 * dot (ee N) (pick X1)) := by
  have H : Near 64 ((hh t u).map fun a => dot a z) X2 := by
    rw [T.h t u ht hu]
    exact ((prod_near _ _ z).tr (map_near h1.sy _)).tr h2.sy
  have G : Near 64 ((ff d t u).map fun a => dot a z) ((tz d).map fun a => dot a X2) := by
    rw [T.f d t u hd ht hu]
    refine ((prod_near _ _ z).tr (map_near h1.sy _)).tr ?_
    rw [T.g d t hd ht]
    exact (prod_near _ _ X1).tr (map_near h2.sy _)
  have S : Near 64 ((hz t u).map fun a => dot a z) (pick X2) := by
    unfold hz; rw [pick_row]; exact pick_near H _
  have R : Near 64 ((tz u).map fun a => dot a z) (pick X1) := by
    unfold tz; rw [pick_row]; exact pick_near h1.sy _
  have q := kills_dot p _ k
  have e := (dot_addm _ _ z).tr (((dot_addm _ _ z).tr ((dot_rm 1 g (hh t u) z).ad (dot_rm 8 (rr N) (ff d t u) z))).ad
    ((dot_addm _ _ z).tr ((dot_rm 16 (ss N) (hz t u) z).ad (dot_rm 32 (ee N) (tz u) z))))
  have f := e.tr ((((dot_near H g).mu _).ad ((dot_near G (rr N)).mu _)).ad (((dot_near S (ss N)).mu _).ad ((dot_near R (ee N)).mu _)))
  have := dvd_sub q f
  rw [sub_sub_cancel] at this
  simpa using this

theorem consts {d : ℕ} {v : List ℤ} {a y : List ℕ} (pa : Par v a) (hy : Half d v y) (N : ℕ) :
    (64:ℤ) ∣ (8 * dot (rr N) ((tz d).map fun a => dot a (dbl v)) + 16 * dot (ss N) (pick (dbl v))) - 32 * (conK a y N : ℤ) := by
  rw [act_dbl,pick_dbl,dot_dbl,dot_dbl]
  obtain ⟨c,hc⟩ := lab_dot pa (ss N)
  obtain ⟨e,he⟩ := lab_dot hy (rr N)
  refine ⟨c+e,?_⟩
  unfold conK; push_cast
  linear_combination 32*hc + 16*he

theorem entryUse (T : Tables) {u t d : ℕ} (hu : u < 4) (ht : t < 4) (hd : d < 4) {z v w : List ℤ} (p : Prof30 z)
    (h1 : Near 64 (dbl v) ((tt u).map fun a => dot a z)) (h2 : Near 64 (dbl w) ((tt t).map fun a => dot a (dbl v)))
    {a y : List ℕ} (pa : Par w a) (hy : Half d w y)
    {g : List ℕ} {N : ℕ} (k : entryTest u t d g N = true) : (64:ℤ) ∣ 2 * dot g w + 32 * (conK a y N : ℤ) := by
  have e := entryEq T hu ht hd p h1 h2 k
  have c := consts pa hy N
  rw [pick_dbl v,dot_dbl (ee N),dot_dbl g] at e
  obtain ⟨r,hr⟩ := e
  obtain ⟨s,hs⟩ := c
  exact ⟨r - s - dot (ee N) (pick v),by linear_combination hr - hs⟩

theorem unitRows (n : ℕ → ℤ) : (unitZ.map fun a => dot a (posJ.map n)) = pick (posJ.map n) := by
  simp [unitZ,posJ,pick,posZ]

theorem stepUse (T : Tables) {d0 d : ℕ} (h0 : d0 < 4) (hd : d < 4) {n : ℕ → ℤ} {w : List ℤ}
    (p : Prof30 (posJ.map n)) (h2 : Near 64 (dbl w) ((tt d0).map fun a => dot a (posJ.map n)))
    {a b y : List ℕ} (pa : Par (posJ.map n) a) (pb : Par w b) (hy : Half d w y)
    {R : List (List ℕ × ℕ)} (hR : ∀ r ∈ R, (32:ℤ) ∣ dot r.1 (posJ.map n) + r.2)
    {g : List ℕ} {N : ℕ} {l : List ℕ} (k : stepTest d0 d (R.map (·.1)) g N l = true) :
    (64:ℤ) ∣ 2 * dot g w + 32 * ((conK b y N : ℤ) + dotN (ee N) a) - 2 * dotN l (R.map (·.2)) := by
  set v := posJ.map n with hv
  have H : Near 64 ((tt d0).map fun a => dot a v) (dbl w) := h2.sy
  have G : Near 64 ((gg d d0).map fun a => dot a v) ((tz d).map fun a => dot a (dbl w)) := by
    rw [T.g d d0 hd h0]
    exact (prod_near _ _ v).tr (map_near H _)
  have S : Near 64 ((tz d0).map fun a => dot a v) (pick (dbl w)) := by
    conv_lhs => unfold tz
    rw [pick_row]; exact pick_near H _
  have q := kills_dot p _ k
  have e := (dot_addm _ _ v).tr (((dot_addm _ _ v).tr ((dot_rm 1 g (tt d0) v).ad (dot_rm 8 (rr N) (gg d d0) v))).ad
    ((dot_addm _ _ v).tr ((dot_rm 16 (ss N) (tz d0) v).ad ((dot_addm _ _ v).tr
      ((dot_rm 32 (ee N) unitZ v).ad (dot_rm 2 l (R.map (·.1)) v))))))
  have f := e.tr ((((dot_near H g).mu _).ad ((dot_near G (rr N)).mu _)).ad
    (((dot_near S (ss N)).mu _).ad (Cong.rfl' 64 _)))
  have m := dvd_sub q f
  rw [sub_sub_cancel,hv,unitRows,← hv] at m
  obtain ⟨x1,y1⟩ := m
  obtain ⟨x2,y2⟩ := consts pb hy N
  obtain ⟨x3,y3⟩ := lab_dot pa (ee N)
  have L : Lab 32 (-1) (R.map (·.2)) ((R.map (·.1)).map fun a => dot a v) := by
    clear k f q e y1
    induction R with
    | nil => exact .nil
    | cons r R ih =>
      refine .cons ?_ (ih fun r h => hR r (List.mem_cons_of_mem _ h))
      have := hR r (List.mem_cons_self ..)
      rwa [show dot r.1 v - -1 * (r.2:ℤ) = dot r.1 v + r.2 by ring]
  obtain ⟨x4,y4⟩ := lab_dot L l
  rw [dot_dbl] at y1
  push_cast at y1
  exact ⟨x1-x2-x3-x4,by linear_combination y1 - y2 - 32*y3 - 2*y4⟩
/-- **The invariant.** Every possible triple is on the list, and the state satisfies its equations. -/
def Good (v : List ℤ) := ∀ a d y, a < 8 → d < 4 → y < 9 → Par v (lab (a+1)) → Half d v (lab y) →
  ∃ rows, rule (a+1) d y = some rows ∧ ∀ r ∈ rows, (32:ℤ) ∣ dot r.1 v + r.2

theorem zipAll {α β : Type} {l : List α} {m : List β} {p : α × β → Bool} (h : l.length = m.length)
    (a : (l.zip m).all p = true) (x : α) (hx : x ∈ l) : ∃ y, p (x,y) = true := by
  induction l generalizing m with
  | nil => cases hx
  | cons z l ih => cases m with
    | nil => cases h
    | cons w m =>
      simp only [List.zip_cons_cons,List.all_cons,Bool.and_eq_true] at a
      rcases List.mem_cons.mp hx with rfl|hx
      · exact ⟨w,a.1⟩
      · exact ih (by simpa using h) a.2 hx

theorem entryGood (T : Tables) {u t : ℕ} (hu : u < 4) (ht : t < 4) (ok : entryOK u t = true) {z v w : List ℤ}
    (p : Prof30 z) (h1 : Near 64 (dbl v) ((tt u).map fun a => dot a z))
    (h2 : Near 64 (dbl w) ((tt t).map fun a => dot a (dbl v))) : Good w := by
  intro a d y ha hd hy pa py
  simp only [entryOK,List.all_eq_true,List.mem_range] at ok
  have k := ok a ha d hd y hy
  unfold entryCell at k
  rw [Bool.or_eq_true] at k
  rcases k with k|k
  · exfalso
    unfold entryFalse at k
    rw [Bool.and_eq_true] at k
    have q := entryUse T hu ht hd p h1 h2 pa py k.1
    have o := Nat.eq_of_beq_eq_true k.2
    simp only [dot_nil] at q
    omega
  · cases hr : rule (a+1) d y with
    | none => rw [hr] at k; simp at k
    | some rows =>
      rw [hr] at k
      simp only [Option.elim_some,entryGoal,Bool.and_eq_true] at k
      refine ⟨rows,rfl,fun r hrr => ?_⟩
      obtain ⟨N,hN⟩ := zipAll (Nat.eq_of_beq_eq_true k.1).symm k.2 r hrr
      rw [Bool.and_eq_true] at hN
      have q := entryUse T hu ht hd p h1 h2 pa py hN.1
      have o := Nat.eq_of_beq_eq_true hN.2
      dsimp only at q o
      omega

theorem findKey (a d y : ℕ) (rows : List (List ℕ × ℕ)) (h : rule a d y = some rows) : ((a,d,y),rows) ∈ rules := by
  unfold rule at h
  rw [Option.map_eq_some_iff] at h
  obtain ⟨p,hp,rfl⟩ := h
  have m := List.mem_of_find?_eq_some hp
  have s := List.find?_some hp
  simp only [same,Bool.and_eq_true] at s
  have e : p.1 = (a,d,y) := Prod.ext (Nat.eq_of_beq_eq_true s.1)
    (Prod.ext (Nat.eq_of_beq_eq_true s.2.1) (Nat.eq_of_beq_eq_true s.2.2))
  rw [← e]; exact m

theorem stepGood (T : Tables) (ok : stepOK = true) {d0 : ℕ} (h0 : d0 < 4) {n : ℕ → ℤ} {w : List ℤ}
    (p : Prof30 (posJ.map n)) (h2 : Near 64 (dbl w) ((tt d0).map fun a => dot a (posJ.map n)))
    (g : Good (posJ.map n))
    (from_ : ∀ b, b < 8 → Par w (lab (b+1)) → ∃ a, a < 8 ∧ Par (posJ.map n) (lab (a+1)) ∧
      Half d0 (posJ.map n) (lab (b+1))) : Good w := by
  intro b d y hb hd hy pb py
  obtain ⟨a,ha,pa,hh⟩ := from_ b hb pb
  obtain ⟨R,hr,hR⟩ := g a d0 (b+1) ha h0 (by omega) pa hh
  have m := findKey _ _ _ _ hr
  unfold stepOK at ok
  rw [Bool.and_eq_true] at ok
  obtain ⟨c,hc⟩ := zipAll (Nat.eq_of_beq_eq_true ok.2) ok.1 _ m
  simp only [stepOne,List.all_eq_true,List.mem_range] at hc
  have k := hc d hd y hy
  unfold stepCell at k
  rw [Bool.or_eq_true] at k
  rcases k with k|k
  · exfalso
    unfold stepFalse at k
    rw [Bool.and_eq_true] at k
    have q := stepUse T h0 hd p h2 pa pb py hR k.1
    have o := k.2
    rw [Bool.not_eq_true',← Bool.not_eq_true] at o
    apply o
    rw [Nat.beq_eq]
    unfold stepK
    simp only [dot_nil] at q
    omega
  · cases hr' : rule (b+1) d y with
    | none => rw [hr'] at k; simp at k
    | some rows =>
      rw [hr'] at k
      simp only [Option.elim_some,stepGoal,Bool.and_eq_true] at k
      refine ⟨rows,rfl,fun r hrr => ?_⟩
      obtain ⟨N,hN⟩ := zipAll (Nat.eq_of_beq_eq_true k.1).symm k.2 r hrr
      rw [Bool.and_eq_true] at hN
      have q := stepUse T h0 hd p h2 pa pb py hR hN.1
      have o := Nat.eq_of_beq_eq_true hN.2
      unfold stepK at o
      dsimp only at q o
      omega

theorem allBitsUse (n : ℕ) (p : List ℕ → Bool) (h : allBits n p = true) (l : List ℕ) (hl : l.length = n)
    (b : ∀ x ∈ l, x = 0 ∨ x = 1) : p l = true := by
  induction n generalizing p l with
  | zero => rw [List.length_eq_zero_iff.mp hl]; exact h
  | succ n ih =>
    change (allBits n (fun l => p (0::l)) && allBits n (fun l => p (1::l))) = true at h
    rw [Bool.and_eq_true] at h
    cases l with
    | nil => cases hl
    | cons x l =>
      have hl' : l.length = n := by simpa using hl
      have b' := fun y hy => b y (List.mem_cons_of_mem _ hy)
      rcases b x (List.mem_cons_self ..) with rfl|rfl
      · exact ih (fun l => p (0::l)) h.1 l hl' b'
      · exact ih (fun l => p (1::l)) h.2 l hl' b'
theorem parities (v : List ℤ) : ∃ l : List ℕ, l.length = v.length ∧ (∀ x ∈ l, x = 0 ∨ x = 1) ∧ Lab 2 1 l v := by
  induction v with
  | nil => exact ⟨[],rfl,by simp,.nil⟩
  | cons x v ih =>
    obtain ⟨l,a,b,c⟩ := ih
    refine ⟨(x%2).toNat::l,by simp [a],?_,.cons (by omega) c⟩
    intro y hy
    rcases List.mem_cons.mp hy with rfl|hy
    · omega
    · exact b y hy

/-- **Backward parity closure.** Before a parity on the list (or parity 0) there is a parity on the list, or parity 0. -/
theorem before (T : Tables) {u d : ℕ} (hu : u < 4) (hd : d < 4) (r1 : sepRows u d = true) (r2 : sepBits u d = true)
    {z v : List ℤ} (p : Prof30 z) (h1 : Near 64 (dbl v) ((tt u).map fun a => dot a z))
    {y : ℕ} (hy : y < 9) (py : Half d v (lab y)) : ∃ a, a < 9 ∧ Par v (lab a) := by
  obtain ⟨l,len,bits,pl⟩ := parities (pick v)
  simp only [sepBits,List.all_eq_true,List.mem_range] at r2
  have k := allBitsUse 11 _ (r2 y hy) l (by rw [len]; simp [pick,posZ]) bits
  rw [Bool.or_eq_true] at k
  rcases k with k|k
  · exfalso
    rw [List.any_eq_true] at k
    obtain ⟨N,hN,o⟩ := k
    simp only [sepRows,List.all_eq_true] at r1
    have q := kills_dot p _ (r1 N hN)
    have H : Near 64 ((tt u).map fun a => dot a z) (dbl v) := h1.sy
    have G : Near 64 ((gg d u).map fun a => dot a z) ((tz d).map fun a => dot a (dbl v)) := by
      rw [T.g d u hd hu]; exact (prod_near _ _ z).tr (map_near H _)
    have S : Near 64 ((tz u).map fun a => dot a z) (pick (dbl v)) := by
      unfold tz; rw [pick_row]; exact pick_near H _
    have e := (dot_addm _ _ z).tr (((dot_rm 8 (rr N) (gg d u) z).tr ((dot_near G (rr N)).mu _)).ad
      ((dot_rm 16 (ss N) (tz u) z).tr ((dot_near S (ss N)).mu _)))
    have m := dvd_sub q e
    rw [sub_sub_cancel] at m
    have c := consts pl py N
    have o := Nat.eq_of_beq_eq_true o
    push_cast at m
    omega
  · rw [List.contains_iff_mem] at k
    obtain ⟨i,hi,e⟩ := List.getElem_of_mem k
    refine ⟨i,by simpa [labels] using hi,?_⟩
    unfold lab Par
    rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hi]
    simpa [e] using pl

theorem noZero : ∀ a : Fin 9, ∀ d : Fin 4, rule a.val d.val 0 = none := by decide +kernel
#print axioms entryGood
#print axioms stepGood
#print axioms before
end UnitStep
