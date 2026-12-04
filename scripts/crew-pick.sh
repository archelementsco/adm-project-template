#!/usr/bin/env bash
# Crew story picker (WO-001 section 4.5). A pure function: it reads an input folder and writes nothing.
#
#   crew-pick.sh --dir <folder> --architect <login>          eligible stories, one per line, in claim order
#   crew-pick.sh --dir <folder> --architect <login> --why    ready stories that are not eligible, with the rule
#   crew-pick.sh --overlap "<globs>" "<globs>"               exit 0 when two Owns lists overlap
#
# The folder holds what the supervisor fetched:
#   issues.json        gh issue list --state all --json number,title,body,labels,state,stateReason
#   timeline-<n>.json  gh api --paginate repos/{owner}/{repo}/issues/<n>/timeline, for each crew:ready issue
#   prs.json           gh pr list --state open --json headRefName
#   backlog.md         the Implementation and Migration Plan from origin/main
#   running.txt        one running story per line: STORY-ID <tab> Feature <tab> Owns
#   paused.txt         one paused story ID per line, in the order they were paused
#
# Output line: issue <tab> story <tab> branch slug <tab> Owns <tab> Feature <tab> resume|new
# Paused stories come first. Then work package order in the backlog, then issue number. A story that overlaps one
# running or one picked earlier in the same list is left out, so the list never holds two stories that overlap.
set -u

prefix() { local g="$1"; printf '%s' "${g%%[\*\?\[\{]*}"; }
glob_overlap() { local a b; a="$(prefix "$1")"; b="$(prefix "$2")"
  case "$b" in "$a"*) return 0 ;; esac; case "$a" in "$b"*) return 0 ;; esac; return 1; }
trim() { local s="$1"; s="${s#"${s%%[![:space:]]*}"}"; printf '%s' "${s%"${s##*[![:space:]]}"}"; }
lists_overlap() { local x y; local -a A B
  IFS=',' read -ra A <<< "$1"; IFS=',' read -ra B <<< "$2"
  for x in "${A[@]}"; do x="$(trim "$x")"; [ -z "$x" ] && continue
    for y in "${B[@]}"; do y="$(trim "$y")"; [ -z "$y" ] && continue; glob_overlap "$x" "$y" && return 0; done
  done; return 1; }

if [ "${1:-}" = "--overlap" ]; then lists_overlap "${2:-}" "${3:-}"; exit $?; fi

DIR=""; ARCH=""; WHY=0
while [ $# -gt 0 ]; do
  case "$1" in
    --dir) DIR="$2"; shift 2 ;;
    --architect) ARCH="$2"; shift 2 ;;
    --why) WHY=1; shift ;;
    *) sed -n '2,20p' "$0"; exit 2 ;;
  esac
done
[ -d "$DIR" ] && [ -n "$ARCH" ] || { echo "crew-pick: need --dir and --architect" >&2; exit 2; }
command -v jq >/dev/null 2>&1 || { echo "crew-pick: jq is required" >&2; exit 2; }
# jq on Windows writes CRLF with -r. Strip the CR so it never lands in the last field of a row.
jqr() { jq -r "$@" | tr -d '\r'; }

