---
description: Turn the latest weekly tiCrypt report into proposed GitHub issues (draft files only)
---
Read the newest `FINDINGS-<date>.md` and `BU-DOC-IMPACT.md` in ticrypt-docs-snapshot, then the open issues in $REPO (`gh issue list -R $REPO --state all`).

1. List every tracker item that needs action: new or changed A, B and C items, and sysadmin questions. Skip items whose Work status is already addressed or set aside.
2. For each, check whether an issue with its `[ID]` already exists. If it does and the vendor change affects it, draft a comment instead of a new issue.
3. Write one file per new issue into `workflow/proposed-issues-<date>/` in the format `create-issues.sh` expects (line 1 `# [ID] title`, line 2 `labels: ...`, line 3 `assignee: ...`, line 4 blank, then the body). Use only labels from `workflow/labels.tsv`.
4. Show me the list with a one-line reason for each. Do not create anything on GitHub; I will review and run `create-issues.sh`.
