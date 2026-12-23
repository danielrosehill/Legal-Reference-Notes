---
name: write-legal-note
description: Research what the law is on a question, in any jurisdiction, from the statutes and case law, and write a short agent-ready note in plain English for the Legal-Reference-Notes repository. Use on "add a reference note on the law about X", "what's the law on returns in Israel, save it", "write a legal note", "add this to the legal folder". To update or re-check existing notes use check-legal-notes.
---

# Write a legal note

One note per question, in English, as a file in a clone of the Legal-Reference-Notes repository (or the user's fork). It is a summary
an agent can act on, never a copy of the statute. The repository is the source of truth; vector stores are filled from it.

## 1. Scope

- Fix the question, the jurisdiction (for the US, also the state) and who is asking: consumer, tenant, landlord, employee.
- Look in `notes/INDEX.md`. If a note answers it already, go to `check-legal-notes`.
- A broad subject becomes several notes. List them, then write them.

## 2. Research, in this order

1. **The statute or regulation**, consolidated and current: the sections, their exceptions, definitions and remedies, and whether
   the parties may contract out.
2. **Case law:** how courts apply it, what they awarded, and rulings that went the other way. Note court level and date.
3. **The regulator's guidance.** Law-firm and news pages are leads; confirm them in 1 or 2.

| Jurisdiction | Statutes | Cases | Guidance |
|---|---|---|---|
| Israel | he.wikisource.org, nevo.co.il/law_html | psikan.com, law.co.il, court PDFs | kolzchut.org.il, gov.il, consumers.org.il |
| US federal | uscode.house.gov, ecfr.gov, law.cornell.edu | courtlistener.com | the agency |
| US state | the legislature's site | courtlistener.com, state judiciary | state agency, attorney general |
| EU, Ireland, UK | eur-lex.europa.eu, irishstatutebook.ie, legislation.gov.uk | curia.europa.eu, courts.ie, caselaw.nationalarchives.gov.uk | national authority |

- Search in the language of the law.
- Case databases often put an automatic summary above the judgment. Say in the note which one you read.
- Ambiguous wording (when does the clock start?) needs a regulator or a court, not your own reading. If neither exists, say so.

## 3. Write

Copy the layout of an existing note into `notes/<jurisdiction>/<area>/<topic>.md`. The rules are in `CONTRIBUTING.md`. In short:
answer first and able to stand alone; every rule carries its section; cases by number, court and date, with no private names;
nothing about the user's own dispute; gaps go in "Unsettled".

Then re-read each figure and section against the source text before saving.

## 4. Check and save

```
python3 scripts/notes.py index
python3 scripts/notes.py check
```

The repository owner commits and pushes. Everyone else: `contribute-note`.

## 5. Report

The answer in two or three sentences, the file, and anything unsettled.
