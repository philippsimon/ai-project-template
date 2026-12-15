# Security Policy

## Reporting a vulnerability

Please **do not** open a public issue for security problems.
Use GitHub's [private vulnerability reporting](../../security/advisories/new) instead.
You will get an answer within a few working days.

## Practices in this repository

- Secrets live in `.env` (git-ignored) locally and in GitHub Actions secrets in CI.
- `gitleaks` runs as a pre-commit hook; GitHub secret scanning with push protection is enabled.
- Dependabot keeps dependencies and pinned GitHub Actions up to date.
- CodeQL and dependency review run on every pull request.
- Workflows are linted with `zizmor` and `actionlint`; actions are pinned to commit SHAs.
