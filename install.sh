#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")" && pwd)
case "${1:-}" in
 claude) base="$HOME/.claude"; skills="$base/skills"; instructions="$base/CLAUDE.md";;
 codex) base="$HOME/.codex"; skills="$HOME/.agents/skills"; instructions="$base/AGENTS.md";;
 *) echo 'Usage: bash install.sh claude|codex'; exit 1;;
esac
mkdir -p "$base/agents" "$skills"
for role in planner developer reviewer; do
 if [[ $1 == claude ]]; then
  dest="$base/agents/$role.md"
  tools='Read, Grep, Glob'
  [[ $role != developer ]] || tools='Read, Grep, Glob, Edit, Write, Bash'
  if [[ ! -e "$dest" ]]; then
   { printf '%s\n' '---' "name: $role" "description: Specialized development $role agent" "tools: $tools" '---'; cat "$root/agents/$role.md"; } > "$dest"
  fi
 else
  dest="$base/agents/$role.toml"
  if [[ ! -e "$dest" ]]; then
   { printf 'name = "%s"\ndescription = "Specialized development %s agent"\ndeveloper_instructions = """\n' "$role" "$role"; cat "$root/agents/$role.md"; printf '\n"""\n'; } > "$dest"
  fi
 fi
done
for source in "$root"/skills/*; do
 dest="$skills/$(basename "$source")"
 if [[ ! -e "$dest" ]]; then cp -R "$source" "$dest"; fi
done
if [[ ! -e "$instructions" ]]; then cp "$root/adapters/global-instructions.md" "$instructions"; else printf 'Merge %s into %s manually.\n' "$root/adapters/global-instructions.md" "$instructions"; fi
printf 'Restart your coding agent and verify agent discovery. Existing files were preserved.\n'
