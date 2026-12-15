# Project types

Select any combination when generating. Everything shares one Makefile, one CI workflow and one docs site.

## Web frontend - `apps/frontend`

React + Vite + TypeScript (strict), pnpm, **Biome** (lint + format), **Vitest** + Testing Library with
coverage thresholds, **Playwright** e2e tests. With a backend, Vite proxies `/api` to it and the sample app is
a small chat UI; otherwise a minimal counter app.

## Backend API - `apps/backend`

Python + **FastAPI**, managed with **uv**; Ruff, mypy (strict), pytest with an 80 % coverage gate.
Settings via pydantic-settings (`.env`), `/api/health` and `/api/chat` endpoints, multi-stage non-root
Dockerfile. With an LLM provider: an `LLMClient` protocol, an Anthropic implementation (server-side refusal
fallback, configurable model / effort / max tokens), a fake client for tests, versioned prompt files and an eval suite.

## Scripts - `scripts`

Standalone Python scripts with **PEP 723** inline dependencies - `uv run summarize.py file.txt` works anywhere
without setup. A small uv project provides Ruff, mypy and pytest for developing them.

## Common to all

| | |
| --- | --- |
| Task runner | `make help` - setup, ci-install, lint, format, typecheck, test, check, dev, docs, eval, e2e |
| Docs | Zensical site in `docs/` (architecture, development, AI agents, ADRs, specs) -> GitHub Pages |
| Hooks | prek/pre-commit: whitespace, YAML/JSON/TOML, gitleaks, Conventional Commits, actionlint, zizmor, Ruff/Biome |
| Toolchains | `mise.toml`, `.python-version`, optional devcontainer |

## Planned

More variants are on the [roadmap](roadmap.md), e.g. a TypeScript backend, an MCP server, a data/notebook
workspace and agent (Managed Agents / Agent SDK) projects.
