---
name: feature-development
description: Coordinate specialized agents to implement a feature with planning, approval, tests and independent review.
---
Delegate exploration and planning to planner. Wait for explicit human plan approval. Delegate implementation and tests to developer in the same designated working tree. Delegate independent review to reviewer with requirements, plan, diff and test evidence. On failures or required findings, send feedback to developer and repeat tests and review, at most three revision cycles. Stop on blockers, missing agents or exhausted retries. Do not silently substitute self-review. Report actual results and request approval before commit, push or PR creation. Never auto-merge.
