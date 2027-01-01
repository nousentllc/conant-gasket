
def total (a f : Nat → Int) (S : List Nat) : Int :=
  (S.map (fun s => a s * f s)).sum

def zeroPair (a : Nat → Int) (S : List Nat) :=
  ∀ x y : List Nat, x.length = 7 → y.length = 7 →
    total a (fun s => (paths s x : Int) * paths s y) S = 0

theorem distribute (a : Nat → Int) (S : List Nat) (c : Int)
    (x y : List Nat) (t : Recipe) :
    total a (fun s => score s ((c,x,y)::t)) S =
      c * total a (fun s => (paths s x : Int) * paths s y) S +
      total a (fun s => score s t) S := by
  induction S with
  | nil => simp [total]
  | cons j l ih =>
    simp only [total, List.map_cons, List.sum_cons] at *
    rw [ih, score, Int.mul_add, Int.mul_add, Int.mul_assoc c,
        ← Int.mul_assoc (a j) c, Int.mul_comm (a j) c, Int.mul_assoc]
    omega

theorem combine (a : Nat → Int) (S : List Nat) (h : zeroPair a S)
    (t : Recipe) (good : t.all (fun z => z.2.1.length == 7 && z.2.2.length == 7) = true) :
    total a (fun s => score s t) S = 0 := by
  induction t with
  | nil => clear h; induction S with
    | nil => rfl
    | cons j l ih => simp [total,score] at *; exact ih
  | cons p t ih =>
    rcases p with ⟨c,x,y⟩
    simp only [List.all_cons, Bool.and_eq_true, beq_iff_eq] at good
    rw [distribute, h x y good.1.1 good.1.2, ih good.2]
    simp

theorem single (a : Nat → Int) (S : List Nat) (i : Nat) (d : Int)
    (ok : S.Nodup) :
    total a (fun j => if j = i then d else 0) S =
      if i ∈ S then a i * d else 0 := by
  induction S with
  | nil => simp [total]
  | cons j l ih =>
    obtain ⟨hn,hl⟩ := List.nodup_cons.mp ok
    unfold total at *
    rw [List.map_cons,List.sum_cons,ih hl]
    by_cases e : j = i
    · subst j; simp [hn]
    · simp [e, Ne.symm e]

theorem fullRank (a : Nat → Int) (h : zeroPair a (List.range 45))
    (i : Nat) (hi : i < 45) : a i = 0 := by
  have ok := List.all_eq_true.mp allRows i (List.mem_range.mpr hi)
  simp only [row, Bool.and_eq_true, bne_iff_ne] at ok
  have z := combine a _ h (recipe i).2 ok.1.2
  have eq : total a (fun j => score j (recipe i).2) (List.range 45) =
      total a (fun j => if j = i then (recipe i).1 else 0) (List.range 45) := by
    unfold total
    apply congrArg List.sum
    apply List.map_congr_left
    intro j hj
    exact congrArg (a j * ·) (eq_of_beq (List.all_eq_true.mp ok.2 j hj))
  rw [eq, single a _ i _ List.nodup_range, ite_eq_left (List.mem_range.mpr hi)] at z
  exact (Int.mul_eq_zero.mp z).resolve_right ok.1.1
end Recover
