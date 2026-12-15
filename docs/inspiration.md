# Inspiration & research

## Lessons from earlier projects

A review of earlier personal and work projects (AI tooling, architecture tools, web apps) shaped several choices:

| Observation | Consequence in this template |
| --- | --- |
| Multi-agent workflow files (agents, scoped instructions, prompt files, task files) worked well, but hand-copied copies drifted apart | Distribute via Copier with `copier update`; keep one `AGENTS.md` |
| An `AGENTS.md` with "spec first, show failing tests, keep coverage, judge by exit codes" made agents reliable | Adopted in `AGENTS.md` and the `new-feature` skill |
| Single-purpose agents that call deterministic scripts beat free-form edits | Skills point to `make` targets; scripts variant encourages small tools |
| Lint configs that ignore real errors and type checkers with checks disabled hid bugs | Ruff with a broad rule set, mypy strict, strict TypeScript from the start |
| Git hooks that run full builds and `git add .` silently committed unrelated files | Fast, non-mutating-by-surprise hooks via prek; full checks in CI |
| Poetry + `requirements.txt` side by side got out of sync | uv only, lockfiles committed, `--locked` in CI |
| Generated artifacts (coverage, reports, temp files) committed to repos | Comprehensive `.gitignore`, reports as CI artifacts |
| Prompt versions stored as `prompt_3.md`, `prompt_4.md` | Prompts versioned by git, changes gated by evals |
| Dockerfiles with build tools in the final image and poor layer caching | Multi-stage uv Dockerfile, cached dependency layer, non-root user |
| Missing `.env` samples and no devcontainers | `.env.example` + validated settings; optional devcontainer |
| Auto-approve settings for agent terminal commands | Explicit allow-list for safe commands, deny-list for secrets |

## External references

- [AGENTS.md](https://agents.md) and [Claude Code memory docs](https://code.claude.com/docs/en/memory) - single instruction file, `@AGENTS.md` import
- [Agent Skills](https://docs.github.com/en/copilot/concepts/agents/about-agent-skills) - skills shared by Claude Code and Copilot
- [Copilot coding agent environment](https://docs.github.com/en/copilot/how-tos/use-copilot-agents/coding-agent/customize-the-agent-environment)
- [Claude Code GitHub Actions](https://code.claude.com/docs/en/github-actions)
- [fastapi/full-stack-fastapi-template](https://github.com/fastapi/full-stack-fastapi-template) - backend/frontend split
- [pawamoy/copier-uv](https://github.com/pawamoy/copier-uv), [jlevy/simple-modern-uv](https://github.com/jlevy/simple-modern-uv) - Copier + uv templates built for updates
- [DiamondLightSource python-copier-template](https://diamondlightsource.github.io/python-copier-template/) - why Copier for long-lived templates
- [scientific-python/cookie](https://github.com/scientific-python/cookie) - repo review checklists
- [zizmor](https://docs.zizmor.sh/), [OpenSSF Scorecard](https://github.com/ossf/scorecard) - workflow and supply-chain security
- [Zensical](https://zensical.org) - successor of Material for MkDocs
- [uv + dependency bots](https://docs.astral.sh/uv/guides/integration/dependency-bots/)
