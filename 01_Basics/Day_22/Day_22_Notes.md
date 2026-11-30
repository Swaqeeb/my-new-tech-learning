# Python Day 22 | 29–30 November 2026

## Topics completed
- CSV files store rows and columns as text.
- csv.writer(file) creates a CSV writer.
- writer.writerow([...]) writes one row.
- csv.reader(file) reads each row as a list.
- newline="" lets the CSV module handle line endings correctly.
- Path(__file__).resolve().parent locates the script folder.

## Reading columns
Python list indexes start at zero:
- row[0]: TicketID
- row[1]: Issue
- row[2]: Status

csv.reader() reads values as strings by default.
Compare row[2] with "Open", not the entire row.

## Counting tickets
- next(reader) consumes the heading row before the loop.
- Initialize counters once, before the loop.
- Increase total_count for every ticket.
- Use if and elif to increase the matching status counter.
- Print final totals outside the loop.
- if and elif conditions end with a colon.
- else has no condition.

Verified results:
- Total Tickets: 3
- Open Tickets: 2
- Resolved Tickets: 1

Without skipping the heading, the total would be 4.
A Pending ticket increases only total_count in this code.

## Corrections and reminders
- resolve() needs parentheses.
- Opening with "w" clears existing file contents.
- Closing a CSV in Excel can release a file lock that prevents writing.
- Use consistent indentation and variable names.
- next(reader) assumes a row exists; empty-file handling is not yet covered.

## Progress
Guided CSV practice completed.
Independent recall needs further practice.
Next session: briefly recreate reading and counting from memory.

## Two-PC workflow
Check Git status and pull before starting.
Save, commit and push relevant files before switching PCs.
Unfinished work can be backed up with an "in progress" commit.
Backup completion and lesson completion are separate.

## Backup status
GitHub and Google Drive backups for Day 22 are pending.