# Scripts

Run any script directly - uv installs its inline dependencies on the fly:

```bash
uv run summarize.py ../README.md --max-words 50
```

Develop with `uv sync`, then `uv run pytest`, `uv run ruff check .`, `uv run mypy`.
