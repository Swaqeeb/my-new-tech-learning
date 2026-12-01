# Python — Day 23 | 01 December 2026

## Topic: Reading CSV files as dictionaries

Guided exercises completed. Independent recall still needs practice.
These files consolidate the corrected exercises and the three ticket records
shown during the session; they are not an exact copy of the office PC files.

## What DictReader does

`csv.DictReader(file)` reads CSV data and uses the first row as field names
by default. Iterating over the reader gives one dictionary per data row:

```python
{'TicketID': '101', 'Issue': 'Printer Not Working', 'Status': 'Open'}
```

The header supplies keys; that row's cells supply values. Values are strings,
so TicketID is `'101'`, not the integer `101`.

| Reader | Row type | Access the status |
| --- | --- | --- |
| csv.reader | List | row[2] |
| csv.DictReader | Dictionary | row["Status"] |

With DictReader, do not use `next(reader)` to skip the heading: the default
reader already uses the heading. Calling next would consume the first ticket.
If Status and its values move together to another column, `row["Status"]`
still works. Heading spelling and capitalization must match exactly.

## Paths and reading

```python
import csv
from pathlib import Path
script_folder = Path(__file__).resolve().parent
csv_path = script_folder / "tickets.csv"
with open(csv_path, "r", newline="") as file:
    reader = csv.DictReader(file)
    for row in reader:
        print(row)
```

`__file__` identifies this script; resolve() produces an absolute path;
parent selects its containing folder. Joining the filename builds a path,
not a new file. The CSV must already exist to open it in read mode.
`with` closes the file when its block finishes. Reopen it to read from the start.

## Filtering and displaying a field

```python
if row["Status"] == "Open":
    print(row["Issue"])
```

`==` compares; `=` assigns. A whole row is a dictionary, not the status text.
Use the Status key for filtering and the Issue key for displaying the issue.
The comparison is case-sensitive: Open differs from open.

## Counting in one loop

Initialize total_count, open_count and resolved_count to zero before the loop.
Increase total_count for every data row. Increase open_count or resolved_count
inside the matching if/elif branch. Print the final totals after the loop.
A Pending ticket increases only total_count with these two status branches.

Verified session results:

```text
Total Tickets: 3
Open Tickets: 2
Resolved Tickets: 1
```

Open records are ticket 101 and 103. Their issue descriptions are:

```text
Printer Not Working
VPN Not Connecting
```

## Errors corrected and debugging

- `_file_` caused NameError: use `__file__`, with two underscores on each side.
- `row[2]` caused KeyError with DictReader: use a heading such as `row["Status"]`.
- Correct missing colons and indentation; put print inside the branch to show matches.
- Use parentheses when calling methods, for example resolve().
- Use `print(repr(row["Status"]))` to inspect the exact text when a filter seems silent.
- Diagnostic comparisons showed True, False, True; the final filter printed both
  matching records. The earlier missing-output cause was not established.

## When would I use this?

Use DictReader for exported IT ticket reports when meaningful headings make code
easier to read and less dependent on column order. Filter open incidents, count
statuses, or display selected fields without printing the entire record.

## Retention and next session

Attempt one short recall task before asking for a hint: read the CSV, count
Resolved tickets and display their issue descriptions. Then continue new material;
suggested next topic is csv.DictWriter for saving dictionaries to CSV.
Keep coding as the main activity. Hints on request; small projects about every
three weeks. A ticket summary/report project can combine these learned skills.

## Backup status

Prepared for Day_23 on Google Drive and local folder 01_Basics/Day_23.
GitHub commit/push remains pending until confirmed by terminal output.
