---
name: update-docs
description: "Synchronize repository docs after code behavior, structure, or contract changes. Use for $update-docs, /update-docs compatibility, docs sync, 문서 갱신, 문서화해줘, docs 업데이트, and code-change documentation requests. This Codex wrapper delegates to .claude/skills/update-docs/SKILL.md as the source of truth."
---

# Update Docs

This is the Codex-discoverable wrapper for the Claude workflow skill.

When this skill triggers:

1. Read `.claude/skills/update-docs/SKILL.md` completely.
2. Treat that Claude skill file as the source of truth.
3. Follow its procedure exactly, adapting only invocation wording from Claude slash-command style to Codex skill usage.
4. Do not duplicate or reinterpret the update-docs workflow here. If the workflow changes, update only `.claude/skills/update-docs/SKILL.md`.

Use this wrapper so Claude Code and Codex share one maintained workflow while Codex can still auto-discover `$update-docs`.
