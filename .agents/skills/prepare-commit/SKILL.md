---
name: prepare-commit
description: "Prepare copy-pasteable commit messages for only the current task's changes without running git commit or push. Use for $prepare-commit, commit message requests, commit suggestions, and completion reminders."
---

# Prepare Commit

This is the Codex-discoverable wrapper for the shared commit preparation workflow.

When this skill triggers:

1. Read `.claude/skills/prepare-commit/SKILL.md` completely.
2. Treat that file as the source of truth.
3. Follow its procedure exactly and analyze only changes made in the current task.
4. Never run `git commit` or `git push`.
5. Do not duplicate the workflow here. Update only the Claude skill source when the procedure changes.
