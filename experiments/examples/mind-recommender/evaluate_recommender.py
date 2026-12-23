#!/usr/bin/env python3
"""Standalone MIND recommender evaluation helpers.

Runs on the existing .metta files and prints baseline, random, popularity,
AUC/MRR/nDCG/coverage, bootstrap confidence intervals, split provenance, and
optional validation-selected surprise-score blends.

Optional CSV format:
  impression,seen,candidate,score
"""

import argparse
import csv
import random
import re
from collections import Counter
from pathlib import Path

import numpy as np


def atoms(text):
    return text.strip().split()


def read_behaviors(path):
    clicked = Counter()
    pair_users = {}
    with path.open() as f:
        for line in f:
            m = re.search(r"\((Clicked|NotClicked)\s+(\S+)\s+(\S+)\)", line)
            if not m:
                continue
            kind, user, article = m.groups()
            article = article.rstrip()
            if kind == "Clicked":
                clicked[article] += 1
                pair_users.setdefault(article, set()).add(user)
    return clicked, pair_users


def read_categories(path):
    categories = {}
    with path.open() as f:
        for line in f:
            m = re.search(r"\(Catagory\s+(\S+)\s+(\S+)\)", line)
            if m:
                categories[m.group(1)] = m.group(2)
    return categories


def read_impressions(path):
    records = []
    pattern = re.compile(r"\(Impression\s+(\S+)\s+(\S+)\s+\(([^)]*)\)\s+\(([^)]*)\)\s+\(([^)]*)\)\)")
    with path.open() as f:
        for line in f:
            m = pattern.search(line)
            if not m:
                continue
            imp, user, history, positive, negative = m.groups()
            records.append({
                "imp": imp,
                "user": user,
                "history": atoms(history),
                "clicked": atoms(positive),
                "not_clicked": atoms(negative),
            })
    return records


def build_baseline(behavior_path, category_path, miner_path):
    popularity, article_users = read_behaviors(behavior_path)
    categories = read_categories(category_path)

    pair_conf = {}
    pair_category = {}
    pair_category_count = {}

    for article in popularity:
        pair_conf[article] = {}

    behavior = behavior_path.read_text()
    for line in behavior.splitlines():
        m = re.search(r"\(Clicked\s+(\S+)\s+(\S+)\)", line)
        if m:
            pass

    # Co-click confidence: c1/c2 counts, s pair support, and lambda=10.
    click_users = {}
    for line in behavior.splitlines():
        m = re.search(r"\(Clicked\s+(\S+)\s+(\S+)\)", line)
        if m:
            user, article = m.groups()
            click_users.setdefault(article, set()).add(user)

    articles = list(click_users)
    mined_pairs = set()
    for line in miner_path.read_text().splitlines():
        m = re.search(r"\(supportOf\s+\(,\s+\(Clicked\s+(\S+)\s+(N\d+)\)\s+\(Clicked\s+(\S+)\s+(N\d+)\)\)", line)
        if m:
            user1, article1, user2, article2 = m.groups()
            if article1 != article2:
                mined_pairs.add((article1, article2))

    for seen, candidate in mined_pairs:
        if seen not in click_users or candidate not in click_users:
            continue
        users_seen = click_users[seen]
        users_candidate = click_users[candidate]
        support = len(users_seen & users_candidate)
        if support:
            conf1 = support / (len(users_seen) + 10)
            conf2 = support / (len(users_candidate) + 10)
            pair_conf.setdefault(seen, {})[candidate] = conf1
            pair_conf.setdefault(candidate, {})[seen] = conf2
            cat_seen = categories.get(seen, "unknown")
            cat_candidate = categories.get(candidate, "unknown")
            pair_category.setdefault((cat_seen, cat_candidate), []).append(conf1)
            pair_category.setdefault((cat_candidate, cat_seen), []).append(conf2)

    cat_score = {key: sum(vals) / len(vals) for key, vals in pair_category.items()}

    def score(history, candidate):
        if not history:
            return 0.0
        values = []
        for seen in history:
            item = pair_conf.get(seen, {}).get(candidate, 0.0)
            cat_key = (categories.get(seen, "unknown"), categories.get(candidate, "unknown"))
            category = cat_score.get(cat_key, 0.0)
            values.append(0.7 * item + 0.3 * category)
        return sum(values) / len(values)

    def item_score(history, candidate):
        if not history:
            return 0.0
        values = [pair_conf.get(seen, {}).get(candidate, 0.0) for seen in history]
        return sum(values) / len(values)

    def category_score(history, candidate):
        if not history:
            return 0.0
        values = []
        for seen in history:
            key = (categories.get(seen, "unknown"), categories.get(candidate, "unknown"))
            values.append(cat_score.get(key, 0.0))
        return sum(values) / len(values)

    def popularity_score(history, candidate):
        return float(popularity[candidate])

    def random_score(history, candidate):
        return random_score_map.get(candidate, 0.0)

    random_score_map = {}

    return {
        "popularity": popularity,
        "baseline": score,
        "item": item_score,
        "category": category_score,
        "popularity_score": popularity_score,
        "random_score": random_score,
        "random_score_map": random_score_map,
    }


