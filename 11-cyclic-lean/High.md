# Surviving paths in the second-order tensor system

High.lean uses the pinned Lean 4.37.0 toolchain and Std. It formalizes the binary path rules of the cyclic sweep argument for an arbitrary positive number of axes, including all dimensions in the manuscript.

## State and path conventions

A state stores an ordered list of factors and a waiting count. The list length is the dimension. At a sweep boundary a waiting count of zero means field D. A positive count i means field i. Its first possible advance is into axis i+1. The three factors a, v, t denote the column vectors (1,0,0), (1,1,0), (0,0,1) over the binary field. A rule records each output with coefficient one.

| Input | Copy 0 | Copy 1 | Advance 0 | Advance 1 |
|---|---|---|---|---|
| a | a | v | none | a |
| v | a or t | v or t | v | t |
| t | none | none | t | t |

A surviving sweep is either entirely copied or has one consecutive interval of advances. An advance moves the field to the axis being visited. Missing its next opportunity forces copies until the same axis is visited one revolution later. Thus a path with any advances copies exactly its initial waiting count, advances through an interval of positive length, then copies the remaining suffix. The Sweep definition encodes that partition directly. The Trace relation records successive states at complete sweep boundaries.

## Checked statements in Gasket.High

- live_sweep and stopped_dies prove that when an input contains t, stopping before the end of a sweep leaves no surviving continuation through the next sweep. A surviving sweep followed by another sweep must end in field D. From field D it must have advanced on every axis.
- collapse_0011 proves that any surviving path starting with at least one t ends in field D with all factors t after two all-zero sweeps and two all-one sweeps. padded_collapse allows an arbitrary prefix of complete sweeps.
- Ready means field D, first factor t and all factors in {v,t}. stopped_at_first proves that an interrupted sweep from a Ready state ends with a positive waiting count and t as its first factor, so its next required copy is impossible.
- unique_live_trace proves that from Ready, for every finite list of complete digit sweeps, one history is uninterrupted, ends Ready and admits a next sweep. Every history admitting another sweep equals this history. Ready.continues supplies the existence of the extension.
- unique_padded_trace proves that with the four final sweeps appended, there is exactly one surviving history from Ready, ending at the all-t state. No extension condition is needed for this statement.

The definitions start at the path rules in the displayed table. These proofs do not derive the rules from integer sheet sums or construct the full binary linear operator from them. They do not prove the pulse identities, the filtration, or an all-dimensional bubble volume. The separate certificate steps are still needed to connect these facts.

The file compiled without placeholders or added axioms. The Lean axiom audit reported propext for live_sweep and stopped_at_first, propext and Quot.sound for collapse_0011 and padded_collapse, and the standard propext, Classical.choice and Quot.sound for unique_live_trace and unique_padded_trace.
