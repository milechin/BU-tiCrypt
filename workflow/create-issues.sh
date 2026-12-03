#!/usr/bin/env bash
# Turn the proposed-issue files in a folder into GitHub issues.
# Dry run by default.  Usage:
#   REPO=owner/name ./create-issues.sh <folder>             # list what would be created
#   REPO=owner/name ./create-issues.sh <folder> --create    # create the issues
# File format: line 1 "# [ID] title", line 2 "labels: a,b", line 3 "assignee: name" (may be empty), line 4 blank, then the body.
set -euo pipefail
REPO="${REPO:?set REPO=owner/name, for example REPO=milechin/BU-tiCrypt}"
DIR="${1:?usage: REPO=owner/name ./create-issues.sh <folder> [--create]}"
MODE="${2:-dry-run}"
for f in "$DIR"/*.md; do
  title=$(sed -n '1s/^# //p' "$f")
  labels=$(sed -n '2s/^labels: *//p' "$f")
  assignee=$(sed -n '3s/^assignee: *//p' "$f")
  id=${title%%]*}; id=${id#\[}
  found=$(gh issue list -R "$REPO" --state all --search "[$id] in:title" --json title --jq "[.[] | select(.title | startswith(\"[$id]\"))] | length")
  if [ "$found" != "0" ]; then echo "SKIP (already exists): $title"; continue; fi
  body=$(mktemp); sed '1,4d' "$f" > "$body"
  if [ "$MODE" = "--create" ]; then
    gh issue create -R "$REPO" --title "$title" --label "$labels" ${assignee:+--assignee "$assignee"} --body-file "$body"
  else
    echo "DRY RUN: $title  [labels: $labels]  [assignee: ${assignee:-none}]"
  fi
  rm -f "$body"
done
