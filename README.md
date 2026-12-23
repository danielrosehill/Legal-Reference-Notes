# Legal Reference Notes

Short summaries of what the law says, in plain English, written so that both people and AI agents can use them. Each note answers
one question, gives the section or case behind every rule, says what is unsettled, and shows the date it was last checked.

**[Browse the notes](notes/INDEX.md).** So far: Israeli consumer law and Israeli tenancy law. Any jurisdiction is welcome.

> General information, not legal advice. Notes can be wrong or out of date. Check the linked source before relying on one, and
> see a lawyer when the stakes are high.

## Use the notes

**Read them** on GitHub, or **install the plugin** in Claude Code and ask ("how fast must my landlord fix the boiler?"):

```
/plugin marketplace add danielrosehill/Legal-Reference-Notes
/plugin install legal-reference-notes@legal-reference-notes
```

| Skill | What it does |
|---|---|
| `look-up-law` | Answers a question from the notes, with sources and the date checked |
| `write-legal-note` | Researches statutes and case law and writes a new note |
| `check-legal-notes` | Re-checks one note, or a whole area, against today's law |
| `contribute-note` | Opens a pull request with your change, and follows up if nobody answers |

**Load them into a vector database.** `python3 scripts/notes.py export` prints one JSON object per note: `id`, `namespace`, `text`,
`tags`, `source`, `created`, `updated`. Ids are stable, so loading again replaces a note instead of duplicating it. `--state FILE`
exports only what changed. The format is the import format of [Canopy](https://github.com/danielrosehill/Canopy)'s memory store,
and `scripts/sync-canopy.sh` pulls and loads in one step.

## Correct or add a note

You do not need to be a lawyer: a source link is what matters. Fork, install the plugin from your fork, and ask it to
"contribute this". Steps in [CONTRIBUTING.md](CONTRIBUTING.md). For a mistake you would rather just report, open an issue.

## Licence

Notes: [CC BY 4.0](LICENSE-NOTES). Code and skills: [MIT](LICENSE).
