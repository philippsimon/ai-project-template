# 0001. Copier instead of a plain GitHub template repository

- Status: Accepted · Date: 2026-12-15

## Context

The template has optional parts (frontend, backend, scripts) and will evolve. GitHub's "Use this template"
copies everything once, cannot ask questions and cannot update projects later; copies drift.

## Options

1. **GitHub template repo + cleanup script** - one click, discoverable; no updates, leftovers in the repo.
2. **Cookiecutter** - questions and conditionals; no built-in update.
3. **Copier** - questions, conditional files, answers file and `copier update` with 3-way merge.

## Decision

Copier, with the template in `template/` and custom Jinja delimiters (`[[ ]]`, `[% %]`) so GitHub Actions
expressions (`${{ }}`) need no escaping.

## Consequences

- Users need `uvx copier` (no install with uv). The GitHub "Use this template" button is not used.
- Releases (git tags) matter: `copier update` moves projects between tags.
- CI must render the template and test the result for each variant combination.
