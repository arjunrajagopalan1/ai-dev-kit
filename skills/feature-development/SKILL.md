---
name: feature-development
description: Coordinate specialized agents to implement a feature with planning, approval, tests and independent review.
---

Coordinate named subagents in the same designated working tree. Follow project instructions and preserve unrelated changes. Stop on blockers or missing required agents. Never implement directly or substitute self-review.

1. **Discover.** Classify risk by impact, sensitivity and reversibility. Let `planner` handle routine local exploration. When unfamiliar code, uncertain ownership or cross-module behavior warrants dedicated discovery, first delegate to `code-explorer`. Use targeted mode for a specific path, deep for interacting systems and full for requested onboarding or audits. Skip repository discovery for an empty project.
2. **Plan.** Give `planner` the requirements, constraints and available findings. Request a scoped plan with acceptance checks and documentation impact. Verify behavior in code. Architecture maps aid navigation and ADRs explain past decisions.
3. **Review design.** For consequential changes such as a new system, trust boundary, shared contract, data migration or infrastructure dependency, give `architect` the requirements, evidence and plan. On REVISE, send required changes to `planner` and repeat architecture review until READY, stopping after three unsuccessful revisions. Stop on BLOCKED.
4. **Obtain approval.** Present the plan, meaningful tradeoffs, risks and open questions. Wait for explicit human plan approval for every feature. Return material changes to planning and approval.
5. **Build.** Delegate implementation, tests, self-review and documentation to `developer`. Require an ADR impact assessment and records of consequential decisions made during implementation.
6. **Review.** Give `reviewer` the requirements, approved plan, actual diff including new files, documentation and test evidence. On failed checks or CHANGES_REQUESTED, return findings to `developer`, repeat checks and review, at most three revision cycles. Stop on BLOCKED or exhausted retries. Require passing applicable checks and independent APPROVED before delivery.
7. **Deliver.** Report changes, documentation impact, actual results, unverified behavior and residual risks. Obtain explicit approval before committing, pushing or creating a PR. Never auto-merge.
