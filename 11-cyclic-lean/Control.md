# Control on nonzero binary vectors

The Lean 4.37.0 file Control.lean uses only Std. Gasket.control proves that for every n at least three, any reflexive transitive relation permitting each directed distance-two addition and, when n is at least four, each directed distance-three addition relates every pair of nonzero Boolean vectors. Gasket.control_odd uses only distance two when n is odd. Gasket.gate_twice and Gasket.gate_commutator prove the two concrete gate identities used in the construction.

The proof treats a path with equal endpoints as a trivial link. For three distinct vertices the four-gate commutator extends a link by one edge. A walk of length n+1 reaches the next coordinate. In odd dimension it consists entirely of distance-two steps. In even dimension it has one distance-three step and (n−2)/2 distance-two steps. From any nonzero vector a fixed true coordinate can fill every other position, and these additions can be reversed.

This theorem is the control implication for a relation satisfying the stated gate hypotheses. It does not construct the physical pulse words or prove those hypotheses for the sheet matrices. The named theorems compiled under the pinned Lean version. The axiom audit for both control theorems reported the standard propext, Classical.choice and Quot.sound dependencies. No custom axiom or placeholder was added.
