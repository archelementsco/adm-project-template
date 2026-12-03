#!/usr/bin/env bash
# Turn on branch protection for main in this repo. Run once from your own terminal after the first push.
# Requires the GitHub CLI signed in as an account with admin rights on the repo.
#
#   scripts/protect-main.sh                   protect the repo in the current folder
#   scripts/protect-main.sh owner/repo        protect a named repo
#
# What it sets: changes to main go through a pull request, CI must pass, force pushes and deletion are blocked,
# and the rules apply to admins too, so nothing (including Claude using your credentials) pushes straight to main.
# Approvals are set to 0 because GitHub does not let you approve your own pull request. You merge after reviewing.
set -euo pipefail
REPO="${1:-$(gh repo view --json nameWithOwner --jq .nameWithOwner)}"
CHECK="${CHECK_NAME:-build}"
gh api -X PUT "repos/$REPO/branches/main/protection" --input - <<JSON
{
  "required_status_checks": { "strict": true, "contexts": ["$CHECK"] },
  "enforce_admins": true,
  "required_pull_request_reviews": { "required_approving_review_count": 0, "dismiss_stale_reviews": true },
  "restrictions": null,
  "allow_force_pushes": false,
  "allow_deletions": false,
  "required_linear_history": true
}
JSON
echo "Protected main on $REPO (required check: $CHECK)."
