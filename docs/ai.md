# AI agents & LLM features

## Agent configuration in generated projects

| File | Purpose |
| --- | --- |
| `AGENTS.md` (+ one per app) | Single source of truth: layout, commands, workflow, conventions, *Always / Ask first / Never* boundaries |
| `CLAUDE.md` | `@AGENTS.md` - Claude Code imports the shared file instead of duplicating it |
| `.claude/settings.json` | Allows the `make` / test / lint commands, denies reading `.env` files and force-pushes |
| `.claude/skills/new-feature` | Spec -> failing tests -> implementation -> `make check` -> PR |
| `.claude/skills/adr` | Write an Architecture Decision Record |
| `.claude/skills/prompt-change` | Baseline evals, change prompt/model, compare, document in PR |
| `.claude/agents/reviewer.md` | Read-only review subagent (correctness, tests, security, conventions) |
| `.github/workflows/claude.yml` | `@claude` in issues and PRs (trusted authors only) |
| `.github/workflows/copilot-setup-steps.yml` | Preinstalls the toolchain for the Copilot coding agent |

Skills live in `.claude/skills/`, which GitHub Copilot reads as well, so both agents share them.

## LLM features in the product

- **Provider abstraction:** application code depends on an `LLMClient` protocol; tests inject a fake.
- **Anthropic client:** official SDK, model / effort / max tokens from env (`LLM_*`), server-side refusal
  fallback enabled, refusals and API errors mapped to clear errors (HTTP 502).
- **Prompts as files:** `src/api/prompts/*.md`, loaded by name, reviewed like code.
- **Evals:** `evals/cases.jsonl` + pytest marker `eval`; `make eval` runs them against the real model.
  Unit tests never touch the network. Grow the case set from every bad answer you see.
- **Secrets:** `.env` locally (git-ignored, agents may not read it), Actions secrets in CI.

## Recommended next steps for LLM-heavy projects

- Add a scheduled eval workflow (nightly) with a repository secret, and a small eval gate on PRs that touch prompts.
- Add tracing with OpenTelemetry (GenAI semantic conventions are still in development - pin versions).
- Consider promptfoo, Inspect AI or DeepEval once the eval set outgrows a JSONL file.
