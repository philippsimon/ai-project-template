# GitHub setup

Generated projects use GitHub's own features instead of external tools.

| Feature | Where | What it does |
| --- | --- | --- |
| **Projects (v2)** | `bootstrap.sh`, `add-to-project.yml` | Project per repo with Priority / Size / Target date; issues and PRs auto-added (built-in workflow or action with `ADD_TO_PROJECT_PAT`) |
| **Issues** | `.github/ISSUE_TEMPLATE/` | Forms for bug, feature (with acceptance criteria), task; blank issues disabled |
| **Discussions** | `bootstrap.sh` | Enabled; questions are routed there from the issue chooser |
| **Pages** | `docs.yml` | Docs built with Zensical and deployed via `actions/deploy-pages` on every push to `main` |
| **Actions - CI** | `ci.yml` | Hooks job + `make check` + Playwright + Docker build, aggregated into one `CI OK` check |
| **Rulesets** | `bootstrap.sh` | `main`: PR required, squash only, linear history, `CI OK` required, no force-push/deletion |
| **Releases** | `release-please.yml` | Release PR from Conventional Commits; merge = tag + GitHub Release + `CHANGELOG.md` |
| **Dependabot** | `dependabot.yml` | Weekly grouped updates for actions, uv, npm, Docker with a 7-day cooldown |
| **Code scanning** | `codeql.yml`, `scorecard.yml` | CodeQL for Actions, Python, TypeScript; OpenSSF Scorecard for public repos |
| **Supply chain** | `dependency-review.yml` | Blocks PRs that add vulnerable dependencies |
| **Secret protection** | `bootstrap.sh`, gitleaks hook | Secret scanning + push protection, plus local gitleaks |
| **Codespaces** | `.devcontainer/` | One-click dev environment |
| **Copilot / Claude** | `copilot-setup-steps.yml`, `claude.yml` | Coding agents get the same toolchain; `@claude` in issues/PRs |

## Hardening defaults

- Workflows declare `permissions: contents: read` at the top and widen per job only where needed.
- All actions are pinned to commit SHAs; Dependabot updates them.
- `actions/checkout` uses `persist-credentials: false`.
- Workflows are linted by **actionlint** and **zizmor** in the git hooks and in CI.
