---
name: new-feature
description: Implement a new feature spec-first. Use when the user asks for a new feature, endpoint, page or script that is more than a one-line change.
argument-hint: "<issue number or short feature description>"
---

# New feature (spec -> tests -> code)

1. **Understand.** Work needs an issue: read it (`gh issue view <n>`); if there is none, ask the user for one.
   Ask clarifying questions if acceptance criteria are missing - do not guess requirements.
   Start the branch with `make branch ISSUE=<n>` (named `<type>/<n>-<short-description>`, linked to the issue).
2. **Spec.** Copy `docs/specs/_template.md` to `docs/specs/<yyyy-mm-dd>-<slug>.md` and fill in
   problem, acceptance criteria, design notes and test plan. Keep it short. Show it to the user.
3. **Tests first.** Write failing tests that encode the acceptance criteria. Run them and show that they fail
   for the right reason.
4. **Implement** the smallest change that makes the tests pass. Follow the conventions in the nearest `AGENTS.md`.
5. **Verify.** Run `make check`. Fix lint, type and test failures - never by weakening checks.
6. **Document.** Update docs / `AGENTS.md` if behavior or commands changed; add an ADR for significant decisions.
7. **Hand off.** Summarize the change, link the spec, and propose a Conventional Commit PR title.
   `make pr` opens the pull request with `Closes #<n>` in the description.
