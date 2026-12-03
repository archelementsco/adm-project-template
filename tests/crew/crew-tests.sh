#!/usr/bin/env bash
# Crew test suite (WO-001). Throwaway folders, fixtures built inline. Exit 0 only when every case matches.
# Usage: tests/crew/crew-tests.sh
# Case numbers follow WO-001 section 8. Later stories add the stub claude and gh, and the supervisor cases.
cd "$(dirname "$0")/../.." || exit 1
command -v jq >/dev/null 2>&1 || { echo "crew tests need jq"; exit 1; }
PASS=0; FAIL=0
pass() { PASS=$((PASS+1)); }
fail() { FAIL=$((FAIL+1)); echo "FAIL $*"; }
PICK="$PWD/scripts/crew-pick.sh"
CLEAN=()
trap 'rm -rf "${CLEAN[@]}"' EXIT

# ---------- picker fixtures
fx() { # fresh input folder: no issues, no PRs, nothing running or paused, a two work package backlog
  D=$(mktemp -d); CLEAN+=("$D"); : > "$D/issues.jsonl"; echo '[]' > "$D/prs.json"; : > "$D/running.txt"; : > "$D/paused.txt"
  printf '# Plan\n\n<!-- backlog starts here -->\n\n## WP-01 Board\n\n### STORY-01.1 a\n### STORY-01.2 b\n\n## WP-02 Export\n\n### STORY-02.1 c\n### STORY-02.2 d\n' > "$D/backlog.md"; }
issue() { # number state stateReason labels(comma) story depends owns [feature] [title]
  local n=$1 body
  body="Story: $5"$'\r\n'"Work package: WP-0${5:6:1}"$'\r\n'"Feature: ${8:-FEAT-$n}"$'\r\n'"Depends on: $6"$'\r\n'"Owns: $7"$'\r\n\r\n'"Free text the crew ignores."
  [ -z "$5" ] && body="No crew fields here."
  jq -nc --argjson n "$n" --arg s "$2" --arg r "$3" --arg l "$4" --arg b "$body" --arg t "${9:-Story $5}" \
    '{number:$n,title:$t,state:$s,stateReason:$r,body:$b,labels:($l|split(",")|map(select(.!=""))|map({name:.}))}' >> "$D/issues.jsonl"
  labeled "$n" arch; }
labeled() { # number login...: the crew:ready labeled events on the timeline, oldest first
  local n=$1; shift; printf '%s\n' "$@" | jq -R '{event:"labeled",label:{name:"crew:ready"},actor:{login:.}}' | jq -s '[{event:"commented",actor:{login:"someone"}}] + .' > "$D/timeline-$n.json"; }
ready() { issue "$1" OPEN "" crew:ready "$2" "${3:-none}" "${4:-src/$1/**}" "${5:-}" "${6:-}"; }
pr() { jq --arg h "$1" '. + [{headRefName:$h,state:"OPEN"}]' "$D/prs.json" > "$D/prs.tmp" && mv "$D/prs.tmp" "$D/prs.json"; }
pick() { jq -s . "$D/issues.jsonl" > "$D/issues.json"; bash "$PICK" --dir "$D" --architect arch "$@"; }
expect() { # case name, expected story IDs in order (space separated, empty for none)
  local got; got="$(pick | cut -f2 | paste -sd' ' -)"
  [ "$got" = "$2" ] && pass || fail "$1: want [$2] got [$got]"; }
why() { # case name, story, text the --why line must contain
  pick --why | grep -F "$2" | grep -qF "$3" && pass || { fail "$1: --why for $2 lacks '$3'"; pick --why | sed 's/^/    | /'; }; }
ovl() { # want(yes|no) glob glob
  if bash "$PICK" --overlap "$2" "$3"; then r=yes; else r=no; fi; [ "$r" = "$1" ] && pass || fail "overlap $2 $3: want $1 got $r"; }

# ---------- 5 rule 1: open, crew:ready, no other crew label
fx; ready 11 STORY-01.1; expect "5 open and ready" "STORY-01.1"
fx; issue 11 CLOSED COMPLETED crew:ready STORY-01.1 none "src/a/**"; expect "5 closed is not eligible" ""
fx; issue 11 OPEN "" "crew:ready,crew:in-progress" STORY-01.1 none "src/a/**"; expect "5 second crew label" ""; why "5 why" "#11" "rule 1"
fx; issue 11 OPEN "" story STORY-01.1 none "src/a/**"; expect "5 not ready" ""

# ---------- 6 rule 2: the latest crew:ready was applied by the architect
fx; ready 11 STORY-01.1; labeled 11 mallory; expect "6 ready by someone else" ""; why "6 why" "STORY-01.1" "rule 2"
fx; ready 11 STORY-01.1; labeled 11 arch mallory; expect "6 latest by someone else" ""
fx; ready 11 STORY-01.1; labeled 11 mallory arch; expect "6 latest by architect" "STORY-01.1"
fx; ready 11 STORY-01.1; rm "$D/timeline-11.json"; expect "6 no timeline" ""

