# Contributing

1. Pick or open an issue - planning happens in the GitHub Project (Roadmap / Board views).
2. Branch from `main` as `<type>/<issue>-<short-description>` (e.g. `feat/12-issue-traceability`), ideally with
   `gh issue develop 12 --name feat/12-issue-traceability --checkout` so GitHub links the branch to the issue.
   Make the change in `template/` (and `copier.yml` for new options).
3. Commit, then verify with `tests/render.sh` for the affected variants (see `AGENTS.md`).
4. Open a PR with a Conventional Commit title (`feat(template): ...`, `fix(backend): ...`) and `Closes #<issue>`
   in the description - the `Traceability` check enforces it (see [GitHub setup](docs/github.md)).
   CI renders all variant combinations and runs each generated project's checks.
5. After merge, release-please prepares a release; the tag is what `copier update` picks up.

Install the hooks for this repo with `uvx prek install` (adds the issue trailer to commits and checks branch names on push).
