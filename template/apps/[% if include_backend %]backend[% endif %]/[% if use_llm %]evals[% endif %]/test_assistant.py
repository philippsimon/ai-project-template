"""LLM evals: run the real model on a small, versioned case set.

Skipped unless RUN_EVALS=1 (they cost tokens). Run with `make eval`. Grow `cases.jsonl` whenever
you find a bad answer in the wild - every bug becomes a regression case. For larger suites
consider promptfoo, Inspect AI or DeepEval, and a scheduled (nightly) eval workflow.
"""

import json
import os
from pathlib import Path
from typing import Any

import pytest

from api.config import Settings
from api.llm import AnthropicClient, ChatMessage
from api.prompts import load_prompt

CASES = [
    json.loads(line)
    for line in (Path(__file__).parent / "cases.jsonl").read_text().splitlines()
    if line.strip()
]

pytestmark = [
    pytest.mark.eval,
    pytest.mark.skipif(os.environ.get("RUN_EVALS") != "1", reason="set RUN_EVALS=1 to run evals"),
]


@pytest.mark.asyncio
@pytest.mark.parametrize("case", CASES, ids=[c["id"] for c in CASES])
async def test_case(case: dict[str, Any]) -> None:
    client = AnthropicClient(Settings())
    reply = (
        await client.complete(
            system=load_prompt("assistant"),
            messages=[ChatMessage(role="user", content=case["input"])],
        )
    ).lower()

    for needle in case.get("must_contain", []):
        assert needle in reply, f"expected {needle!r} in {reply!r}"
    if any_of := case.get("must_contain_any"):
        assert any(n in reply for n in any_of), f"expected one of {any_of} in {reply!r}"
