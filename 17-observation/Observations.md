# What additional relatives predict

**Result.** A sister's completed cycle length adds substantial information about the target's completed cycle length in every replicate. An aunt adds little after the sister. The smaller estimated cousin gain is sensitive to how the uncertainty is calculated. These are retrospective predictions in published observations. They provide no test of conditional independence and no evidence for a specific number of hidden states.

## Sources and inclusion

[Kuchen, Becker, Claudino and Höfer, eLife 9:e51002 (2020)](https://doi.org/10.7554/eLife.51002), [source data and figure descriptions](https://elifesciences.org/articles/51002/figures). The authors report cell-cycle correlations. The following prediction errors and intervals are our own analyses. No raw workbook is committed. The scripts fetch both public v2 files and verify their full SHA-256 digests in observations.log and other.log.

* [Figure 1, source data 2](https://cdn.elifesciences.org/articles/51002/elife-51002-fig1-data2-v2.xlsx) has 2,602 sibling-pair rows across rep1, rep2 and rep3.
* [Figure 4, source data 1](https://cdn.elifesciences.org/articles/51002/elife-51002-fig4-data1-v2.xlsx) has 2,076 rows across –myc1, –myc2, rap1 and rap2. These are related datasets in the same study. They do not establish generalization to other laboratories, organisms or tissues.

Use the published last-generation cutoffs 7,6,5 and 5,5,5,5 respectively. This follows the reported truncations without claiming exact replication of every exclusion or the paper's rank correlations. Start at generation four so mother and grandmother can both be observed. Within a replicate and lineage, join mother to her sister and validate the mother and grandmother IDs and recorded times. Require both sister cycles, mother, grandmother and aunt. Each pair enters twice with the two targets exchanged. Count deaths and losses separately by generation. Never impute time to death or loss as a cycle. The availability of relatives selects more completely observed families. Late censoring, shared exposures and informative loss can still bias results.

## Matched validation

Fit ordinary least squares for log duration. Every comparison holds out a complete lineage ID within a replicate, on identical eligible rows for each model in that comparison. The base includes generation, birth time, replicate indicators and birth coordinates where present (Figure 1 only). Sequentially add log mother and grandmother, log sister, log aunt, then the three two-way interactions between log mother, sister and aunt. For a separate subset requiring both first cousins through that aunt, insert their mean log duration after the aunt and before interactions. This is conditional reconstruction since the sister or cousins may divide after the target. It cannot be used as a birth-time forecast.

Report 100 times one minus the held-out squared-error ratio to the preceding model, pooling targets. Negative values mean worse prediction. Ranges are exploratory 95% percentile intervals from 2,000 stratified whole-lineage bootstrap resamples with full refits. All copies of the validation lineage are removed from each training set. refit.py uses per-family cross-products, checks original errors against direct least squares and holds replicate counts fixed. These are conditional on the observed experiments, with few families in some strata. No adjustment for multiple exploratory comparisons is made.

| Dataset | Targets / families | Mother + grandmother | Sister | Aunt | Interactions |
|---|---:|---:|---:|---:|---:|
| Figure 1 | 1,008 / 46 | 4.58% [−5.86, 19.17] | 43.23% [27.70, 56.76] | −0.07% [−0.64, 0.19] | 1.94% [−4.13, 8.10] |
| Figure 4 | 812 / 72 | 18.62% [10.88, 27.76] | 32.69% [22.99, 43.90] | −0.10% [−0.60, 0.27] | −0.91% [−3.89, 0.19] |

Sister gains by replicate were 53.6%, 15.7%, 33.5%, 27.2%, 38.2%, 39.3% and 25.9%. With equal weight per lineage, pooled sister gains fell to 30.0% and 30.5%. A uniform cutoff of five generations in Figure 1 retained a 34.8% sister gain and reversed the interaction estimate to −2.2%. Holding out each entire original replicate and dropping the replicate indicators gave a 48.4% pooled sister gain across just three splits.

On the cousin subset, 824 targets in 41 Figure 1 families gave a further 4.17% gain [−0.24, 9.74]. Among 648 targets in 56 Figure 4 families it was 1.53% [−1.10, 5.61]. The simpler fixed-prediction bootstrap for Figure 1 gave [1.10, 7.44], excluding zero. That method misses model refitting uncertainty. We retain the negative sensitivity result and use the wider refit intervals. Shared environment, inherited latent factors and observation-window selection remain plausible explanations. None is identified by these regressions.
