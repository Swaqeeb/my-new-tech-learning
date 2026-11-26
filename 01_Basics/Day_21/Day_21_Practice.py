# Python Day 21 | 26 November 2026
# Consolidated practice: paths, text files, errors, counting and searching.
# Running the whole script resets report.txt to the three practice lines.
from pathlib import Path

script_folder = Path(__file__).resolve().parent
report_path = script_folder / "report.txt"
print("Script folder:", script_folder)
print("Report path:", report_path)

# 1. Write a heading. "w" creates a file or clears its previous contents.
with open(report_path, "w") as file:
    file.write("Day 21 IT Support Report")

# 2. Append two lines. "a" keeps the existing contents.
with open(report_path, "a") as file:
    file.write("\nOpen tickets:15")
    file.write("\nResolved Tickets: 10")

# 3. Read and display the completed report once.
with open(report_path, "r") as file:
    content = file.read()
print(content)

# 4. Handle a missing file. This does not create the missing file.
missing_path = script_folder / "missing_report.txt"
try:
    with open(missing_path, "r") as file:
        print(file.read())
except FileNotFoundError:
    print("Report file not found")
print("Check completed")

# 5. Count every line. Initialize once, before the loop.
count = 0
with open(report_path, "r") as file:
    for line in file:
        count = count + 1
print("Total lines:", count)

# 6. Display matching lines, ignoring letter case.
with open(report_path, "r") as file:
    for line in file:
        if "tickets" in line.lower():
            print(line.strip())

# 7. Count matching lines and display one final message.
# Change "tickets" to "banana" to test the no-match branch, then restore it.
count = 0
with open(report_path, "r") as file:
    for line in file:
        if "tickets" in line.lower():
            count = count + 1

if count == 0:
    print("No matching lines found")
else:
    print("Matching lines:", count)
