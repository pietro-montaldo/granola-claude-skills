#!/bin/sh
# Copy shared/ into every skill of granola-call-skills. Edit shared/, never the copies.
# Usage: scripts/sync-shared.sh          copy
#        scripts/sync-shared.sh --check  fail if a copy is out of date
cd "$(dirname "$0")/.." || exit 1
status=0
for skill in plugins/granola-call-skills/skills/*/; do
  for f in shared/*.md; do
    dest="$skill/references/$(basename "$f")"
    if [ "$1" = "--check" ]; then
      cmp -s "$f" "$dest" || { echo "stale: $dest"; status=1; }
    else
      mkdir -p "$skill/references"; cp "$f" "$dest"
    fi
  done
done
exit $status
