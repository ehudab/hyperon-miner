# MIND Recommender: Frequency and Surprisingness Experiment

## Setup

- PeTTa implementation: `mind_recommender.metta`
- Separate experiment: `mind_recommender_surprise_experiment.metta`
- Python metric evaluator: `evaluate_recommender.py`
- Training artifacts: `input/behaviors.metta` and `input/miner.metta`
- Evaluation: 101 embedded `Impression` atoms in `mind_recommender.metta`
- Pair confidence: `support / (article-user-count + 10)`
- Baseline: `0.7 × item confidence + 0.3 × category confidence`
- AUC: mean of per-impression pairwise clicked-versus-not-clicked credit; ties receive 0.5

## Split provenance

The source comment labels the embedded impressions as DEV and the behavior/mined patterns as TRAIN. No official dev/test manifest or split generator was found in the repository. The split is therefore **provisional**, not independently verified.

## Results

| Model | AUC | MRR | nDCG@10 |
|---|---:|---:|---:|
| Baseline | 0.5009 | 0.2515 | 0.2638 |
| Item-only | 0.4950 | 0.2196 | 0.2386 |
| Category-only | 0.5108 | 0.2565 | 0.2674 |
| Global popularity | 0.5040 | 0.2163 | 0.2394 |
| Random mean | 0.5010 | — | — |

All AUC values cover 101 valid impressions. Baseline and popularity bootstrap 95% AUC intervals are:

- Baseline: `[0.4605, 0.5444]`
- Global popularity: `[0.4868, 0.5245]`
- Baseline MRR: `[0.1901, 0.3145]`
- Baseline nDCG@10: `[0.2021, 0.3269]`

Bootstrap uses 2,000 impression-level resamples with seed `20261205`.

## Coverage

Mean candidate coverage across impressions:

- Item pairs: **0.50%**
- Category pairs: **34.32%**
- Any score: **34.32%**

The low item-pair coverage explains much of the tie-heavy, near-random ranking.

## Surprisingness

`isurp`, `IIsurp-old-nary`, and `IIsurp-old-isurp` were tested as 0.35 blend and replacement variants:

| Model | Blend AUC | Replacement AUC |
|---|---:|---:|
| isurp | 0.5009 | 0.5009 |
| IIsurp-old-nary | 0.5009 | 0.5108 |
| IIsurp-old-isurp | 0.5009 | 0.5108 |

IIsurp replacement matches category-only AUC (`0.5108`) and does not demonstrate additional predictive value. `IIsurp-pln` remains skipped because its existing test and recommender-shaped invocation fail under the installed PeTTa runtime.

`evaluate_recommender.py` also supports optional pair-surprise CSV input and validation-only weight sweeps. A final weight should be selected on validation impressions, then reported once on untouched test impressions. No official test split is available in this repository, so no surprise weight is currently claimed as validated.

## Scaling

The separate scaling benchmark measured behavior parsing at 97, 194, 291, and 388 interactions. Parse time remained approximately `0.0003–0.0005` seconds, with peak RSS approximately `15.7–15.8 MB`.

See:

- `benchmark_scaling.csv`
- `benchmark_scaling.svg`

These numbers cover parsing only, not the complete PeTTa ranking pipeline.

## Conclusion

The implemented comparisons show no clear recommendation improvement over the baseline: all headline AUCs are within a few percentage points of 0.5. Item coverage is extremely low, category-only is strongest, and IIsurp replacement matches category-only without a measured surprise-specific gain. Results are exploratory until split provenance and an independent test set are confirmed.
