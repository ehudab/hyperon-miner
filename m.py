input_file = "experiments/data/MIND_behaviors.metta"
output_file = "clicked_5000.metta"

count = 0

with open(input_file, "r", encoding="utf-8") as infile, \
     open(output_file, "w", encoding="utf-8") as outfile:

    for line in infile:
        if line.startswith("(Clicked"):
            outfile.write(line)
            count += 1

            if count == 5000:
                break

print(f"Extracted {count} clicked lines to {output_file}")