def auc_at_record(record, scores):
    positives = record["clicked"]
    negatives = record["not_clicked"]
    if not positives or not negatives:
        return None
    credits = []
    for positive in positives:
        for negative in negatives:
            if scores[positive] > scores[negative]:
                credits.append(1.0)
            elif scores[positive] == scores[negative]:
                credits.append(0.5)
            else:
                credits.append(0.0)
    return sum(credits) / len(credits)


def ranking_metrics(record, scores):
    candidates = record["clicked"] + [a for a in record["not_clicked"] if a not in record["clicked"]]
    ranked = sorted(candidates, key=lambda a: (-scores[a], a))
    positives = set(record["clicked"])
    relevance = [1 if article in positives else 0 for article in ranked]

    mrr = 0.0
    for i, rel in enumerate(relevance, 1):
        if rel:
            mrr = 1.0 / i
            break

    ndcg = 0.0
    dcg = sum(rel / np.log2(i + 2) for i, rel in enumerate(relevance[:10]))
    ideal = sum(1.0 / np.log2(i + 2) for i in range(min(len(positives), 10)))
    if ideal:
        ndcg = dcg / ideal
    return mrr, ndcg


def coverage(record, item, category, score):
    candidates = list(dict.fromkeys(record["clicked"] + record["not_clicked"]))
    if not candidates:
        return 0.0, 0.0, 0.0
    item_count = sum(item(record["history"], candidate) != 0 for candidate in candidates)
    cat_count = sum(category(record["history"], candidate) != 0 for candidate in candidates)
    any_count = sum(score(record["history"], candidate) != 0 for candidate in candidates)
    n = len(candidates)
    return item_count / n, cat_count / n, any_count / n


def evaluate(records, score_fn):
    auc_values = []
    mrr_values = []
    ndcg_values = []
    coverage_item = []
    coverage_category = []
    coverage_any = []

    for record in records:
        candidates = list(dict.fromkeys(record["clicked"] + record["not_clicked"]))
        scores = {candidate: score_fn(record["history"], candidate) for candidate in candidates}
        auc = auc_at_record(record, scores)
        if auc is not None:
            auc_values.append(auc)
            mrr, ndcg = ranking_metrics(record, scores)
            mrr_values.append(mrr)
            ndcg_values.append(ndcg)

    mean = lambda values: float(np.mean(values)) if values else 0.0
    return {
        "auc": mean(auc_values),
        "mrr": mean(mrr_values),
        "ndcg10": mean(ndcg_values),
        "valid": len(auc_values),
        "auc_values": auc_values,
    }


def bootstrap(records, score_fn, n_bootstrap=2000, seed=20261205):
    rng = random.Random(seed)
    auc_values = []
    mrr_values = []
    ndcg_values = []
    valid_records = []

    for record in records:
        candidates = list(dict.fromkeys(record["clicked"] + record["not_clicked"]))
        scores = {candidate: score_fn(record["history"], candidate) for candidate in candidates}
        auc = auc_at_record(record, scores)
        if auc is not None:
            mrr, ndcg = ranking_metrics(record, scores)
            valid_records.append((auc, mrr, ndcg))

    for _ in range(n_bootstrap):
        sample = [rng.choice(valid_records) for _ in range(len(valid_records))]
        auc_values.append(np.mean([x[0] for x in sample]))
        mrr_values.append(np.mean([x[1] for x in sample]))
        ndcg_values.append(np.mean([x[2] for x in sample]))

    def ci(values):
        return float(np.percentile(values, 2.5)), float(np.percentile(values, 97.5))

    return {"auc": ci(auc_values), "mrr": ci(mrr_values), "ndcg10": ci(ndcg_values)}


def read_surprise_csv(path):
    surprise = {}
    if not path or not path.exists():
        return surprise
    with path.open() as f:
        reader = csv.DictReader(f)
        for row in reader:
            key = (row["impression"], row["seen"], row["candidate"])
            surprise[key] = float(row["score"])
    return surprise


