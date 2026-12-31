# Setup

From the repository root run `bash install.sh claude` or `bash install.sh codex`. The installer creates missing files and skips existing agents, skill directories and global instructions. Add repository rules using [the project template](templates/AGENTS.md) in AGENTS.md or CLAUDE.md.

## Upgrade an existing installation

Rerunning the installer adds missing roles but leaves existing instructions unchanged. Back up your local configuration first. Generate a fresh copy for comparison in a temporary home using your adapter.

```bash
preview=$(mktemp -d) && HOME="$preview" bash install.sh codex
printf 'Preview directory %s\n' "$preview"
```

Use `claude` instead of `codex` for Claude Code. Compare the generated files under the preview directory with the same paths under your home directory. Copy missing roles and merge updated role files including permissions, `feature-development/SKILL.md` and global instructions. Preserve local customizations. See [Codex paths](adapters/codex/README.md) or [Claude Code paths](adapters/claude/README.md).

## Verify

Restart the tool and verify it discovers code-explorer, planner, architect, developer and reviewer. Custom agent support depends on the installed version. Try asking it to use the feature-development skill to plan a change and wait for approval. Use sandboxing and CI to enforce limits. Never automatically merge.

For an isolated installer check, run `python3 tests/test_install.py` with Python 3.11+ or an older Python with tomli available. This checks generated files, not runtime discovery.
