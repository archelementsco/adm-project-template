#!/usr/bin/env bash
# Definition of done check. The adm plugin's Stop hook runs this when Claude tries to end a turn,
# passing the tier from tailored-adm.md as $1. A non zero exit keeps Claude working.
# Mirrors the template's CI for Node.js and TypeScript: lint and a strict typecheck on every tier,
# tests too on Large. Each step runs only if the project has what it needs. Change this for another stack in Phase D.
# Claude cannot edit this file. The architect owns it, like .claude/allow-apply.

TIER="${1:-}"
[ -f package.json ] || exit 0      # no code yet, nothing to check

has_script() { node -e "const s=require('./package.json').scripts||{};process.exit(s['$1']?0:1)" 2>/dev/null; }

if has_script lint; then echo "== npm run lint"; npm run -s lint || exit 1; fi
if has_script typecheck; then echo "== npm run typecheck"; npm run -s typecheck || exit 1
elif [ -f tsconfig.json ]; then echo "== tsc --noEmit"; npx --no-install tsc --noEmit || exit 1; fi
if [ "$TIER" = "large" ] && has_script test; then echo "== npm test"; npm test --silent || exit 1; fi
exit 0
