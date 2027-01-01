# A nonzero kernel vector in every dimension

The theorem `Gasket.rankDrop` in `Drop.lean` applies for every $n\ge2$. Its only algebraic assumptions are that $F:\mathbb F_2^n\to\mathbb F_2^n$ and $t:\mathbb F_2^n\to\mathbb F_2$ preserve addition, and that some vector has $t(x)=1$. The coordinates are zero-based. For a suitable index $r$ and bit $b$, it produces a nonzero $x$ with
$$
 F(x)_i=t(x)\bigl(\mathbf 1_{r<i}+b\bigr)\qquad(0\le i<n).
$$
Equivalently the corrected map $x\mapsto F(x)+t(x)(\mathbf 1_{r<i}+b)_i$ has a nonzero kernel. In the sweep argument $b=1$ selects the extra zero sweep, which adds the all-ones vector to the suffix.

If $F$ identifies two distinct vectors, their sum works with the empty suffix and $b=0$. Otherwise $F$ permutes the finite space. If no witness exists, every suffix and its complement must have a preimage in $\ker t$. This would force $F(\ker t)$ to contain every basis vector, since adjacent suffixes differ in one coordinate and the complement of the empty suffix gives the full suffix. By addition it then contains every vector. Injectivity contradicts the assumed value $t(x)=1$.

The formal proof constructs a duplicate-free table for arbitrary $n$ and proves that every vector belongs to it. The two public declarations for reuse are `Gasket.bitTable` and `Gasket.in_bitTable`. No finite range of dimensions is substituted for the induction. The theorem does not identify $F,t$ with particular sweep matrices or establish the existence of the required pulse words.

## Verification

Using the pinned Lean 4.37.0 toolchain, `lean -o Drop.olean Drop.lean` completed without warnings. The only import is `Std`. The named axiom audit for `Gasket.rankDrop` returned `propext` and `Quot.sound`. This record covers elaboration, kernel acceptance through Lean, and the axiom audit. Separate replay is outside this record.
