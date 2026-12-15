# 0002. AGENTS.md as the single source of agent instructions

- Status: Accepted · Date: 2026-12-15

## Context

Each agent has its own file (`CLAUDE.md`, `.github/copilot-instructions.md`, `.cursorrules` ...).
Maintaining several copies leads to contradictions.

## Decision

`AGENTS.md` (root and per app) holds all instructions. `CLAUDE.md` contains only `@AGENTS.md`.
Copilot reads `AGENTS.md` natively, so no `copilot-instructions.md` is generated. Reusable workflows are
skills in `.claude/skills/`, which both Claude Code and Copilot load.

## Consequences

- One file to review and update; it must stay short (< 200 lines) and current.
- Tool-specific features (permissions, subagents, hooks) still live in `.claude/`.
