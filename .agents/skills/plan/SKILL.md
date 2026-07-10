---
name: plan
description: "Fix intent, related edges, ownership, and acceptance criteria into docs/plan/{{feature}}.md before starting a non-trivial change, without writing code. Use for $plan, /plan compatibility, 계획 세워, 설계부터, and multi-file or new-feature kickoff."
---

# Plan

This is the Codex-discoverable wrapper for the shared planning workflow.

When this skill triggers:

1. Read `.claude/skills/plan/SKILL.md` completely.
2. Treat that file as the source of truth.
3. Follow its procedure exactly, adapting only invocation wording from Claude slash-command style to Codex skill usage.
4. Quote (do not rewrite) the project's `edges.md` and `verification.md` when collecting related edges and acceptance criteria.
5. Do not write code in this step, and do not duplicate the workflow here. Update only the Claude skill source when the procedure changes.
