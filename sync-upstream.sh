#!/usr/bin/env bash
# Applies a vendor's upstream skill changes to main and pushes them:
#   ./sync-upstream.sh <name> <git url> '<skill glob>'
# <name>.rev records the last upstream commit applied. Only skills already in skills/ that match the
# glob follow upstream, so a skill moved to disabled/ stays off and a new upstream skill is added by
# hand. A local edit survives when upstream leaves its lines alone (git apply --3way).
set -euo pipefail

cd "$(dirname "$0")"
name="$1"
url="$2"
glob="$3"
rev="$name.rev"

log() { echo "$(date '+%F %T') $name: $*"; }

git fetch -q origin
if [ "$(git branch --show-current)" != main ] || [ -n "$(git status --porcelain)" ] ||
  [ "$(git rev-parse HEAD)" != "$(git rev-parse '@{u}')" ]; then
  log "skipped: checkout must be a clean main matching origin" >&2
  exit 1
fi

git fetch -q "$url" HEAD
latest="$(git rev-parse FETCH_HEAD)"
last="$(cat "$rev")"
[ "$latest" = "$last" ] && exit 0

paths=()
for dir in skills/$glob; do
  [ -d "$dir" ] && paths+=("$dir")
done

# A conflict or rejected push leaves the rev file unchanged, so the next run retries.
trap 'git reset -q --hard "@{u}"; log "failed: $latest not applied" >&2' ERR

if [ "${#paths[@]}" -gt 0 ] && ! git diff --quiet "$last" "$latest" -- "${paths[@]}"; then
  git diff --binary "$last" "$latest" -- "${paths[@]}" | git apply --3way
fi
echo "$latest" > "$rev"
git add "$rev"
git -c user.name=skills-sync -c user.email=skills-sync@users.noreply.github.com \
  commit -qm "chore(skills): sync $name to ${latest:0:7}"
git push -q origin main
log "applied $latest"
