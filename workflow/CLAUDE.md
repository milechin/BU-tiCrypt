# Working rules for this repo (copy to the repo root as CLAUDE.md)

- Never commit or push without Dennis approving the commit message first.
- Never commit to `main`. Work on a branch named like `dec_07_26_updates`.
- Never push, open a PR, close an issue or comment on an issue without asking first.
- Only create issues in the repo named in the REPO variable. Do not touch any other repo.
- Documentation edits must match the existing style: two spaces after a period, `---` between FAQ questions, `> **TO CONFIRM WITH THE SYSADMIN:**` and `> **NEEDS TO BE TESTED:**` markers.
- Files use Windows (CRLF) line endings in the FAQ; keep them as they are.
- Tracker IDs (A, B, C, D) come from BU-DOC-IMPACT.md in ticrypt-docs-snapshot. Put the ID in the issue title as `[B12] ...`. Never renumber.
- Status mapping: open issue = in progress or waiting; closed as completed = addressed; closed as not planned = set aside.
- Test issues must contain no BU-internal configuration details (the test fork is public).
