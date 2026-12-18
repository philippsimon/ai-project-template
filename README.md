# AI Project Template

An opinionated, batteries-included template for **AI-assisted software projects** on GitHub, with
optional parts for a **web frontend**, a **backend API** and **scripts**. Generated projects are
ready for AI coding agents (Claude Code, GitHub Copilot, Codex, ...) and for human contributors:
spec- and test-first workflow, strict quality gates, and GitHub Projects, Pages, Actions and
security features wired up from day one.

[![CI](https://github.com/philippsimon/ai-project-template/actions/workflows/ci.yml/badge.svg)](https://github.com/philippsimon/ai-project-template/actions/workflows/ci.yml)
[![Docs](https://github.com/philippsimon/ai-project-template/actions/workflows/docs.yml/badge.svg)](https://philippsimon.github.io/ai-project-template/)

**Documentation:** <https://philippsimon.github.io/ai-project-template/> &nbsp;·&nbsp;
**Roadmap:** [GitHub Project](https://github.com/users/philippsimon/projects/2)

## Quick start

```bash
# 1. Generate (asks which parts you need)
uvx copier copy gh:philippsimon/ai-project-template my-project
cd my-project

# 2. Install and verify
make setup && make check

# 3. Commit and create the GitHub side (repo, Pages, Project, labels, rulesets, security)
git add -A && git commit -m "chore: initial commit from ai-project-template"
.github/setup/bootstrap.sh

# Later: pull in template improvements
uvx copier update
```

Requirements: [uv](https://docs.astral.sh/uv/), `make`, `git`, the [GitHub CLI](https://cli.github.com)
and, for the frontend, Node.js 24+ with pnpm. Or use [mise](https://mise.jdx.dev) / the devcontainer.

## What you get

| Area | Always included | Optional parts |
| --- | --- | --- |
| **Project types** | Docs site, task runner, CI | `frontend` (React, Vite, TS) · `backend` (FastAPI) · `scripts` (uv, PEP 723) |
| **AI agents** | `AGENTS.md` (single source) + `CLAUDE.md` import, Claude Code settings, skills (`new-feature`, `adr`, `prompt-change`), reviewer subagent | Claude Code GitHub Action, Copilot coding agent setup |
| **LLM in the product** | Provider abstraction with fake client for tests | Anthropic Claude client, versioned prompts, eval suite (`make eval`) |
| **Quality** | Ruff + mypy strict, Biome + strict TS, pytest / Vitest with coverage gates, Playwright e2e | |
| **Git hooks** | prek/pre-commit: gitleaks, Conventional Commits, actionlint, zizmor, formatters | |
| **GitHub** | Issue forms, PR template, CODEOWNERS, Dependabot (with cooldown), CodeQL, dependency review, release-please, Pages docs, Project auto-add, rulesets via bootstrap script | OpenSSF Scorecard (public repos) |
| **Dev environment** | `mise.toml`, `.editorconfig`, VS Code recommendations | Devcontainer / Codespaces |

## How this repository is organized

```text
copier.yml          # questions and variants
template/           # the project template (Jinja delimiters: [[ ]] and [% %])
tests/render.sh     # renders a variant and runs the generated project's full checks
docs/               # this template's documentation (GitHub Pages)
.github/            # CI renders every variant combination on each PR
```

## Contributing

Ideas and issues are tracked in the GitHub Project. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE)
