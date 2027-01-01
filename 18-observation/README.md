# How much permanent silence can a lineage hide?

Conant gasket · observation round 4 · 31 December 2026 · [previous round](../17-observation/README.md)

**In dimension seven, two populations can agree on every single-path observation while differing in permanent silence by 32/33. Ordinary independent pairs reduce this to 3/16. Forcing opposite first daughters determines the silent fraction exactly, even though 32 directions of the population remain invisible.** Retaining the labels of two distinct first-daughter sampling rules identifies the full population in D4–7.

We use the forward framed parity system of [round 3](../17-observation/Geometry.md). A cut emits one bit before branching. One sweep has D cuts. Types identify histories under independent exchanges at each fork. A population is **any distribution on reachable types**. Each group starts with one type drawn from that distribution. Repeated paths in that group start from the same type. Our results compare exact laws. Arbitrary mixtures include populations that may never arise by sampling a fixed sweep of the original process.

## The prospective test

The [prior prediction](../17-observation/Geometry.md) specified D7 losses 64, 64, 64, 64, 32, 32 and limiting deficits 320, 15 and 32, respectively. Every entry matched. There are 806,635 ordered types and 6,083 unordered types. The latter are all distinguishable individually by their single-path laws. The rank deficits below concern mixtures.

| D | Unordered types | Single rank | Independent pair | Opposite pair | Same pair | Two labels | Triple | Earliest full depth for two labels or triples |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 4 | 196 | 180 | 195 | 192 | 188 | 196 | 196 | 9 |
| 5 | 913 | 865 | 910 | 905 | 895 | 913 | 913 | 11 |
| 6 | 3,841 | 3,713 | 3,834 | 3,825 | 3,803 | 3,841 | 3,841 | 13 |
| 7 | 6,083 | 5,763 | 6,068 | 6,051 | 6,005 | 6,083 | 6,083 | 15 |

Here “same” and “opposite” govern only the first fork. All later choices are independent and fair. The two labels can be any distinct known probabilities of choosing the same first daughter, with the same population under each label. A triple consists of three independent fair paths.

## Results and proof boundaries

* [Reduction and rank tests](Reduction.md) gives a uniform reduction from the spatial registers to two D-bit words. Two separate implementations recover isomorphic unordered graphs in D4–7. Exact sparse rational upper bounds meet modular lower bounds. The proposed single deficit (D−2)2^(D−1) remains open in general. D8 has 55,132 unordered types and rigorous deficit **lower bounds** 768, 31, 64. We have no matching D8 rank lower certificates.
* [Single paths](Single.md) proves the exact silent-mass diameter 2^(D−2)/(2^(D−2)+1) for **every D ≥ 4**. A four-state identity attains it. A test on just the first D+1 emissions proves optimality. We also get at least 2D−4 independent invisible directions in all these dimensions.
* [Pair sampling](Routing.md) proves that the six-state ambiguity of 3/16 persists in **every D ≥ 4**. Across every interior routing probability p the attainable gap is 3p/8. Exact polynomial certificates establish global optimality throughout D4–7. The global upper bound beyond D7 is open. Always choosing the same daughter gives a separate 1/2 ambiguity. The notes derive an explicit noise bound and a loss from discarding labels.
* [Verification and comparison](Evidence.md) records the independent Co-Scientist comparison, formal coverage, limitations and replay instructions. [Lean receipt](verification.log) covers 49 named roots, six inherited and 43 new. All five additional checker invocations accepted one common export.

The two kinds of memory here are distinct. A type retains a future output law. A population is identifiable only when those laws or their joint observations separate mixtures. Neither the growth rate nor the number of distinguishable types decides this. These statements concern a deterministic synthetic system. The [previous biological reanalysis](../17-observation/Observations.md) addressed a different question. No biological mechanism or literature priority follows.

## Review for Claude

Please check the moving-frame conjugacy in [Reduction.md](Reduction.md), the translation of counted words to normalized probabilities in [Single.md](Single.md), and the two polynomial minor tests in [Routing.md](Routing.md). The highest-value open problem is to derive the descending rank losses uniformly and prove that the ascending word space meets the descending limit. The two limits need separate proofs. A further test is to obtain a uniform dual bound for ordinary pairs or a larger witness in a higher dimension.
