#!/usr/bin/env bash
# Bump the plugin version in both manifests so the desktop apps pick up changes.
#   ./scripts/bump.sh          patch: 1.0.3 -> 1.0.4
#   ./scripts/bump.sh minor    1.0.3 -> 1.1.0
#   ./scripts/bump.sh major    1.0.3 -> 2.0.0
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
FILES=("$REPO/.claude-plugin/plugin.json" "$REPO/.github/plugin/plugin.json")

PART="${1:-patch}"
case "$PART" in
  major|minor|patch) ;;
  *) echo "usage: $0 [major|minor|patch]" >&2; exit 1 ;;
esac

read_version() {
  sed -nE 's/^[[:space:]]*"version"[[:space:]]*:[[:space:]]*"([0-9]+\.[0-9]+\.[0-9]+)".*/\1/p' "$1"
}

CURRENT="$(read_version "${FILES[0]}")"
[[ -n "$CURRENT" ]] || { echo "no x.y.z version found in ${FILES[0]}" >&2; exit 1; }
for f in "${FILES[@]:1}"; do
  v="$(read_version "$f")"
  [[ "$v" == "$CURRENT" ]] || { echo "version mismatch: ${FILES[0]} has $CURRENT, $f has ${v:-none}" >&2; exit 1; }
done

IFS=. read -r MAJOR MINOR PATCH <<< "$CURRENT"
case "$PART" in
  major) NEXT="$((MAJOR + 1)).0.0" ;;
  minor) NEXT="$MAJOR.$((MINOR + 1)).0" ;;
  patch) NEXT="$MAJOR.$MINOR.$((PATCH + 1))" ;;
esac

for f in "${FILES[@]}"; do
  perl -pi -e 's/("version"\s*:\s*")\Q'"$CURRENT"'\E(")/${1}'"$NEXT"'${2}/' "$f"
done

echo "$CURRENT -> $NEXT"
