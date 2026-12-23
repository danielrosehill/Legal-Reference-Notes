---
name: contribute-note
description: Send a new or corrected legal note to the public Legal-Reference-Notes database as a pull request, then follow up by email if the maintainer does not respond. Use on "contribute this note", "open a PR for this", "suggest a correction", "nobody answered my pull request". For contributors working from a fork; the repository owner pushes directly.
---

# Contribute a note

Needs `git` and a signed-in GitHub CLI (`gh auth status`). Upstream is `danielrosehill/Legal-Reference-Notes`.

## 1. Be in a fork

`git remote -v`. No fork yet: `gh repo fork danielrosehill/Legal-Reference-Notes --clone`, and copy the changed files into it.
Never edit the plugin's installed copy: an update overwrites it. Then start from the current upstream:

```
git fetch upstream && git switch -c <topic> upstream/main
```

## 2. Check

- `python3 scripts/notes.py index && python3 scripts/notes.py check`
- Open every source link in the changed notes and confirm it supports the text.
- Search the diff for names, addresses and details of the user's own dispute. The pull request is public, permanently.
- One subject per pull request. Look for an open one on the same note: `gh pr list -R danielrosehill/Legal-Reference-Notes`.

## 3. Open the pull request

Show the user the title, the description and the list of files. Once they agree:

```
git add notes && git commit -m "<what changed>" && git push -u origin <topic>
gh pr create -R danielrosehill/Legal-Reference-Notes --title "<note>: <change>" --body-file <file>
```

The description says what changed, the source and section that shows it, whether judgments were read in full, and that an AI agent
helped if one did. Give the user the link and check that the "Check notes" run passes.

## 4. No response

Offer a reminder for 7 days later. When it is due, look first: `gh pr view <number> -R danielrosehill/Legal-Reference-Notes --comments`.

- **There is a reply:** deal with it, no email.
- **Nothing after 7 days:** draft a short email to **public@danielrosehill.com**, subject `Legal-Reference-Notes PR #<number>: <title>`,
  with the link and one sentence on what it changes. The user sends it, or approves sending it from their own account.
- One email. After that, leave the pull request open.
