# ai-dev-kit

Shared coding agents and workflows for [Claude Code](adapters/claude/README.md) and [Codex](adapters/codex/README.md). See [setup and upgrades](SETUP.md).

## Quick start

From the repository root, run the command for your coding tool.

```bash
bash install.sh codex
# For Claude Code, use this instead
bash install.sh claude
```

The installer adds missing agents, skills and global instructions under your home directory. It preserves existing files. For an existing installation, [merge updates manually](SETUP.md#upgrade-an-existing-installation). Restart the tool and verify that it discovers the five agents below.

## Try a feature

Open a project and ask your coding tool to plan a small change.

> Use the feature-development skill to add a CSV export to the orders page. Include only the filtered rows and visible columns. Show me the plan and tests before editing.

The planner defines acceptance checks. For unfamiliar code, the code explorer traces the relevant paths first. An architect reviews consequential designs, such as changes to who can access order data.

Check that the plan covers filters, permissions and empty results. Once you approve it, the developer implements the change and runs the tests. The reviewer checks the diff and test evidence. Committing, pushing and opening a pull request each require explicit approval.

## Agent roles

The [feature workflow](skills/feature-development/SKILL.md) adapts to the impact of each change.

| Agent | Responsibility |
| --- | --- |
| [code-explorer](agents/code-explorer.md) | Investigate unfamiliar paths, interacting systems or an entire repository when needed |
| [planner](agents/planner.md) | Scope the change, risks and acceptance checks |
| [architect](agents/architect.md) | Independently challenge consequential designs before human approval |
| [developer](agents/developer.md) | Implement the approved plan, test and update documentation |
| [reviewer](agents/reviewer.md) | Verify the result against requirements and evidence |

Only the developer edits the working tree. Every feature requires explicit human plan approval and independent review. Use source code to verify current behavior, architecture maps to find it and ADRs to understand historical decisions. Assess documentation impact on every delivery and record significant design decisions.

Use [bug-fix](skills/bug-fix/SKILL.md) for defects and [pr-review](skills/pr-review/SKILL.md) for independent reviews.

## License

[MIT](LICENSE)
