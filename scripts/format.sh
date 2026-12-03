#!/usr/bin/env bash
# Called by the post edit hook with one file path. Edit to match the project stack.
# Missing tools are skipped silently.
FILE="$1"
case "$FILE" in
  *.ts|*.tsx|*.js|*.jsx|*.json|*.md|*.yml|*.yaml)
    command -v npx >/dev/null && [ -f package.json ] && npx --no-install prettier --write "$FILE" ;;
  *.tf|*.tfvars)
    command -v terraform >/dev/null && terraform fmt "$FILE" ;;
  *.cs)
    command -v dotnet >/dev/null && dotnet format --include "$FILE" ;;
  *.py)
    command -v ruff >/dev/null && ruff format "$FILE" ;;
  *.bicep)
    command -v az >/dev/null && az bicep format --file "$FILE" ;;
esac
exit 0
