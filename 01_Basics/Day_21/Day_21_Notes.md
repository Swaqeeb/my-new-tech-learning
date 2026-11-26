# Python — Day 21 | 26 November 2026

## Session outcome

Completed guided revision of file paths, writing, reading, appending, missing-file handling, counting lines and case-insensitive searching. The learner verified three report lines, two ticket matches and a no-match message. Understanding improved through practice; independent recall still needs repetition. These notes and the accompanying script consolidate the exercises shared in chat, rather than copying the local PC file byte for byte.

## 1. Build a path beside the script

```python
from pathlib import Path
script_folder = Path(__file__).resolve().parent
report_path = script_folder / "report.txt"
```

- `__file__` identifies the running Python script.
- `Path(...)` makes a path object; `.resolve()` resolves its absolute location.
- `.parent` gives the containing folder.
- `/ "report.txt"` joins that folder with the filename.
- Creating a path object does not create the file.
- `report_path` uses the variable; `"report_path"` is a literal filename.
- Script-based paths work even when the terminal's current folder differs.

## 2. File modes and newlines

| Mode | Meaning |
| --- | --- |
| `"w"` | Create or overwrite; clears existing contents |
| `"r"` | Read; a missing file raises `FileNotFoundError` |
| `"a"` | Append; keeps existing contents and creates a missing file |

Use lowercase mode letters. `\n` starts a new line. `with open(...) as file:` closes the file when the block ends.

```python
with open(report_path, "a") as file:
    file.write("\nResolved Tickets: 10")
```

Rerunning the whole practice script leaves three lines because its first write resets the report. Running only the append block repeatedly adds more lines.

## 3. Read versus display

```python
with open(report_path, "r") as file:
    content = file.read()
print(content)
```

`file.read()` returns text; `print()` displays it. `file.read` without parentheses refers to the method without calling it. Printing `report_path` displays the location, not the contents. Two read-and-print blocks can display the same report twice without duplicating the file's contents.

## 4. Missing file versus no matching text

Python uses `try` and `except`, not `try` and `catch`.

```python
try:
    with open(missing_path, "r") as file:
        print(file.read())
except FileNotFoundError:
    print("Report file not found")
print("Check completed")
```

The handler above prints a message; it does not create a file. If the file opens successfully, this handler is skipped. The final print runs after success or after this error is handled.

| Situation | Result |
| --- | --- |
| Existing file, two matching lines | Matching count is `2` |
| Existing file, no matching text | Matching count is `0`; no error |
| Missing file opened with `"r"` | `FileNotFoundError` |

The no-match case initially needed correction more than once. The learner then ran the `"banana"` search, observed `0`, restored `"tickets"` and observed `2`.

## 5. Count lines

```python
count = 0
with open(report_path, "r") as file:
    for line in file:
        count = count + 1
print("Total lines:", count)
```

Initialize the counter before the loop. Resetting it inside each iteration loses the accumulated total. Put the final print outside the loop to display the result once. The practice report has three lines; a final trailing newline is not needed for the third line to count.

## 6. Search and count matching lines

```python
count = 0
with open(report_path, "r") as file:
    for line in file:
        if "tickets" in line.lower():
            count = count + 1

if count == 0:
    print("No matching lines found")
else:
    print("Matching lines:", count)
```

`line.lower()` returns a lowercase version for comparison; it does not modify the original line or the saved file. `in` checks whether the text is present. This counts matching lines, not the number of individual occurrences of the word.

To display each matching line, use `print(line.strip())` inside the search condition. `strip()` removes leading and trailing whitespace, including the line ending, so printing does not add an extra blank line.

Indentation determines when statements run:
- Inside `if`: only on a matching line.
- Inside the loop but outside `if`: on every line.
- Outside the loop: after all lines have been checked.

## Verified practice results

Report contents:
```text
Day 21 IT Support Report
Open tickets:15
Resolved Tickets: 10
```

- Missing-file exercise: `Report file not found`, followed by `Check completed`.
- Total line count: `3`.
- Search `tickets`: `2` matching lines, including capitalized `Tickets`.
- Search `banana`: `0`, then `No matching lines found` after adding the conditional message.
- Earlier `1` followed by `2` was caused by printing inside the matching branch; moving the print outside fixed it.

## Recall practice and next lesson

Try from memory: build the report path, read it, count ticket lines, and handle a missing file. Check notes after an attempt and ask for hints when needed.

Next: Python Day 22 — CSV files and a small IT ticket tracker, after a brief recall exercise. Continue learning new material while revisiting earlier skills. Aim for a small project using learned concepts about every three weeks.

## Backup status

Prepared for Google Drive upload and local placement under `01_Basics/Day_21/` in `my-new-tech-learning`. Git commit and push are pending. The master progress update remains pending until the agreed backup workflow is complete.
