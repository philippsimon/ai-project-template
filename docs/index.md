# AI Project Template

A [Copier](https://copier.readthedocs.io/) template for **AI-assisted projects on GitHub**.
Pick the parts you need - **web frontend**, **backend API**, **scripts** - and get a repository where
humans and AI coding agents follow the same, enforced workflow.

```bash
uvx copier copy gh:philippsimon/ai-project-template my-project
```

## Principles

1. **One source of truth for agents.** `AGENTS.md` holds rules, commands and boundaries; tool-specific files only point to it.
2. **Same gates for humans and agents.** Branch -> PR -> CI -> review. `main` is protected by a ruleset.
3. **Spec and tests first.** Acceptance criteria in issues and `docs/specs/`, failing tests before code.
4. **One command surface.** `make setup | check | dev | eval | docs` locally *and* in CI.
5. **GitHub-native.** Issues, Projects, Pages, Actions, Dependabot, CodeQL, rulesets, releases - no extra SaaS needed.
6. **Prompts are code.** Versioned prompt files, model settings in config, evals before merging changes.
7. **Updatable.** Generated projects pull improvements with `copier update` instead of drifting copies.

## Next

- [Getting started](getting-started.md)
- [Project types](variants.md)
- [GitHub setup](github.md)
- [AI agents & LLM features](ai.md)