# Backlog order: story ID -> work package index on main
declare -A WP
while IFS=$'\t' read -r s w; do WP[$s]=$w; done < <(awk '
  /<!-- backlog starts here -->/ {on=1} !on {next}
  /^## WP-/ {wp++}
  /^### STORY-/ {match($0, /STORY-[A-Za-z0-9._-]+/); print substr($0, RSTART, RLENGTH) "\t" wp+0}' "$DIR/backlog.md" 2>/dev/null)

# Issues as rows: number, state, reason, labels, title, story, feature, depends, owns. Joined by the unit
# separator, not a tab, because read merges empty tab fields and stateReason is empty on open issues.
US=$'\037'
ROWS="$(jqr '
  def field($k): ((.body // "") | split("\n") | map(sub("\r$"; "")) | map(select(startswith($k + ":"))) | first // "")
                 | sub("^" + $k + ":[[:space:]]*"; "") | sub("[[:space:]]+$"; "");
  .[] | [.number, .state, (.stateReason // ""), ([.labels[].name] | join(",")), .title,
         field("Story"), field("Feature"), field("Depends on"), field("Owns")] | map(tostring) | join("\u001f")' "$DIR/issues.json")"

declare -A DONE ISSUE_OF TITLE FEAT OWNS
while IFS="$US" read -r n st rs lb ti sy fe de ow; do
  [ -z "$sy" ] && continue
  DONE[$sy]="$st/$rs"; ISSUE_OF[$sy]=$n; TITLE[$n]="$ti"; FEAT[$n]="$fe"; OWNS[$n]="$ow"
done <<< "$ROWS"

PRS="$(jqr '.[].headRefName' "$DIR/prs.json" 2>/dev/null)"
why() { [ $WHY = 1 ] && printf '#%s\t%s\t%s\n' "$1" "${2:--}" "$3"; return 0; }
slug() { printf '%s' "$1" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+//; s/-+$//' | cut -c1-40 | sed -E 's/-+$//'; }

CAND=()   # sort key <tab> issue <tab> story <tab> mode
n_paused=0
while IFS= read -r p; do
  p="$(trim "$p")"; [ -z "$p" ] && continue
  n="${ISSUE_OF[$p]:-}"; [ -z "$n" ] && continue
  CAND+=("0$(printf '%04d' $n_paused)	$n	$p	resume"); n_paused=$((n_paused+1))
done < "$DIR/paused.txt"

while IFS="$US" read -r n st rs lb ti sy fe de ow; do
  case ",$lb," in *,crew:ready,*) ;; *) continue ;; esac
  for p in "${CAND[@]}"; do [ "$(cut -f3 <<< "$p")" = "$sy" ] && continue 2; done
  # rule 1: open, ready, no other crew label
  others="$(tr ',' '\n' <<< "$lb" | grep '^crew:' | grep -vx 'crew:ready')"
  if [ "$st" != "OPEN" ] || [ -n "$others" ]; then
    [ "$st" = "OPEN" ] && why "$n" "$sy" "rule 1: it also has ${others//$'\n'/, }"; continue
  fi
  # rule 2: the latest crew:ready was applied by the architect
  by="$(jqr '[.[] | select(.event == "labeled" and .label.name == "crew:ready")] | last | .actor.login // ""' "$DIR/timeline-$n.json" 2>/dev/null)"
  [ "$by" = "$ARCH" ] || { why "$n" "$sy" "rule 2: crew:ready was last applied by ${by:-nobody we can see}, not $ARCH"; continue; }
  # rule 3: parseable fields, and the story is in the backlog on main
  if [ -z "$sy" ] || [ -z "$de" ] || [ -z "$ow" ]; then why "$n" "$sy" "rule 3: the issue body needs Story:, Depends on:, and Owns: lines"; continue; fi
  [ -n "${WP[$sy]:-}" ] || { why "$n" "$sy" "rule 3: $sy is not in the backlog on main"; continue; }
  # rule 4: every dependency closed as completed
  if [ "$(tr '[:upper:]' '[:lower:]' <<< "$de")" != "none" ]; then
    IFS=',' read -ra DEPS <<< "$de"; bad=""
    for d in "${DEPS[@]}"; do d="$(trim "$d")"; [ -z "$d" ] && continue
      case "${DONE[$d]:-}" in CLOSED/COMPLETED) ;; "") bad="$bad $d (no issue)" ;; *) bad="$bad $d (${DONE[$d]})" ;; esac
    done
    [ -z "$bad" ] || { why "$n" "$sy" "rule 4: dependencies not done:$bad"; continue; }
  fi
  # rule 5: no open pull request from the story branch
  if grep -q "^story/$sy-" <<< "$PRS"; then why "$n" "$sy" "rule 5: a pull request from story/$sy- is open"; continue; fi
  CAND+=("1$(printf '%04d%08d' "${WP[$sy]}" "$n")	$n	$sy	new")
done <<< "$ROWS"

# rule 6, in claim order: no overlap with a running story or one picked earlier
TAKEN=()   # story, feature, owns joined by the unit separator, since a feature may be empty
while IFS= read -r r; do [ -n "$(trim "$r")" ] && TAKEN+=("${r//$'\t'/$US}"); done < "$DIR/running.txt"
while IFS=$'\t' read -r key n sy mode; do
  [ -z "$n" ] && continue
  hit=""
  for t in "${TAKEN[@]}"; do
    IFS="$US" read -r ts tf to <<< "$t"
    if [ -n "${FEAT[$n]}" ] && [ "${FEAT[$n]}" = "$tf" ]; then hit="$ts (same feature ${FEAT[$n]})"; break; fi
    if lists_overlap "${OWNS[$n]}" "$to"; then hit="$ts (Owns overlap)"; break; fi
  done
  if [ -n "$hit" ]; then why "$n" "$sy" "rule 6: overlaps $hit"; continue; fi
  TAKEN+=("$sy$US${FEAT[$n]}$US${OWNS[$n]}")
  [ $WHY = 1 ] || printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$n" "$sy" "$(slug "${TITLE[$n]}")" "${OWNS[$n]}" "${FEAT[$n]}" "$mode"
done < <(printf '%s\n' "${CAND[@]}" | sort)
exit 0
