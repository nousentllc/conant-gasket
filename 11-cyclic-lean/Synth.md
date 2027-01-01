# Tensor synthesis on raw moment coordinates

`Gasket.Synth.span` proves that every additive property containing zero and all encoded $a,v,t$ tensors holds for every raw Boolean state. The only import is `Seed`. The statement has no assumption on the dimension or the dynamics.

The proof replaces one axis at a time by an order delta. Order zero uses $a$, order two uses $t$ and order one uses $v+a$. The other factors are unchanged. The intermediate columns therefore belong to every additive class containing the original tensors. After processing the last axis, the columns are coordinate deltas. A finite list enumerates all field and order coordinates. Induction over this list proves the result for arbitrary supported functions, and every raw state has support in this list.

This proves spanning without using a cardinality argument. Independence is unnecessary for the extension of linear equalities.

Compile after `Seed` with `LEAN_PATH=. lean -j 1 -DwarningAsError=true -o Synth.olean Synth.lean`. The axiom check on `span` lists only `propext`, `Classical.choice` and `Quot.sound`.