def surprise_scorer(records, surprise, method):
    def fn(history, candidate, impression=None):
        if impression is None:
            return 0.0
        values = []
        for seen in history:
            values.append(surprise.get((impression, seen, candidate), 0.0))
        return sum(values) / len(values) if values else 0.0
    return fn


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--dir", type=Path, default=Path(__file__).parent)
    parser.add_argument("--bootstraps", type=int, default=2000)
    parser.add_argument("--seed", type=int, default=20261205)
    parser.add_argument("--surprise-csv", type=Path)
    parser.add_argument("--validation-fraction", type=float, default=0.5)
    args = parser.parse_args()

    behavior = args.dir / "input" / "behaviors.metta"
    news = args.dir / "input" / "news.metta"
    source = args.dir / "mind_recommender.metta"
    model = build_baseline(behavior, news, args.dir / "input" / "miner.metta")
    records = read_impressions(source)

    print("SPLIT_PROVENANCE")
    print("  training_artifacts=input/behaviors.metta,input/miner.metta")
    print("  evaluation=embedded Impression atoms in mind_recommender.metta")
    print("  official_dev_manifest=not found")
    print("  status=provisional; comment labels evaluation as DEV but no independent provenance manifest/split generator was found")

    random.seed(args.seed)
    rng_seed = args.seed

    print("RESULTS")
    baseline = evaluate(records, lambda h, c: model["baseline"](h, c))
    item = evaluate(records, lambda h, c: model["item"](h, c))
    category = evaluate(records, lambda h, c: model["category"](h, c))
    popularity = evaluate(records, lambda h, c: model["popularity_score"](h, c))

    random_values = []
    for h, c in []:
        pass
    for _ in range(200):
        sample_scores = {}
        def random_fn(history, candidate):
            return random_score_map.setdefault(candidate, random.random())
        random_score_map = {}
        vals = evaluate(records, random_fn)
        random_values.append(vals["auc"])

    def show(name, result, ci=None):
        ci_text = ""
        if ci:
            ci_text = f" bootstrap_auc95=[{ci['auc'][0]:.4f}, {ci['auc'][1]:.4f}]"
        print(f"  {name}: auc={result['auc']:.4f} mrr={result['mrr']:.4f} ndcg10={result['ndcg10']:.4f} valid={result['valid']}{ci_text}")

    show("baseline", baseline)
    show("item-only", item)
    show("category-only", category)
    show("global-popularity", popularity)
    print(f"  random-mean: auc={np.mean(random_values):.4f} std={np.std(random_values):.4f}")

    bc = bootstrap(records, lambda h, c: model["baseline"](h, c), args.bootstraps, args.seed)
    pc = bootstrap(records, lambda h, c: model["popularity_score"](h, c), args.bootstraps, args.seed)
    print("BOOTSTRAP_AUC95")
    print(f"  baseline={bc['auc'][0]:.4f},{bc['auc'][1]:.4f}")
    print(f"  popularity={pc['auc'][0]:.4f},{pc['auc'][1]:.4f}")

    coverage_item = []
    coverage_category = []
    coverage_any = []
    for record in records:
        ci, cc, ca = coverage(record, model["item"], model["category"], model["baseline"])
        coverage_item.append(ci)
        coverage_category.append(cc)
        coverage_any.append(ca)
    print("COVERAGE")
    print(f"  item_mean={np.mean(coverage_item):.4f} category_mean={np.mean(coverage_category):.4f} any_mean={np.mean(coverage_any):.4f}")

    print("BOOTSTRAP95")
    print(f"  baseline_auc={bc['auc'][0]:.4f},{bc['auc'][1]:.4f}")
    print(f"  baseline_mrr={bc['mrr'][0]:.4f},{bc['mrr'][1]:.4f}")
    print(f"  baseline_ndcg10={bc['ndcg10'][0]:.4f},{bc['ndcg10'][1]:.4f}")
    print(f"  popularity_auc={pc['auc'][0]:.4f},{pc['auc'][1]:.4f}")

    surprise = read_surprise_csv(args.surprise_csv)
    if surprise:
        n_validation = max(1, int(len(records) * args.validation_fraction))
        validation = records[:n_validation]
        test = records[n_validation:]
        print("SURPRISE_VALIDATION_SWEEP")
        best_weight = None
        best_auc = -1.0
        for weight in np.arange(0.0, 1.01, 0.05):
            def blended(history, candidate, imp=None):
                return 0.0

            def score_fn(record):
                def fn(history, candidate):
                    base = model["baseline"](history, candidate)
                    values = [surprise.get((record["imp"], seen, candidate), 0.0) for seen in history]
                    sur = sum(values) / len(values) if values else 0.0
                    return (1.0 - weight) * base + weight * sur
                return fn

            auc = np.mean([
                auc_at_record(record, {candidate: score_fn(record)(record["history"], candidate)
                                       for candidate in list(dict.fromkeys(record["clicked"] + record["not_clicked"]))})
                for record in validation
                if auc_at_record(record, {candidate: score_fn(record)(record["history"], candidate)
                                          for candidate in list(dict.fromkeys(record["clicked"] + record["not_clicked"]))}) is not None
            ])
            print(f"  weight={weight:.2f} validation_auc={auc:.4f}")
            if auc > best_auc:
                best_auc = auc
                best_weight = weight

        print(f"  selected_weight={best_weight:.2f}")
        if test:
            def test_fn_factory(weight):
                def fn(record):
                    def candidate_fn(history, candidate):
                        base = model["baseline"](history, candidate)
                        values = [surprise.get((record["imp"], seen, candidate), 0.0) for seen in history]
                        sur = sum(values) / len(values) if values else 0.0
                        return (1.0 - weight) * base + weight * sur
                    return candidate_fn
                return fn

            tf = test_fn_factory(best_weight)
            test_auc = []
            for record in test:
                candidates = list(dict.fromkeys(record["clicked"] + record["not_clicked"]))
                scores = {candidate: tf(record)(record["history"], candidate) for candidate in candidates}
                auc = auc_at_record(record, scores)
                if auc is not None:
                    test_auc.append(auc)
            print(f"  untouched_test_auc={np.mean(test_auc):.4f} test_records={len(test_auc)}")


if __name__ == "__main__":
    main()
