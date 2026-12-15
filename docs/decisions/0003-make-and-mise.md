# 0003. Make as task runner, mise for tool versions

- Status: Accepted · Date: 2026-12-15

## Context

Local commands and CI commands diverge easily. A polyglot repo (Python + TypeScript) needs one entry point.

## Options

`make`, `just`, `mise` tasks, npm scripts, a custom CLI.

## Decision

A `Makefile` is the single command surface (installed everywhere, understood by every agent); CI calls
the same targets. `mise.toml` pins tool versions for those who use mise, but is optional.

## Consequences

Recipes stay thin (they delegate to `uv run` / `pnpm run`). Windows users use WSL or the devcontainer.
