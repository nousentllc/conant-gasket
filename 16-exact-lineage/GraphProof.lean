import Label1
import Label2
namespace Atlas
def Exact (d : Nat) (g : Graph) (s : Bool) (q : Types) (n b k : Nat) :=
    g.n = n ∧ g.width = b ∧ q.width = k ∧
    (∀ i < n, ∃ w, run d w = repr g i) ∧
    (∀ w, ∃ i, i < n ∧ run d w = repr g i ∧ ∀ j, j < n → run d w = repr g j → j = i) ∧
    (∀ i < n, tag g (col g.sort.back i) = 0 ↔ i < b) ∧
    (∀ a, a < k ↔ ∃ i, i < n ∧ tag g i = 0 ∧ label q i = a) ∧
    (∀ i < n, ∀ j < n, (machine d).equivTree s (repr g i) (repr g j) ↔ label q i = label q j)

theorem exactTypes {g : Graph} {d : Nat} {s : Bool} {q : Types}
    (p : valid d g = true) (t : good g s q = true) :
    Exact d g s q g.n g.width q.width :=
  ⟨rfl,rfl,rfl,(enumeration p).1,(enumeration p).2.1,(enumeration p).2.2,
    realized p t,fun _ hi _ hj => classified p t hi hj⟩

theorem forward : Exact 1 D1.g false D1.ordered 2883 961 367 ∧
    Exact 1 D1.g true D1.free 2883 961 45 :=
  ⟨exactTypes D1.closed D1.orderedOK,exactTypes D1.closed D1.freeOK⟩

theorem reverse : Exact 2 D2.g false D2.ordered 696 232 20 ∧
    Exact 2 D2.g true D2.free 696 232 5 :=
  ⟨exactTypes D2.closed D2.orderedOK,exactTypes D2.closed D2.freeOK⟩
end Atlas
