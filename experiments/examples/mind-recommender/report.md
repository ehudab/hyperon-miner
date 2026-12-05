# A Frequency-Based News Recommender in MeTTa on MIND

## 1. Summary

We implement a frequency-based news recommender in MeTTa/PeTTa on the MIND dataset. Article-to-article association scores are computed from user click behavior (mined with the Hyperon pattern miner), lifted to category-level scores, and combined to rank the candidate articles of an impression. On a small evaluation of 101 dev impressions the recommender obtained **AUC = 0.501**, which is indistinguishable from random ranking. We also found that memory use becomes a bottleneck on larger datasets. This report documents the method, the result, and the diagnostics needed before drawing any conclusion about the approach.

## 2. Method

**Data.** Click behavior from MIND ** the 1k subset**. Counts and patterns are built from the *training* behaviors only. Evaluation uses *dev* impressions, each with a user history and a list of candidates labeled clicked / not clicked.

**Mining.** The Hyperon pattern miner finds pairs of articles clicked by the same user above a minimum support **2**.

**Directed confidence.** For each surviving pair (A, B), with `c(A)` = number of users who clicked A and `s` = number who clicked both:

- `conf(A → B) = s / (c(A) + λ)`, with smoothing λ = 10
- `conf(B → A) = s / (c(B) + λ)`
- Jaccard `s / (c(A) + c(B) − s)` is stored with the pair but not used in ranking.

Self-pairs (A → A) are dropped.

**Category score.** Each article-pair confidence is mapped to the pair of categories of the two articles. Scores that share the same (category → category) pair are averaged. Because this is derived from the surviving article pairs, a category pair exists only if at least one article pair between those categories survived mining.

**Scoring a candidate.** For one history article `h` and candidate `c`:

```
pair(h, c) = 0.7 · conf(h → c) + 0.3 · catscore(cat(h) → cat(c))
```

A missing article pair or category pair contributes 0 (an unknown category also scores 0). The candidate score is the mean of `pair(h, c)` over the user's history, with repeated history articles counted each time. An empty history gives every candidate a score of 0.

**Metric.** AUC per impression: the share of (clicked, not-clicked) candidate pairs where the clicked one scores higher, with ties counting 0.5. Impressions with no clicked or no not-clicked candidates are dropped (AUC is undefined), and the mean is taken over the remaining impressions.

## 3. Results

| Setting | Impressions | AUC |
|---|---|---|
| Full pipeline (0.7 item + 0.3 category, λ = 10) | 101 | **0.5009** |

Run output: `(EVAL-RESULT (AUC 0.5009226940710074) (valid-impressions 101) (total-impressions 101))`

## 3.1 Surprisingness comparison

A separate PeTTa experiment is provided in `mind_recommender_surprise_experiment.metta`; it leaves the original recommender and its baseline pipeline unchanged.

### 3.1.1 Calculation

The experiment uses the same training behavior data, the same 101 embedded impressions, the same candidate lists, and the same per-impression AUC evaluator as the frequency-based recommender.

For each pair of a history article $h$ and candidate article $c$, a training-only conjunctive pattern is constructed:

```
(, (Clicked $user h) (Clicked $user c))
```

The following scores are evaluated:

- **isurp**: the normalized independent-surprisingness result.
- **IIsurp-old-nary**: the n-ary interval implementation.
- **IIsurp-old-isurp**: the n-ary interval implementation whose partition estimates use `isurp`.
- **IIsurp-pln**: excluded because the existing IIsurp-JSD test and its recommender invocation fail under the installed PeTTa runtime.

Two ranking interventions are tested:

- **Blend**: `0.65 × existing-pair-score + 0.35 × surprise-score`.
- **Replace**: replace the article-confidence component with the surprise score, while retaining `0.3 × category-score`.

The candidate score is still the mean of the resulting history-candidate pair scores. Candidate lists and AUC calculation are unchanged: for every clicked/not-clicked candidate pair, the clicked candidate receives credit 1 when it is scored higher, 0.5 for a tie, and 0 otherwise. An impression contributes only when it has at least one clicked and one non-clicked candidate. The reported AUC is the mean over all 101 valid impressions.

The controls are:

- **Baseline**: the original `0.7 × item-confidence + 0.3 × category-score` pipeline.
- **Item-only**: item confidence without the category score.
- **Category-only**: category score without item confidence.

### 3.1.2 Observed results

| Setting | Ranking mode | Valid impressions | AUC |
|---|---|---:|---:|
| Baseline | 0.7 item + 0.3 category | 101 | **0.5009226941** |
| Item-only | Item confidence | 101 | **0.4950495050** |
| Category-only | Category score | 101 | **0.5108236842** |
| isurp | Blend | 101 | **0.5009226941** |
| isurp | Replace item confidence | 101 | **0.5009226941** |
| IIsurp-old-nary | Blend | 101 | **0.5009226941** |
| IIsurp-old-nary | Replace item confidence | 101 | **0.5108236842** |
| IIsurp-old-isurp | Blend | 101 | **0.5009226941** |
| IIsurp-old-isurp | Replace item confidence | 101 | **0.5108236842** |

The n-ary IIsurp replacement variants improved AUC by approximately `0.0099` over the baseline, from `0.5009` to `0.5108`. However, category-only scoring obtained the same `0.5108`, so the current result does not prove that IIsurp adds predictive value beyond category affinity. The blend mode did not improve over the baseline in this run.

A full bootstrap confidence interval has not yet been computed, and the 101-impression split has not been confirmed as independent or separately reserved. Therefore, the `0.0099` difference is descriptive and exploratory rather than a demonstrated statistically significant improvement.

**Interpretation.** An AUC of 0.50 means the scores carry no usable ranking signal on this evaluation. With 101 impressions the estimate is also noisy: if per-impression AUC has a standard deviation of roughly 0.3 (an assumption, to be measured), the standard error is about 0.03, so the result is within noise of random. We therefore do not claim that the method works or that it fails in general, only that this run shows no evidence of signal.

**Likely explanations to test (not yet verified):**

1. **Low coverage.** Most candidates have no article pair with any history article. Their scores tie at 0, ties count 0.5, and AUC drifts toward 0.5. With a small training slice this is the most likely cause.
2. **The category score is weak.** It is averaged over surviving article pairs and is capped at 0.3 of the blend, so it only separates candidates that lack item evidence.
3. **A pipeline problem.** A bug would also produce 0.5. This needs to be ruled out before anything else.

**Diagnostics still needed before a final report:**

- Report **coverage**: the fraction of candidates with a non-zero item score, and with any non-zero score.
- Add random and global-popularity baselines on the same impressions.
- Sanity check on a few *training* impressions, where the counts include the clicks being scored. AUC should be clearly above 0.5; if it is not, there is a pipeline bug.
- Add MRR and nDCG@5/10 and a bootstrap confidence interval over impressions.
- Confirm the split and repeat on more impressions and a larger training slice.

## 4. Scalability: memory

On larger datasets the pipeline hits a memory bottleneck. 

## 5. Limitations

- One small exploratory evaluation (101 impressions) with no bootstrap interval or independently confirmed test split.
- No content or semantic signal, only co-click frequency and category affinity.
- Missing evidence is scored as 0, so "never seen together" and "seen to be unrelated" are not distinguished.
- The category score exists only where article pairs survived mining.
- No recency weighting of the history.

## 6. Next steps

1. Add random and global-popularity baselines and confirm split provenance.
2. Compare surprise features with stronger blend weights selected only on validation data.
3. Add coverage, MRR, nDCG@5/10, and bootstrap confidence intervals.
4. Add the memory measurements and one scaling plot.
