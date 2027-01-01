import Lineage
namespace Recover
open Lineage
set_option maxHeartbeats 4000000
set_option maxRecDepth 5000
abbrev Recipe := List (Int × List Nat × List Nat)
def recipe : Nat → Int × Recipe
  | 0 => (16,[(-1,[1,0,1,0,1,0,0],[1,1,0,1,0,1,0]),(1,[1,0,1,0,1,1,0],[1,1,0,1,0,1,0])])
  | 1 => (16,[(-1,[1,0,1,0,1,1,0],[1,1,0,1,0,1,0]),(1,[1,0,1,1,1,1,0],[1,1,0,1,0,1,0])])
  | 2 => (8,[(1,[1,0,0,1,0,1,0],[1,1,1,1,1,1,0])])
  | 3 => (16,[(1,[0,1,0,0,1,0,1],[0,1,0,1,1,0,0])])
  | 4 => (16,[(1,[0,0,1,0,1,1,0],[0,0,1,0,1,1,0])])
  | 5 => (8,[(1,[1,0,1,1,0,0,0],[1,1,1,1,1,1,0])])
  | 6 => (16,[(1,[0,1,1,0,0,0,0],[0,1,1,0,0,1,0])])
  | 7 => (16,[(1,[1,0,1,0,0,0,0],[1,1,1,1,0,0,0])])
  | 8 => (32,[(1,[1,0,0,0,0,0,1],[1,1,1,0,0,1,0]),(1,[1,0,1,0,0,0,0],[1,1,0,0,0,1,0]),(-1,[1,0,1,0,0,0,0],[1,1,1,1,0,0,0]),(-1,[1,0,0,0,1,1,0],[1,1,1,0,0,1,0]),(-1,[1,0,1,0,1,0,0],[1,1,1,0,0,0,0]),(2,[1,1,0,1,1,1,0],[1,1,1,0,0,0,0])])
  | 9 => (16,[(1,[0,1,0,0,1,0,1],[0,1,0,1,0,0,0])])
  | 10 => (32,[(-1,[1,0,1,0,0,0,0],[1,1,0,0,0,1,0]),(-1,[1,0,1,0,0,0,0],[1,1,1,1,0,0,0]),(1,[1,0,1,0,1,0,0],[1,1,1,0,0,0,0])])
  | 11 => (16,[(1,[1,0,1,0,1,0,0],[1,1,0,1,0,1,0])])
  | 12 => (32,[(-1,[0,1,0,0,1,0,1],[0,1,0,1,0,0,0]),(-2,[0,1,1,0,0,0,0],[0,1,1,0,0,1,0]),(1,[0,1,0,1,1,1,0],[0,1,1,1,0,0,0])])
  | 13 => (16,[(1,[1,0,1,0,0,0,0],[1,1,0,0,0,1,0])])
  | 14 => (32,[(-1,[0,1,0,0,1,0,1],[0,1,0,1,0,0,0]),(-1,[0,1,0,0,1,0,1],[0,1,0,1,1,0,0]),(1,[0,1,0,0,1,0,1],[0,1,1,1,1,1,0])])
  | 15 => (256,[(8,[0,1,1,0,0,0,0],[0,1,1,0,0,1,0]),(-3,[0,1,0,0,0,1,0],[0,1,1,1,0,0,0]),(-2,[0,1,0,0,1,1,0],[0,1,1,0,0,0,0]),(-4,[0,1,0,1,1,1,0],[0,1,1,1,0,0,0]),(2,[0,1,0,0,1,1,0],[0,1,1,1,0,0,0])])
  | 16 => (16,[(1,[1,0,1,0,0,0,0],[1,1,1,0,1,0,0])])
  | 17 => (16,[(-1,[1,0,1,0,0,0,0],[1,1,0,0,0,1,0]),(-1,[1,1,0,0,0,1,0],[1,1,1,1,0,0,1]),(1,[1,0,1,1,1,1,0],[1,1,0,0,0,1,0])])
  | 18 => (32,[(-1,[0,1,0,0,0,0,0],[0,1,0,0,0,0,0]),(-1,[0,1,0,0,1,0,1],[0,1,0,1,0,0,0]),(-2,[0,1,1,0,0,0,0],[0,1,1,0,0,1,0]),(1,[0,1,0,1,0,0,0],[0,1,1,1,1,1,0])])
  | 19 => (1024,[(-64,[0,0,1,0,1,1,0],[0,0,1,0,1,1,0]),(-1,[0,0,0,0,0,1,0],[0,0,1,0,0,0,1]),(-1,[0,0,0,0,0,1,0],[0,0,1,1,0,0,0]),(-4,[0,0,0,0,1,1,0],[0,0,0,0,1,1,0]),(-8,[0,0,0,1,1,1,0],[0,0,1,1,1,1,0]),(-1,[0,0,0,0,0,0,0],[0,0,1,1,1,1,0]),(16,[0,0,1,1,1,1,0],[0,0,1,1,1,1,0])])
  | 20 => (8,[(1,[1,0,0,1,0,0,0],[1,1,1,1,1,1,0])])
  | 21 => (16,[(1,[0,1,0,0,0,0,0],[0,1,0,0,0,0,0])])
  | 22 => (32,[(1,[0,0,0,0,0,1,0],[0,0,1,0,0,0,1])])
  | 23 => (8,[(1,[1,0,0,0,0,1,0],[1,1,1,1,1,1,0])])
  | 24 => (16,[(1,[1,0,0,1,1,0,0],[1,1,0,1,0,1,0])])
  | 25 => (16,[(1,[0,0,0,0,1,1,0],[0,0,0,1,1,1,0])])
  | 26 => (16,[(-1,[1,0,0,0,0,0,1],[1,1,1,0,0,1,0]),(1,[1,0,0,0,0,0,1],[1,1,1,0,0,0,0])])
  | 27 => (32,[(1,[0,0,0,0,0,1,0],[0,0,1,1,0,0,0])])
  | 28 => (16,[(1,[1,0,0,0,0,0,1],[1,1,1,0,0,1,0])])
  | 29 => (16,[(1,[1,1,0,0,0,1,0],[1,1,1,1,0,0,1])])
  | 30 => (16,[(-1,[0,0,0,0,1,1,0],[0,0,0,1,1,1,0]),(1,[0,0,0,0,1,1,0],[0,0,0,0,1,1,0])])
  | 31 => (64,[(1,[0,1,0,0,0,1,0],[0,1,1,1,0,0,0])])
  | 32 => (128,[(1,[0,1,0,0,1,1,0],[0,1,1,0,0,0,0])])
  | 33 => (512,[(-76,[0,0,0,0,0,1,0],[0,0,0,1,0,1,0]),(4,[0,0,0,0,1,1,0],[0,0,0,1,1,1,0]),(8,[0,0,0,0,0,1,0],[0,0,1,0,0,0,1]),(8,[0,0,0,0,0,1,0],[0,0,1,1,0,0,0]),(-14,[0,0,0,0,0,1,0],[0,0,0,0,0,1,0]),(-16,[0,0,0,1,1,1,0],[0,0,1,1,1,1,0]),(1,[0,0,0,0,0,0,0],[0,0,0,1,1,1,0]),(8,[0,0,0,1,1,1,0],[0,0,0,1,1,1,0])])
  | 34 => (32,[(-1,[1,0,0,0,0,0,1],[1,1,1,0,0,1,0]),(1,[1,0,0,0,1,1,0],[1,1,1,0,0,1,0])])
  | 35 => (512,[(180,[0,0,0,0,0,1,0],[0,0,0,1,0,1,0]),(-28,[0,0,0,0,1,1,0],[0,0,0,1,1,1,0]),(-24,[0,0,0,0,0,1,0],[0,0,1,0,0,0,1]),(-24,[0,0,0,0,0,1,0],[0,0,1,1,0,0,0]),(18,[0,0,0,0,0,1,0],[0,0,0,0,0,1,0]),(48,[0,0,0,1,1,1,0],[0,0,1,1,1,1,0]),(1,[0,0,0,0,0,0,0],[0,0,0,1,1,1,0]),(-24,[0,0,0,1,1,1,0],[0,0,0,1,1,1,0])])
  | 36 => (16384,[(1728,[0,0,0,0,0,1,0],[0,0,0,1,0,1,0]),(-128,[0,0,0,0,1,1,0],[0,0,0,1,1,1,0]),(-144,[0,0,0,0,0,1,0],[0,0,1,0,0,0,1]),(-144,[0,0,0,0,0,1,0],[0,0,1,1,0,0,0]),(48,[0,0,0,0,1,1,0],[0,0,0,0,1,1,0]),(252,[0,0,0,0,0,1,0],[0,0,0,0,0,1,0]),(384,[0,0,0,1,1,1,0],[0,0,1,1,1,1,0]),(-16,[0,0,0,0,0,0,0],[0,0,1,1,1,1,0]),(-16,[0,0,0,0,0,0,0],[0,0,0,1,1,1,0]),(-192,[0,0,0,1,1,1,0],[0,0,0,1,1,1,0]),(1,[0,0,0,0,0,0,0],[0,0,0,0,0,0,0])])
  | 37 => (1024,[(-180,[0,0,0,0,0,1,0],[0,0,0,1,0,1,0]),(60,[0,0,0,0,1,1,0],[0,0,0,1,1,1,0]),(12,[0,0,0,0,0,1,0],[0,0,1,0,0,0,1]),(12,[0,0,0,0,0,1,0],[0,0,1,1,0,0,0]),(-48,[0,0,0,0,1,1,0],[0,0,0,0,1,1,0]),(-18,[0,0,0,0,0,1,0],[0,0,0,0,0,1,0]),(-48,[0,0,0,1,1,1,0],[0,0,1,1,1,1,0]),(4,[0,0,0,0,0,0,0],[0,0,1,1,1,1,0]),(-1,[0,0,0,0,0,0,0],[0,0,0,1,1,1,0]),(24,[0,0,0,1,1,1,0],[0,0,0,1,1,1,0])])
  | 38 => (1024,[(-180,[0,0,0,0,0,1,0],[0,0,0,1,0,1,0]),(-4,[0,0,0,0,1,1,0],[0,0,0,1,1,1,0]),(8,[0,0,0,0,0,1,0],[0,0,1,0,0,0,1]),(8,[0,0,0,0,0,1,0],[0,0,1,1,0,0,0]),(-18,[0,0,0,0,0,1,0],[0,0,0,0,0,1,0]),(-16,[0,0,0,1,1,1,0],[0,0,1,1,1,1,0]),(-1,[0,0,0,0,0,0,0],[0,0,0,1,1,1,0]),(24,[0,0,0,1,1,1,0],[0,0,0,1,1,1,0])])
  | 39 => (32,[(-1,[1,0,0,0,0,0,1],[1,1,1,0,0,1,0]),(-1,[1,0,1,0,0,0,0],[1,1,0,0,0,1,0]),(-1,[1,1,0,0,0,1,0],[1,1,1,1,0,0,1]),(1,[1,1,0,0,0,1,0],[1,1,1,0,0,1,0])])
  | 40 => (16,[(1,[0,0,0,0,0,1,0],[0,0,0,1,0,1,0])])
  | 41 => (16,[(-2,[1,0,0,1,0,0,0],[1,1,1,1,1,1,0]),(1,[1,0,1,0,0,0,0],[1,1,0,0,0,1,0]),(1,[1,1,0,0,0,1,0],[1,1,1,1,0,0,1]),(-1,[1,0,1,1,1,1,0],[1,1,0,0,0,1,0]),(1,[1,1,0,0,1,1,0],[1,1,1,0,1,0,0])])
  | 42 => (8,[(1,[1,0,0,0,1,0,1],[1,1,1,1,1,1,0])])
  | 43 => (16,[(-1,[1,0,0,1,1,0,0],[1,1,0,1,0,1,0]),(1,[1,0,0,1,1,0,0],[1,1,1,0,1,0,0])])
  | 44 => (128,[(-2,[0,0,0,0,0,1,0],[0,0,0,1,0,1,0]),(-1,[0,0,0,0,0,1,0],[0,0,1,0,0,0,1]),(-1,[0,0,0,0,0,1,0],[0,0,1,1,0,0,0]),(2,[0,0,0,0,0,1,0],[0,0,0,0,0,1,0])])
  | _ => (0,[])
