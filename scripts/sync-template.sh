#!/usr/bin/env bash
# Bring changes made to adm-project-template since this repo was created (or last synced) into this repo.
# GitHub copies a template once and keeps no link, so this replays the template's diff as a 3-way merge.
# Never commits. Review the result, resolve any conflicts, and commit on a branch through a pull request.
#
#   scripts/sync-template.sh                  sync from the last recorded template commit
#   scripts/sync-template.sh --base <sha>     sync from a named template commit (first sync, or to correct a guess)
#
# The template commit synced to is recorded in .template-base. Commit that file with the sync.
# Set TEMPLATE_URL to sync from a fork or a mirror of the template.
set -euo pipefail

URL="${TEMPLATE_URL:-https://github.com/archelementsco/adm-project-template.git}"
REF="refs/remotes/template/main"
BASE_FILE=".template-base"
BASE=""

case "${1:-}" in
  --base) BASE="${2:?--base needs a template commit}" ;;
  "") ;;
  *) sed -n '2,10p' "$0"; exit 2 ;;
esac

cd "$(git rev-parse --show-toplevel)"

if ! git diff --quiet || ! git diff --cached --quiet; then
  echo "Commit or stash your changes first. The sync needs a clean working tree." >&2; exit 1
fi

echo "Fetching $URL"
git fetch --quiet --no-tags "$URL" "+main:$REF"
TARGET="$(git rev-parse "$REF")"

if git merge-base --is-ancestor "$TARGET" HEAD 2>/dev/null; then
  echo "This repo already contains the template's history. Nothing to sync (is this the template itself?)."; exit 0
fi

if [ -z "$BASE" ] && [ -f "$BASE_FILE" ]; then
  BASE="$(tr -d '[:space:]' < "$BASE_FILE")"
fi
if [ -z "$BASE" ]; then
  FIRST="$(git rev-list --max-parents=0 HEAD | tail -n 1)"
  CREATED="$(git log -1 --format=%cI "$FIRST")"
  BASE="$(git rev-list -1 --before="$CREATED" "$REF")"
  [ -n "$BASE" ] || { echo "No template commit predates this repo's first commit ($CREATED). Pass --base <sha>." >&2; exit 1; }
  echo "No $BASE_FILE yet. Guessed the template commit this repo was created from, the last one before $CREATED:"
  git log -1 --format='  %h %cs %s' "$BASE"
  echo "If that is wrong, undo with 'git reset --hard && rm $BASE_FILE' and rerun with --base <sha>."
fi

git cat-file -e "$BASE^{commit}" 2>/dev/null || { echo "Template commit $BASE not found in the fetched history." >&2; exit 1; }
BASE="$(git rev-parse "$BASE")"

if [ "$BASE" = "$TARGET" ]; then
  echo "Already in sync with the template at $(git log -1 --format='%h %s' "$TARGET")."; exit 0
fi

echo
echo "Template changes being applied:"
git log --reverse --format='  %h %s' "$BASE..$TARGET"
echo

applied=(); conflicted=(); failed=()
while IFS= read -r -d '' f; do
  [ "$f" = "$BASE_FILE" ] && continue
  if out="$(git diff --binary "$BASE" "$TARGET" -- "$f" | git apply -3 2>&1)"; then
    applied+=("$f")
  elif git diff --name-only --diff-filter=U -- "$f" | grep -q .; then
    conflicted+=("$f")
  else
    failed+=("$f: ${out##*$'\n'}")
  fi
done < <(git diff -z --name-only "$BASE" "$TARGET")

echo "$TARGET" > "$BASE_FILE"

[ ${#applied[@]} -eq 0 ]    || { echo "Applied cleanly:";               printf '  %s\n' "${applied[@]}"; }
[ ${#conflicted[@]} -eq 0 ] || { echo "Conflicts to resolve (look for <<<<<<< markers):"; printf '  %s\n' "${conflicted[@]}"; }
[ ${#failed[@]} -eq 0 ]     || { echo "Not applied, bring these over by hand (git diff $BASE $TARGET -- <file>):"; printf '  %s\n' "${failed[@]}"; }
echo
echo "Recorded template commit $(git rev-parse --short "$TARGET") in $BASE_FILE."
echo "Review with 'git status' and 'git diff HEAD', then commit on a branch and open a pull request."
[ ${#conflicted[@]} -eq 0 ] && [ ${#failed[@]} -eq 0 ]
