---
name: review
description: "Self-review the current change for regression, related edges, scope creep, and ownership before prepare-commit, using edges A/B/C tables, plan acceptance criteria, and verify results. Report findings without editing code. Use for $review, /review compatibility, 리뷰해줘, 커밋 전 점검."
---

# Review

This is the Codex-discoverable wrapper for the shared self-review workflow.

When this skill triggers:

1. Read `.claude/skills/review/SKILL.md` completely.
2. Treat that file as the source of truth.
3. Follow its procedure exactly, adapting only invocation wording from Claude slash-command style to Codex skill usage.
4. This review is self-contained: rely on `edges.md`, `verification.md`, and the plan document. Do not depend on any host-specific built-in review tool; treat such tools as optional enhancement only.
5. Report findings only in this step. Do not silently edit code, and do not duplicate the workflow here. Update only the Claude skill source when the procedure changes.
