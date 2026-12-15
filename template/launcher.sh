#!/usr/bin/env bash
# Launcher — pick a project from a menu, open it in its own context.
# Edit the PROJECTS list to match your workspace, then: chmod +x launcher.sh

set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"   # workspace root (where this script lives)

# "Label|folder (relative to ROOT)|optional command to run on open"
PROJECTS=(
  "Example Project|projects/example-project|"
  # "Another Project|projects/another|npm run dev"
)

echo "Which project?"
i=1
for p in "${PROJECTS[@]}"; do
  echo "  $i) ${p%%|*}"
  i=$((i+1))
done
printf "> "; read -r choice

entry="${PROJECTS[$((choice-1))]}"
folder="$(echo "$entry" | cut -d'|' -f2)"
cmd="$(echo "$entry" | cut -d'|' -f3)"

cd "$ROOT/$folder"
echo "→ $(pwd)"
[ -n "$cmd" ] && eval "$cmd" &   # optional: start a local server, etc.

# Open your AI agent here. Replace with your tool's command, e.g.:
#   claude            # Claude Code
#   claude -c         # continue last session
exec "${AGENT_CMD:-claude}"
