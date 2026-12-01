# Python Day 23 | 01 December 2026
# Corrected consolidation of today's exercises; reads the supplied tickets.csv.
import csv
from pathlib import Path

script_folder = Path(__file__).resolve().parent
csv_path = script_folder / "tickets.csv"

# 1. Each data row becomes a dictionary using the CSV headings as keys.
with open(csv_path, "r", newline="") as file:
    reader = csv.DictReader(file)
    for row in reader:
        print(row)

# 2. Filter complete rows by their named Status field.
print("\nOpen ticket records:")
with open(csv_path, "r", newline="") as file:
    reader = csv.DictReader(file)
    for row in reader:
        if row["Status"] == "Open":
            print(row)

# 3. Count all tickets and each requested status in one loop.
total_count = 0
open_count = 0
resolved_count = 0
with open(csv_path, "r", newline="") as file:
    reader = csv.DictReader(file)
    for row in reader:
        total_count = total_count + 1
        if row["Status"] == "Open":
            open_count = open_count + 1
        elif row["Status"] == "Resolved":
            resolved_count = resolved_count + 1

print("\nTotal Tickets:", total_count)
print("Open Tickets:", open_count)
print("Resolved Tickets:", resolved_count)

# 4. Display only the issue description for open tickets.
print("\nOpen ticket issues:")
with open(csv_path, "r", newline="") as file:
    reader = csv.DictReader(file)
    for row in reader:
        if row["Status"] == "Open":
            print(row["Issue"])
