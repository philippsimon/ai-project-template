# Scripts - agent notes

Standalone automation scripts. Root `AGENTS.md` rules apply.

- One script per file, with a PEP 723 header (`# /// script`) listing its own dependencies,
  so `uv run <script>.py` works without any setup. Keep the header in sync with `pyproject.toml`.
- Structure: pure, testable functions + a thin `main()` using `argparse`. Exit with a non-zero code on failure.
- Tests in `tests/test_<script>.py` (pytest). Never call real external services in unit tests.
- Scripts must be idempotent and safe to re-run; support `--dry-run` for anything that changes state.