def score (s : Nat) : Recipe → Int
  | [] => 0
  | (c,a,b)::t => c * paths s a * paths s b + score s t
def entry (i s : Nat) : Bool :=
  score s (recipe i).2 == (if s = i then (recipe i).1 else 0)
def row (i : Nat) : Bool :=
  ((recipe i).1 != 0) && (recipe i).2.all (fun z => z.2.1.length == 7 && z.2.2.length == 7) &&
    (List.range 45).all (entry i)
theorem row0 : row 0 = true := by decide
theorem row1 : row 1 = true := by decide
theorem row2 : row 2 = true := by decide
theorem row3 : row 3 = true := by decide
theorem row4 : row 4 = true := by decide
theorem row5 : row 5 = true := by decide
theorem row6 : row 6 = true := by decide
theorem row7 : row 7 = true := by decide
theorem row8 : row 8 = true := by decide
theorem row9 : row 9 = true := by decide
theorem row10 : row 10 = true := by decide
theorem row11 : row 11 = true := by decide
theorem row12 : row 12 = true := by decide
theorem row13 : row 13 = true := by decide
theorem row14 : row 14 = true := by decide
theorem row15 : row 15 = true := by decide
theorem row16 : row 16 = true := by decide
theorem row17 : row 17 = true := by decide
theorem row18 : row 18 = true := by decide
theorem row19 : row 19 = true := by decide
theorem row20 : row 20 = true := by decide
theorem row21 : row 21 = true := by decide
theorem row22 : row 22 = true := by decide
theorem row23 : row 23 = true := by decide
theorem row24 : row 24 = true := by decide
theorem row25 : row 25 = true := by decide
theorem row26 : row 26 = true := by decide
theorem row27 : row 27 = true := by decide
theorem row28 : row 28 = true := by decide
theorem row29 : row 29 = true := by decide
theorem row30 : row 30 = true := by decide
theorem row31 : row 31 = true := by decide
theorem row32 : row 32 = true := by decide
theorem row33 : row 33 = true := by decide
theorem row34 : row 34 = true := by decide
theorem row35 : row 35 = true := by decide
theorem row36 : row 36 = true := by decide
theorem row37 : row 37 = true := by decide
theorem row38 : row 38 = true := by decide
theorem row39 : row 39 = true := by decide
theorem row40 : row 40 = true := by decide
theorem row41 : row 41 = true := by decide
theorem row42 : row 42 = true := by decide
theorem row43 : row 43 = true := by decide
theorem row44 : row 44 = true := by decide
theorem allRows : (List.range 45).all row = true := by
  have e : List.range 45 = [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44] := by decide
  rw [e]
  simp only [List.all_cons, List.all_nil, Bool.and_true, row0, row1, row2, row3, row4, row5, row6, row7, row8, row9, row10, row11, row12, row13, row14, row15, row16, row17, row18, row19, row20, row21, row22, row23, row24, row25, row26, row27, row28, row29, row30, row31, row32, row33, row34, row35, row36, row37, row38, row39, row40, row41, row42, row43, row44]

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
