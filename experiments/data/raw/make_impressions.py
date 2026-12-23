#!/usr/bin/env python3
"""Convert a MIND behaviors.tsv into Impression atoms for the MeTTa evaluator.

Input line (tab separated):
    <impression-id> <user> <time> <history: N1 N2 ...> <candidates: N5-1 N9-0 ...>

Output line:
    (Impression imp<id> <user> (<history>) (<clicked>) (<not-clicked>))

Usage:
    python make_impressions.py dev/behaviors.tsv -o impressions.metta
    python make_impressions.py dev/behaviors.tsv -o impressions_1k.metta --limit 1000 --seed 42
    python make_impressions.py dev/behaviors.tsv --max-history 50      # prints to stdout

Standard library only.
"""
import argparse
import random
import sys


def parse_line(line):
    """Return (impression_id, user, history, clicked, not_clicked) or None if malformed."""
    parts = line.rstrip("\n").split("\t")
    if len(parts) != 5:
        return None
    imp_id, user, _time, history, candidates = parts

    clicked, not_clicked = [], []
    for token in candidates.split():
        news_id, sep, label = token.rpartition("-")   # news ids contain no '-'
        if not sep or label not in ("0", "1"):
            return None                               # e.g. unlabeled test file
        (clicked if label == "1" else not_clicked).append(news_id)

    return imp_id, user, history.split(), clicked, not_clicked


def fmt_list(items):
    return "(" + " ".join(items) + ")"


def to_atom(imp_id, user, history, clicked, not_clicked):
    return "(Impression imp{} {} {} {} {})".format(
        imp_id, user, fmt_list(history), fmt_list(clicked), fmt_list(not_clicked)
    )


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawTextHelpFormatter)
    ap.add_argument("tsv", help="path to MIND behaviors.tsv (use the DEV split for evaluation)")
    ap.add_argument("-o", "--output", help="output .metta file (default: stdout)")
    ap.add_argument("--limit", type=int, help="keep at most N impressions")
    ap.add_argument("--seed", type=int,
                    help="shuffle with this seed before applying --limit (default: keep file order)")
    ap.add_argument("--max-history", type=int,
                    help="keep only the most recent N history articles (history is chronological)")
    ap.add_argument("--keep-degenerate", action="store_true",
                    help="keep impressions with no clicked or no not-clicked candidate "
                         "(AUC is undefined for them; dropped by default)")
    args = ap.parse_args()

    total = malformed = degenerate = 0
    kept = []
    with open(args.tsv, encoding="utf-8") as f:
        for line in f:
            if not line.strip():
                continue
            total += 1
            row = parse_line(line)
            if row is None:
                malformed += 1
                continue
            imp_id, user, history, clicked, not_clicked = row
            if not args.keep_degenerate and (not clicked or not not_clicked):
                degenerate += 1
                continue
            if args.max_history is not None:
                history = history[-args.max_history:] if args.max_history > 0 else []
            kept.append((imp_id, user, history, clicked, not_clicked))

    if args.seed is not None:
        random.Random(args.seed).shuffle(kept)
    if args.limit is not None:
        kept = kept[: args.limit]

    out = open(args.output, "w", encoding="utf-8") if args.output else sys.stdout
    try:
        for row in kept:
            out.write(to_atom(*row) + "\n")
    finally:
        if args.output:
            out.close()

    print(
        "read {} lines | malformed {} | degenerate (dropped) {} | written {}".format(
            total, malformed, 0 if args.keep_degenerate else degenerate, len(kept)
        ),
        file=sys.stderr,
    )


if __name__ == "__main__":
    main()