# ---------- 7 rule 3: parseable fields, and the story is in the backlog on main
fx; issue 11 OPEN "" crew:ready "" none ""; expect "7 no fields" ""; why "7 why" "#11" "rule 3"
fx; ready 11 STORY-09.9; expect "7 not in backlog" ""; why "7 why backlog" "STORY-09.9" "backlog"
fx; issue 11 OPEN "" crew:ready STORY-01.1 none ""; expect "7 empty Owns" ""

# ---------- 8 rule 4: every dependency's issue closed as completed
fx; issue 5 CLOSED COMPLETED "" STORY-01.1 none "src/x/**"; ready 11 STORY-01.2 STORY-01.1; expect "8 dependency done" "STORY-01.2"
fx; issue 5 CLOSED NOT_PLANNED "" STORY-01.1 none "src/x/**"; ready 11 STORY-01.2 STORY-01.1; expect "8 dependency not planned" ""; why "8 why" "STORY-01.2" "rule 4"
fx; issue 5 OPEN "" "" STORY-01.1 none "src/x/**"; ready 11 STORY-01.2 STORY-01.1; expect "8 dependency open" ""
fx; ready 11 STORY-01.2 STORY-01.1; expect "8 dependency has no issue" ""
fx; issue 5 CLOSED COMPLETED "" STORY-01.1 none "src/x/**"; issue 6 OPEN "" "" STORY-02.1 none "src/y/**"; ready 11 STORY-02.2 "STORY-01.1, STORY-02.1"; expect "8 one of two open" ""

# ---------- 9 rule 5: no open pull request from the story branch
fx; ready 11 STORY-01.1; pr "story/STORY-01.1-filter"; expect "9 open PR" ""; why "9 why" "STORY-01.1" "rule 5"
fx; ready 11 STORY-01.1; pr "story/STORY-01.10-other"; expect "9 prefix of another ID" "STORY-01.1"

# ---------- 10 rule 6: no overlap with a running or paused story
fx; ready 11 STORY-01.1 none "src/a/**"; printf 'STORY-02.1\tFEAT-9\tsrc/a/b.ts\n' > "$D/running.txt"; expect "10 Owns overlap" ""; why "10 why" "STORY-01.1" "rule 6"
fx; ready 11 STORY-01.1 none "src/a/**" FEAT-9; printf 'STORY-02.1\tFEAT-9\tdocs/x.md\n' > "$D/running.txt"; expect "10 same feature" ""
fx; ready 11 STORY-01.1 none "src/a/**"; printf 'STORY-02.1\tFEAT-9\tsrc/b/**, docs/b.md\n' > "$D/running.txt"; expect "10 no overlap" "STORY-01.1"

# ---------- 11 order: work package order in the backlog, then issue number
fx; ready 12 STORY-02.1; ready 10 STORY-01.2; ready 11 STORY-01.1; expect "11 order" "STORY-01.2 STORY-01.1 STORY-02.1"

# ---------- 12 paused stories first, marked resume
fx; ready 10 STORY-01.1; issue 12 OPEN "" crew:paused STORY-02.1 none "src/p/**"; echo STORY-02.1 > "$D/paused.txt"
expect "12 paused first" "STORY-02.1 STORY-01.1"
[ "$(pick | head -1 | cut -f6)" = resume ] && [ "$(pick | tail -1 | cut -f6)" = new ] && pass || fail "12 resume and new marks"

# ---------- 13 two ready stories that overlap: only the first is returned
fx; ready 10 STORY-01.1 none "src/a/**"; ready 11 STORY-01.2 none "src/a/b/**"; expect "13 overlap within the list" "STORY-01.1"; why "13 why" "STORY-01.2" "STORY-01.1"

# ---------- 14 output line: issue, story, slug, Owns, Feature, mode
fx; ready 11 STORY-01.1 none "src/board/**, tests/board/**" FEAT-02 "Filter the Board: by owner!"
L="$(pick)"; IFS=$'\t' read -r i s g o f m <<< "$L"
[ "$i|$s|$g|$o|$f|$m" = "11|STORY-01.1|filter-the-board-by-owner|src/board/**, tests/board/**|FEAT-02|new" ] && pass || fail "14 output line: $L"
pick | od -c | grep -q '\\r' && fail "14 a carriage return reached the output (jq CRLF on Windows)" || pass

# ---------- 15 --why lists only stories that are ready and not eligible
fx; ready 10 STORY-01.1; ready 11 STORY-01.2 none "src/b/**"; labeled 11 mallory
[ "$(pick --why | wc -l | tr -d ' ')" = 1 ] && pick --why | grep -q "STORY-01.2" && pass || fail "15 --why lines"; pick --why | grep -q "STORY-01.1" && fail "15 eligible story in --why" || pass

# ---------- TASK-C2.2 glob overlap
ovl yes "src/a/**" "src/a/b.ts"; ovl no "src/a/**" "src/b/**"; ovl yes "**/*.ts" "docs/x.md"; ovl yes "src/a/b.ts" "src/a/**"
ovl no "src/a/**" "src/ab/**"; ovl yes "src/{a,b}/**" "src/c.ts"; ovl yes "docs/features/FEAT-02-*.md" "docs/features/FEAT-02-board.md"

echo "crew tests: $PASS passed, $FAIL failed"
[ $FAIL -eq 0 ]
