# GitHub task workflow (test on a fork first)

Turns the weekly report into GitHub issues, assigns them, and closes them when the docs change is merged.
Every script takes the repo as a parameter, so the same files work on the fork and later on production.

## Files

| File | Purpose |
|---|---|
| `labels.tsv`, `create-labels.sh` | The label set (type, who answers, BU version, hold, target file) |
| `issue-template/doc-task.yml` | Issue form: copy to `.github/ISSUE_TEMPLATE/doc-task.yml` in the target repo |
| `proposed-issues-<date>/` | One file per proposed issue, written by the weekly triage |
| `create-issues.sh` | Creates issues from a proposed-issues folder (dry run unless `--create`; skips an `[ID]` that already has an issue) |
| `CLAUDE.md`, `claude-settings.json` | Working rules and permissions for Claude Code in the target repo |
| `commands/triage-report.md` | Claude Code slash command: report to proposed-issues files (copy to `.claude/commands/`) |

## Test on the fork (milechin/BU-tiCrypt)

1. Sign in: `read -s T; echo "$T" | gh auth login --with-token; unset T`, then `gh auth status`.
2. Labels: `REPO=milechin/BU-tiCrypt ./workflow/create-labels.sh`
3. Copy `issue-template/doc-task.yml` and `config.yml` into `.github/ISSUE_TEMPLATE/` on a branch of the fork and merge it into the fork's `main`.
4. Dry run: `REPO=milechin/BU-tiCrypt ./workflow/create-issues.sh workflow/proposed-issues-2026-12-03`
5. Create: the same command with `--create` at the end. Run it twice to confirm nothing is duplicated.
6. Walk one issue through: assign, edit a doc on a branch, open a PR into the fork's `main` with `Closes #N`, merge, check the issue closes.
7. Try the other endings: close one as "not planned", add `on-hold` to one, close a sysadmin question after a comment.

Notes: the fork is public, so keep test issue text free of BU-internal details. The `Closes #N` keyword only works for PRs that merge into the fork's own `main`.

## Going to production

Point `REPO` at the production repo. Do this after the repo moves to an organization, using a token owned by that organization. Until then, create production issues yourself from the proposed-issues files.

