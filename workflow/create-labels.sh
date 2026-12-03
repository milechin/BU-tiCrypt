#!/usr/bin/env bash
# Create or update the workflow labels.  Usage: REPO=owner/name ./create-labels.sh
set -euo pipefail
REPO="${REPO:?set REPO=owner/name, for example REPO=milechin/BU-tiCrypt}"
cd "$(dirname "$0")"
while IFS=$'\t' read -r name color desc; do
  [ -z "$name" ] && continue
  gh label create "$name" -R "$REPO" --color "$color" --description "$desc" --force
done < labels.tsv
echo "Labels ready in $REPO"
