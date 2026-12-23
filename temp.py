# input_file = "experiments/data/MIND_behaviors.metta"
# output_file = "clicked_25000.metta"

# count = 0

# with open(input_file, "r", encoding="utf-8") as infile, \
#      open(output_file, "w", encoding="utf-8") as outfile:

#     for line in infile:
#         if line.startswith("(Clicked"):
#             outfile.write(line)
#             count += 1

#             if count == 25000:
#                 break

# print(f"Extracted {count} clicked lines to {output_file}")

import re
from collections import defaultdict

ids = ['N39255', 'N51248', 'N48368', 'N39864', 'N58551', 'N19548', 'N12802', 'N53492', 'N30806', 'N20518', 'N29680', 'N22431', 'N64737', 'N16295', 'N18872', 'N44480', 'N12972', 'N25255', 'N62028', 'N30228', 'N44960', 'N46768', 'N41824', 'N34002', 'N24911', 'N19015', 'N57728', 'N63709', 'N26191', 'N57350', 'N17861', 'N1288', 'N42211', 'N48156', 'N4647', 'N27260', 'N5018', 'N37865', 'N31305', 'N16812', 'N17021', 'N45535', 'N14915', 'N61400', 'N7988', 'N23912', 'N34407', 'N11175', 'N61081', 'N64324', 'N23288', 'N37286', 'N3593', 'N62706', 'N34678', 'N17316', 'N25236', 'N716', 'N27253', 'N61309', 'N57133', 'N55240', 'N59638', 'N56330', 'N3106', 'N10664', 'N11509', 'N21615', 'N3019', 'N54008', 'N8689', 'N63288', 'N23925', 'N17243', 'N2935', 'N46633', 'N21132', 'N49676', 'N18620', 'N8748', 'N35943', 'N32391', 'N63074', 'N42506', 'N24327', 'N54551', 'N46799', 'N29407', 'N59300', 'N7128', 'N48284', 'N52403', 'N5065', 'N47365', 'N38398', 'N58073', 'N33296', 'N8864', 'N54650', 'N46264']

file1 = "experiments/data/clicked_100000.metta"        # change these
file2 = "temp_03.metta"

NUM = r'[-+]?\d*\.?\d+(?:[eE][-+]?\d+)?'
LINE = re.compile(
    rf'\(recommendation-score \(\(\w+ (N\d+)\) -> \(\w+ (N\d+)\)\) ({NUM}) ({NUM})\)'
)

# file 1: which IDs exist
with open(file1) as f:
    t1 = set(re.findall(r'\bN\d+\b', f.read()))

# file 2: scores per target article -> [(source, conf, jac), ...]
scores = defaultdict(list)
with open(file2) as f:
    for line in f:
        m = LINE.search(line)
        if m:
            src, tgt, a, b = m.groups()
            scores[tgt].append((src, float(a), float(b)))

ranked = list(dict.fromkeys(ids))
in1  = [(r, i) for r, i in enumerate(ranked, 1) if i in t1]
both = [(r, i) for r, i in in1 if i in scores]

print(f"{len(in1)} of {len(ranked)} found in file 1")
print(f"{len(both)} of those recommended in file 2\n")

print(f"{'rank':<6}{'id':<10}{'links':<7}{'max_s1':<12}{'max_s2':<12}{'sum_s1':<12}best source")
for r, i in both:
    rows = scores[i]
    best = max(rows, key=lambda x: x[1])
    print(f"#{r:<5}{i:<10}{len(rows):<7}"
          f"{max(x[1] for x in rows):<12.6f}{max(x[2] for x in rows):<12.6f}"
          f"{sum(x[1] for x in rows):<12.6f}{best[0]}")

# In file 1 but never recommended as a target in file 2
missing = [(r, i) for r, i in in1 if i not in scores]
print("\nNot recommended in file 2 (rank -> id):", [(r, i) for r, i in missing])