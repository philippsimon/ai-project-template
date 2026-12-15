"""Versioned prompt files. Load them with `load_prompt(name)`; never inline prompts in code."""

from importlib.resources import files


def load_prompt(name: str) -> str:
    """Return the text of `prompts/<name>.md`."""
    return (files(__package__) / f"{name}.md").read_text(encoding="utf-8").strip()
