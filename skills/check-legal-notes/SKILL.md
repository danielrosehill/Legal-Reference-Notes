---
name: check-legal-notes
description: Keep the legal reference notes current - correct one note, or re-check a whole area such as all Israeli consumer law or tenancy law against today's statutes and rulings, and fix what changed. Use on "update the legal note on X", "is our consumer law up to date", "check the legal notes", "this law changed". To write a new note use write-legal-note.
---

# Check and update legal notes

Work in a clone of Legal-Reference-Notes. `notes/INDEX.md` lists every note by jurisdiction and area with its last check date.

## Check each note

1. Open its `sources` again and compare every section, amount and deadline. Group notes by statute so each is opened once.
2. Look for amendments since `checked`, and work through "Re-check if".
3. Search for rulings since `checked`, including appeals of the cases cited, and try to close items in "Unsettled".

More than about five notes: split by statute across parallel subagents that report verdicts with evidence. The main session writes.

## Write back

| Verdict | In the note |
|---|---|
| Unchanged | `checked:` today |
| Changed | Correct it, `checked:` today, and add under Rules: "Changed <date>: <old> to <new>, by <amending law or case>" |
| Repealed or replaced | `status: superseded`; say so in the first line and name the replacing note |
| Source unreachable | `status: needs-check`; leave `checked` alone |

Never move `checked` on a note whose source was not opened. A new question found on the way is a new note.

Run `python3 scripts/notes.py index` and `check`. The owner commits and pushes; everyone else uses `contribute-note`.

## Report

Counts per verdict, then only the changed, superseded and unverified notes: old, new, source.
