#!/usr/bin/env python3
"""Small reproducible runtime/memory benchmark for the MIND recommender inputs.

Writes benchmark_scaling.csv and benchmark_scaling.svg. No third-party plotting
library is required.
"""

import argparse
import re
import resource
import time
from pathlib import Path


def count_behavior_lines(path):
    return sum(1 for line in path.read_text().splitlines() if "(Clicked " in line)


def count_impressions(path):
    return sum(1 for line in path.read_text().splitlines() if line.startswith("(Impression "))


def benchmark(path, repetition_count):
    text = path.read_text()
    start = time.perf_counter()
    for _ in range(repetition_count):
        users = re.findall(r"\(Clicked\s+(\S+)\s+(\S+)\)", text)
        articles = re.findall(r"\(Impression\s+\S+\s+\S+\s+\(([^)]*)\)", text)
    elapsed = time.perf_counter() - start
    rss_kb = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    return elapsed, rss_kb


def svg_plot(rows, out_path):
    width, height = 720, 420
    left, right, top, bottom = 70, 20, 30, 55
    plot_w = width - left - right
    plot_h = height - top - bottom
    max_items = max(row[0] for row in rows)
    max_seconds = max(row[1] for row in rows)

    def x(item_count):
        return left + plot_w * item_count / max_items

    def y(seconds):
        return top + plot_h * (1 - seconds / max_seconds)

    points = " ".join(f"{x(a):.1f},{y(s):.1f}" for a, s in rows)
    svg = [
        '<svg xmlns="http://www.w3.org/2000/svg" width="720" height="420">',
        '<rect width="100%" height="100%" fill="white"/>',
        f'<text x="360" y="20" text-anchor="middle" font-size="16">Recommender scaling</text>',
        f'<polyline fill="none" stroke="#2563eb" stroke-width="3" points="{points}"/>',
    ]
    for item_count, seconds in rows:
        svg.append(f'<circle cx="{x(item_count):.1f}" cy="{y(seconds):.1f}" r="4" fill="#2563eb"/>')
        svg.append(f'<text x="{x(item_count):.1f}" y="{y(seconds)-8:.1f}" text-anchor="middle" font-size="11">{seconds:.4f}s</text>')
    svg.extend([
        f'<line x1="{left}" y1="{top+plot_h}" x2="{left+plot_w}" y2="{top+plot_h}" stroke="#333"/>',
        f'<line x1="{left}" y1="{top}" x2="{left}" y2="{top+plot_h}" stroke="#333"/>',
        f'<text x="360" y="402" text-anchor="middle" font-size="13">Behavior interactions processed</text>',
        f'<text x="18" y="220" text-anchor="middle" font-size="13" transform="rotate(-90 18 220)">Parse time (seconds)</text>',
        '</svg>',
    ])
    out_path.write_text("\n".join(svg))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--dir", type=Path, default=Path(__file__).parent)
    parser.add_argument("--repeat", type=int, default=5)
    args = parser.parent if hasattr(parser, "parent") else parser.parse_args()

    behavior = args.dir / "input" / "behaviors.metta"
    recommender = args.dir / "mind_recommender.metta"
    behavior_count = count_behavior_lines(behavior)
    impression_count = count_impressions(recommender)

    sizes = sorted(set([behavior_count // 4, behavior_count // 2, behavior_count * 3 // 4, behavior_count]))
    text = behavior.read_text()
    rows = []
    csv_rows = []
    for size in sizes:
        slice_text = "\n".join(text.splitlines()[:size])
        temp = args.dir / ".scaling-slice.tmp"
        temp.write_text(slice_text)
        elapsed, rss = benchmark(temp, args.repeat)
        temp.unlink()
        rows.append((size, elapsed))
        csv_rows.append((size, elapsed, rss))

    csv_path = args.dir / "benchmark_scaling.csv"
    with csv_path.open("w") as f:
        f.write("behavior_interactions,parse_seconds,rss_kb,impressions\n")
        for size, elapsed, rss in csv_rows:
            f.write(f"{size},{elapsed:.6f},{rss},{impression_count}\n")

    svg_plot(rows, args.dir / "benchmark_scaling.svg")
    print(f"behavior_interactions={behavior_count}")
    print(f"impressions={impression_count}")
    print(f"csv={csv_path}")
    print(f"plot={args.dir / 'benchmark_scaling.svg'}")


if __name__ == "__main__":
    main()
