# Getting started

## Prerequisites

- [uv](https://docs.astral.sh/uv/) (runs Copier, Python tooling and git hooks)
- `git`, `make`, [GitHub CLI](https://cli.github.com) logged in with the `project` scope:
  `gh auth login -h github.com -s repo,workflow,project,read:org`
- For the frontend: Node.js 24+ and pnpm (or just `mise install`)

## 1. Generate

```bash
uvx copier copy gh:philippsimon/ai-project-template my-project
```

Copier asks for the project name, which **project types** you need (multi-select: frontend, backend, scripts),
the LLM provider and model, license, visibility and optional extras. Answers are saved in `.copier-answers.yml`.

Non-interactive example:

```bash
uvx copier copy --defaults \
  -d project_name="Doc Summarizer" \
  -d 'project_types=["frontend","backend"]' \
  gh:philippsimon/ai-project-template doc-summarizer
```

## 2. Install and verify

```bash
cd my-project
make setup   # installs deps, creates uv.lock / pnpm-lock.yaml, installs git hooks
make check   # lint + type-check + tests, exactly like CI
```

## 3. Publish to GitHub

```bash
git add -A && git commit -m "chore: initial commit from ai-project-template"
.github/setup/bootstrap.sh
```

The bootstrap script is idempotent. It creates the repository and pushes, configures merge settings,
labels, GitHub Pages, Dependabot alerts and security updates, secret scanning with push protection,
private vulnerability reporting, a `main` ruleset (PR + green `CI OK` required), and a GitHub Project
with *Priority*, *Size* and *Target date* fields linked to the repo.

Afterwards, in the project's **Workflows** tab enable *Auto-add to project*, *Item closed* and
*Pull request merged* (these built-in workflows are not available via API), and add Board / Roadmap views.

## 4. Stay up to date

```bash
uvx copier update   # merges template changes since your last update, conflicts shown as diffs
```
