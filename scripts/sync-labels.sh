#!/usr/bin/env bash
# Create or update the labels from labels.json in the organization's repositories.
# Usage: sync-labels.sh [--dry-run] [REPOSITORY...]   (default: every active repository)
set -euo pipefail

ORG=cryptofoundry-dev
LABELS="$(cd "$(dirname "$0")/.." && pwd)/labels.json"

dry_run=false
repos=()
for arg in "$@"; do
  case "$arg" in
    --dry-run) dry_run=true ;;
    -*) echo "unknown option: $arg" >&2; exit 2 ;;
    *) repos+=("$arg") ;;
  esac
done

if [ ${#repos[@]} -eq 0 ]; then
  list="$(gh repo list "$ORG" --no-archived --limit 1000 --json name --jq '.[].name')"
  while IFS= read -r name; do [ -n "$name" ] && repos+=("$name"); done <<< "$list"
fi
[ ${#repos[@]} -gt 0 ] || { echo "no repositories in $ORG" >&2; exit 1; }

# Label names are case-insensitive on GitHub, so compare them in lower case
wanted="$(jq -c 'map({key: (.name | ascii_downcase), value: .}) | from_entries' "$LABELS")"

for repo in "${repos[@]}"; do
  current="$(gh label list --repo "$ORG/$repo" --limit 1000 --json name,color,description)"
  changes="$(jq -c --argjson wanted "$wanted" '
    (map({key: (.name | ascii_downcase), value: {name, color: (.color | ascii_downcase), description}}) | from_entries) as $have
    | $wanted | to_entries[] | select($have[.key] != .value) | .value' <<< "$current")"
  count="$(grep -c . <<< "$changes" || true)"
  echo "$repo: $count to create or update"
  { $dry_run || [ "$count" -eq 0 ]; } && continue
  while IFS= read -r label; do
    gh label create "$(jq -r .name <<< "$label")" --repo "$ORG/$repo" --force \
      --color "$(jq -r .color <<< "$label")" --description "$(jq -r .description <<< "$label")" > /dev/null
  done <<< "$changes"
done
