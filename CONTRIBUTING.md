# Contributing

## With the plugin

1. Fork this repository and clone your fork.
2. In Claude Code: `/plugin marketplace add <your-user>/Legal-Reference-Notes`, then
   `/plugin install legal-reference-notes@legal-reference-notes`.
3. Open the clone and ask for what you want: "write a note on X", "the deposit note is out of date", "check the consumer notes".
4. Say "contribute this". The `contribute-note` skill checks the format, opens the pull request, and helps you follow up.

## By hand

1. Copy an existing note to `notes/<jurisdiction>/<area>/<topic>.md`. A US state is `notes/us/ct/<area>/`, with `jurisdiction: us-ct`.
2. Run `python3 scripts/notes.py index`, then `python3 scripts/notes.py check`. Python only, nothing to install.
3. Open a pull request saying what changed and which source shows it.

## What a note needs

- **One question per note**, under 1000 words, with the eight sections in the order the checker expects.
- **The answer first.** Search tools often show only the first few lines.
- **A section or case number for every rule**, from a source you opened. Never cite from memory, or from an AI's memory.
- **Your own words.** Do not paste statutes or articles.
- **Honest gaps.** Say in "Unsettled" what you could not confirm, and in "Cases" whether you read the judgment or only a summary.
- **`checked`** is the day you last opened the sources, nothing else.
- **No private people.** Cite cases by number, court and date; company names are fine. Nothing about your own dispute.

## If nobody replies

Pull requests are reviewed by Daniel Rosehill. If there is no answer after 7 days, email **public@danielrosehill.com** with the
pull request link. By contributing you agree to the licences in the README.
