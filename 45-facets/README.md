# The shapes of the facets: Theorems 5.2 and 5.3 in Lean

Two colours, `b = 2`, blank page. No assumption, only the three standard axioms.

- **`Facets.shapes`**: every region into which the lines divide the page, at every level, is a rectangle with one of the shapes in McIlroy's corrected list. With both sides at least 3 these are
  `R_k x R_k`, `R_k x R_(k+1)`, `R_k x 2R_k`, `R_(k+1) x 2R_k`, `2R_k x R_(k+2)` and `2R_k x R_(k+1)`, where `R_k` = 1, 2, 3, 5, 9, ... `Facets.sixth_class` shows that the last one, which his list lacks, occurs.
- **`Facets.families`**: inside the double of a facet with both sides at least 3 there is exactly one facet of at least `(2w-2) x (2h-2)`. It is in the same class with `k+1`, except that `4 x 5` can follow `3 x 3`.
  **`Facets.endless`** is the infinite family.

A region is the set of cells that can be reached from a cell without crossing a drawn line (`Facets.region`). `Facets.regions_are_facets` says that these sets are rectangles.

**The idea.** In the middle of a long side the state of a cell depends only on the parity of its place. So all facets fall into 222 kinds: 184 single ones and 38 families with a size `2^K`. What a facet leaves
in its double is the same for every `K`, and it is enough to check the smallest member of each family.

| File | What it proves |
|---|---|
| `FacetTables` | the 222 kinds and their 1,330 new facets (written by `tables.py`) |
| `FacetChecks` | the finite check, by the kernel |
| `FacetSides` | from the shortest long side to all long sides |
| `FacetBoxes` | one level, and the induction over all levels |
| `FacetTheorems` | regions, shapes, families |

The theorems were first proved on paper in another way, with 260 types; that proof had been repaired twice and is no longer used. Proof and files are Claude's. `verify.py` builds the folder and runs five
checkers; the results are in `receipts/`. The build needs `40-fate-law` and `41-white-blocks`. 1 January 2027. No person has checked the mathematics.
