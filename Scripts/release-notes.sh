#!/bin/sh
# Prints the GitHub release body for a version: its CHANGELOG.md section plus
# the install footer, with the DMG's SHA-256 read from the published asset.
#   Scripts/release-notes.sh 1.1.0 | gh release edit v1.1.0 -R deeflect/typeset --notes-file -
set -eu
v=${1:?usage: Scripts/release-notes.sh <version>}
cd "$(dirname "$0")/.."
notes=$(awk -v v="$v" '
  /^## \[/ { on = index($0, "## [" v "]") == 1; next }
  /^\[[^]]+\]: / { next }
  on' CHANGELOG.md)
[ -n "$(printf %s "$notes" | tr -d '[:space:]')" ] || { echo "no CHANGELOG.md section for $v" >&2; exit 1; }
dmg="Typeset-$v.dmg"
sha=$(gh release view "v$v" -R deeflect/typeset --json assets \
  -q ".assets[] | select(.name == \"$dmg\") | .digest" 2>/dev/null | sed 's/^sha256://')
printf '%s\n\n### Install\n\n' "$notes" | sed '/./,$!d'
printf -- '- Download `%s`, open it and drag Typeset.md to Applications.\n' "$dmg"
printf -- '- Requires macOS 26 Tahoe. Signed with a Developer ID and notarized by Apple.\n'
[ -n "$sha" ] && printf -- '- SHA-256: `%s`\n' "$sha"
printf '\nAll releases: [CHANGELOG.md](https://github.com/deeflect/typeset/blob/main/CHANGELOG.md) · [typeset.md/changelog](https://typeset.md/changelog). Source under AGPL-3.0, build notes in [BUILDING.md](https://github.com/deeflect/typeset/blob/main/BUILDING.md).\n'
