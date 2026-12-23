---
name: look-up-law
description: Answer a question about the law from the legal reference notes, with the section or case behind it and the date it was checked. Covers Israeli consumer law (online and in-store returns, warranty, late technicians, out-of-stock sales, compensation) and Israeli tenancy law (repairs, deposit, costs, notice). Use on "what does the law say about X", "can my landlord do this", "can I return this", "what are my rights". To research something the notes don't cover use write-legal-note.
---

# Look up the law

1. Find the note. If the user's agent memory or vector store holds a copy (often a `legal` namespace), search there and read the
   **full** text. Otherwise open `notes/INDEX.md` in this plugin, or
   https://github.com/danielrosehill/Legal-Reference-Notes/blob/main/notes/INDEX.md, and read the note.
2. Read "Applies to" before the rules. Many answers turn on an exclusion, such as rent level, lease length or how something was bought.
3. Answer in a few lines: the position, the figure or deadline, the section, the next step. Add the date the note was checked and
   anything in "Unsettled" that touches this case.
4. Open the source again before the user acts on it if the note was checked more than six months ago, has status `needs-check`, or a
   figure is going into a letter or claim. If the law changed, offer `check-legal-notes`.
5. No note: say so, and offer `write-legal-note`. Do not answer from memory as if it came from a note.

General information, not legal advice. Suggest a lawyer for a court date, an eviction, or a large sum.
