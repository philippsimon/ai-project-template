# 0006. Issue traceability for branches, commits and pull requests

- Status: Accepted · Date: 2026-12-18

## Context

Looking at a commit, a branch or a pull request should tell you which issue asked for it, and the issue should
list all of them. GitHub links these only in some cases: closing keywords in a PR description, `#123` mentions in
commits, and branches created from the issue (`gh issue develop`). A branch *name* alone is never parsed.

## Decision

- Branch names are `<type>/<issue>-<short-description>` (lowercase, URL-safe, max 60 characters).
- `make branch ISSUE=<n>` creates the branch through `gh issue develop`, so it is linked under the issue's *Development* section.
  Branches created another way get a comment with a link on the issue (`link-branch.yml`).
- A `prepare-commit-msg` hook adds a `Refs: #<n>` trailer from the branch name; a `pre-push` hook checks the name.
- A required `Traceability` check fails pull requests whose branch name is invalid or whose description does not reference the issue.
- Squash merges use the PR title and description, so the commit on `main` carries `(#PR)` and `Closes #<n>`.
- Bot branches (Dependabot, release-please, merge queue) are exempt; agent branches (`claude/`, `copilot/`) keep their names but must reference an issue.

All logic is one dependency-free bash script (`.github/scripts/traceability.sh`) shared by hooks, Makefile and CI.

## Consequences

- Rulesets can restrict branch names only on organization plans, so the name rule is enforced by a status check
  and a local hook instead of blocking branch creation.
- Hooks can be skipped locally (`--no-verify`); the required check is the real gate.
- Release PRs opened with `GITHUB_TOKEN` trigger no workflows, so they need an admin merge or `RELEASE_PLEASE_TOKEN`
  (unchanged from before).
