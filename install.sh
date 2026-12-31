#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")" && pwd)
case "${1:-}" in
 claude) base="$HOME/.claude"; skills="$base/skills"; instructions="$base/CLAUDE.md";;
 codex) base="$HOME/.codex"; skills="$HOME/.agents/skills"; instructions="$base/AGENTS.md";;
 *) echo 'Usage: bash install.sh claude|codex'; exit 1;;
esac
mkdir -p "$base/agents" "$skills"
for role in code-explorer planner architect developer reviewer; do
 case "$role" in
  code-explorer) description='Trace repository behavior and dependencies with source evidence';;
  planner) description='Plan changes and verification against requirements';;
  architect) description='Independently evaluate consequential designs before implementation';;
  developer) description='Implement approved plans, test and document decisions';;
  reviewer) description='Independently review changes and verification evidence';;
 esac
 if [[ $1 == claude ]]; then
  dest="$base/agents/$role.md"
  tools='Read, Grep, Glob'
  [[ $role != developer ]] || tools='Read, Grep, Glob, Edit, Write, Bash'
  if [[ ! -e "$dest" ]]; then
   { printf '%s\n' '---' "name: $role" "description: $description" "tools: $tools" '---'; cat "$root/agents/$role.md"; } > "$dest"
  fi
 else
  dest="$base/agents/$role.toml"
  if [[ ! -e "$dest" ]]; then
   {
    printf 'name = "%s"\ndescription = "%s"\n' "$role" "$description"
    if [[ $role != developer ]]; then printf 'sandbox_mode = "read-only"\n'; fi
    printf 'developer_instructions = """\n'
    cat "$root/agents/$role.md"
    printf '"""\n'
   } > "$dest"
  fi
 fi
done
for source in "$root"/skills/*; do
 dest="$skills/$(basename "$source")"
 if [[ ! -e "$dest" ]]; then cp -R "$source" "$dest"; fi
done
if [[ ! -e "$instructions" ]]; then
 cp "$root/adapters/global-instructions.md" "$instructions"
else
 printf 'Merge adapters/global-instructions.md into ~/%s manually.\n' "${instructions#"$HOME"/}"
fi
printf 'Restart your coding agent and verify agent discovery. Existing files were preserved.\n'
