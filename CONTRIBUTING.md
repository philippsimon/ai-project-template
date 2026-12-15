# Contributing

1. Pick or open an issue - planning happens in the GitHub Project (Roadmap / Board views).
2. Branch from `main`, make the change in `template/` (and `copier.yml` for new options).
3. Commit, then verify with `tests/render.sh` for the affected variants (see `AGENTS.md`).
4. Open a PR with a Conventional Commit title (`feat(template): ...`, `fix(backend): ...`).
   CI renders all variant combinations and runs each generated project's checks.
5. After merge, release-please prepares a release; the tag is what `copier update` picks up.

Install the hooks for this repo with `uvx prek install`.
