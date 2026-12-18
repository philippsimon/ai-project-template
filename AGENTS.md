# AGENTS.md - ai-project-template

This repository is a [Copier](https://copier.readthedocs.io/) template. `copier.yml` defines the questions;
everything under `template/` is rendered into new projects.

## Key facts

- Jinja delimiters are customized because GitHub Actions uses `${{ }}`:
  variables `[[ var ]]`, blocks `[% if x %]...[% endif %]`, comments `[# #]`.
  Only files ending in `.jinja` are rendered; other files are copied verbatim (file *names* are always rendered).
- Never write `[[%` (it starts a variable) - put a space: `[ [%`.
- Optional parts are conditional paths, e.g. `template/apps/[% if include_backend %]backend[% endif %]/`.
- Computed flags (`include_frontend`, `include_backend`, `include_scripts`, `include_python`, `use_llm`) are defined at the bottom of `copier.yml`.
- Generated files must pass the generated project's own hooks (end-of-file, trailing whitespace, ruff, biome, zizmor).
  Watch blank lines produced by `[% endif %]` at the end of files.

## Verify every change

```bash
tests/render.sh full -d 'project_types=["frontend","backend","scripts"]'
tests/render.sh backend
tests/render.sh scripts-no-llm -d 'project_types=["scripts"]' -d llm_provider=none
uvx prek run --all-files
```

`tests/render.sh` renders the *committed* state (`--vcs-ref=HEAD`) - commit (or amend) before running it.
CI runs the same matrix (`.github/workflows/ci.yml`). Add a matrix entry for new options.

## Conventions

- Every change has an issue: branch `<type>/<issue>-<short-description>`, PR description `Closes #<issue>`
  (enforced by `.github/workflows/traceability.yml`; the script lives in `template/.github/scripts/` and is symlinked).
- Conventional Commits; release-please creates releases. Tags are what `copier update` uses, so every user-visible change must land via a release.
- Pin GitHub Actions to full commit SHAs with a `# vX.Y.Z` comment.
- Record design decisions as ADRs in `docs/decisions/`.
