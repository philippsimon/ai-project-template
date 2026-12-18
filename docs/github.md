# GitHub setup

Generated projects use GitHub's own features instead of external tools.

| Feature | Where | What it does |
| --- | --- | --- |
| **Projects (v2)** | `bootstrap.sh`, `add-to-project.yml` | Project per repo with Priority / Size / Target date; issues and PRs auto-added (built-in workflow or action with `ADD_TO_PROJECT_PAT`) |
| **Issues** | `.github/ISSUE_TEMPLATE/` | Forms for bug, feature (with acceptance criteria), task; blank issues disabled |
| **Discussions** | `bootstrap.sh` | Enabled; questions are routed there from the issue chooser |
| **Pages** | `docs.yml` | Docs built with Zensical and deployed via `actions/deploy-pages` on every push to `main` |
| **Actions - CI** | `ci.yml` | Hooks job + `make check` + Playwright + Docker build, aggregated into one `CI OK` check |
| **Rulesets** | `bootstrap.sh` | `main`: PR required, squash only, linear history, `CI OK` and `Traceability` required, no force-push/deletion |
| **Issue linking** | `traceability.yml`, `make branch` / `make pr` | Branches, commits and PRs reference their issue (see below) |
| **Releases** | `release-please.yml` | Release PR from Conventional Commits; merge = tag + GitHub Release + `CHANGELOG.md` |
| **Dependabot** | `dependabot.yml` | Weekly grouped updates for actions, uv, npm, Docker with a 7-day cooldown |
| **Code scanning** | `codeql.yml`, `scorecard.yml` | CodeQL for Actions, Python, TypeScript; OpenSSF Scorecard for public repos |
| **Supply chain** | `dependency-review.yml` | Blocks PRs that add vulnerable dependencies |
| **Secret protection** | `bootstrap.sh`, gitleaks hook | Secret scanning + push protection, plus local gitleaks |
| **Codespaces** | `.devcontainer/` | One-click dev environment |
| **Copilot / Claude** | `copilot-setup-steps.yml`, `claude.yml` | Coding agents get the same toolchain; `@claude` in issues/PRs |

## Traceability: issue → branch → commit → pull request

Every change can be traced back to the issue that asked for it.

| Item | Rule | How it is linked on GitHub | Enforced by |
| --- | --- | --- | --- |
| **Issue** | All work starts as an issue | - | Issue forms, Project |
| **Branch** | `<type>/<issue>-<short-description>`, e.g. `feat/42-pdf-export`: lowercase `a-z`, `0-9`, `-`, at most 60 characters, so the name is also a clean URL path (`/tree/feat/42-pdf-export`) | `make branch ISSUE=42` creates it with `gh issue develop`, which lists it under the issue's **Development** section; for branches created any other way, `link-branch.yml` posts a link to the branch on the issue | `pre-push` hook, `Traceability` check |
| **Commit** | Mentions the issue | A `Refs: #42` trailer is added from the branch name; any `#42` in a pushed commit shows up in the issue's timeline | `prepare-commit-msg` hook |
| **Pull request** | Description contains `Closes #42` (or `Refs #42` if it does not finish the issue) | Closing keywords link the PR under the issue's **Development** section and close the issue on merge | `Traceability` check (required by the `main` ruleset) |
| **Commit on `main`** | Squash merge: title = PR title + `(#PR)`, body = PR description | The squash commit links to the PR and, via `Closes #42`, to the issue | Repository settings (`bootstrap.sh`) |

`<type>` is a Conventional Commit type: `feat`, `fix`, `docs`, `chore`, `refactor`, `perf`, `test`, `build`, `ci`, `revert`.
`make branch` picks it from the issue label (`bug` → `fix`, `documentation` → `docs`, `task` → `chore`, else `feat`)
and the description from the issue title; override with `TYPE=` and `NAME=`. `make pr` pushes the branch and opens a
pull request with `Closes #<issue>` already filled in.

!!! note "What GitHub links on its own - and what it does not"
    A branch name alone does **not** link anything: GitHub does not parse `42` out of `feat/42-pdf-export`.
    A branch appears under the issue's *Development* section only if it was created from the issue
    (the *Create a branch* button or `gh issue develop`, which `make branch` uses). A pull request is linked
    through a closing keyword (`Closes`, `Fixes`, `Resolves` + `#42`) in its description, or manually in the
    sidebar. Commit messages that mention `#42` appear in the issue timeline as references; a closing keyword
    in a commit closes the issue when that commit reaches the default branch.

Branches created by automation are exempt from the name rule: `dependabot/…`, `release-please--…` and the
merge queue. Coding agents (`claude/…`, `copilot/…`) may keep their own branch names, but their pull requests
must still reference an issue.

## Hardening defaults

- Workflows declare `permissions: contents: read` at the top and widen per job only where needed.
- All actions are pinned to commit SHAs; Dependabot updates them.
- `actions/checkout` uses `persist-credentials: false`.
- Workflows are linted by **actionlint** and **zizmor** in the git hooks and in CI.
