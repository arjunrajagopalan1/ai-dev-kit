# ai-dev-kit

Shared coding agents and workflows for [Claude Code](adapters/claude/README.md) and [Codex](adapters/codex/README.md). See [setup and upgrades](SETUP.md).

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
