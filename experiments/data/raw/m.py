import csv

news_file = "news.tsv"
behavior_file = "behaviors.tsv"
output_file = "behavior.metta"

# Step 1: Read news.tsv and map news_id to its Category and Subcategory
news_meta = {}
with open(news_file, "r", encoding="utf-8", newline="") as infile:
    reader = csv.reader(infile, delimiter="\t")
    for row in reader:
        if len(row) < 3:
            continue
        
        news_id = row[0]
        category = row[1]
        subcategory = row[2]
        news_meta[news_id] = {"category": category, "subcategory": subcategory}

# Step 2: Read behavior.tsv, check clicks, and output the desired format
with open(behavior_file, "r", encoding="utf-8", newline="") as infile, \
     open(output_file, "w", encoding="utf-8") as outfile:

    reader = csv.reader(infile, delimiter="\t")

    for row in reader:
        if len(row) < 5:
            continue
            
        user_id = row[1]
        impressions = row[4] # The 5th column contains the impressions string
        
        # Split the string by spaces to get individual "NewsID-ClickStatus"
        for impression in impressions.split():
            # Safely split by the last hyphen (e.g., N55689-1 -> ['N55689', '1'])
            news_id, click_status = impression.rsplit("-", 1)
            
            # Map "1" to "Clicked" and "0" to "NotClicked"
            action = "Clicked" if click_status == "1" else "NotClicked"
            
            # Look up the category and subcategory if the news_id exists in our dictionary
            if news_id in news_meta:
                category = news_meta[news_id]["category"]
                subcategory = news_meta[news_id]["subcategory"]
                
                # Write out the results
                outfile.write(f"({action} {user_id} {category})\n")

print(f"Data successfully processed and saved to {output_file}")