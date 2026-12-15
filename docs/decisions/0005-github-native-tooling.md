# 0005. GitHub-native tooling

- Status: Accepted · Date: 2026-12-15

## Decision

Prefer GitHub's built-in features: **Dependabot** (not Renovate) with groups and cooldown,
**release-please** for releases, **rulesets** (not legacy branch protection), **Projects v2** for planning,
**Pages** for docs, **CodeQL** + **dependency review** + **secret scanning** for security.

## Consequences

- No extra apps or tokens for the basics; the bootstrap script configures everything via `gh`.
- Some things need a PAT or manual clicks: Projects built-in workflows, and auto-adding items to a
  user-owned project from Actions (`ADD_TO_PROJECT_PAT`).
- Renovate remains an option for teams that need a dependency dashboard or lockfile maintenance.
