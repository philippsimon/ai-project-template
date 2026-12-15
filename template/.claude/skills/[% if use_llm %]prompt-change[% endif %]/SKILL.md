---
name: prompt-change
description: Change an LLM prompt, model or generation setting safely. Use whenever a file under prompts/, the model id, effort or max tokens is edited.
---

# Prompt / model change

Prompts are code: they are versioned, reviewed and tested.

1. Before editing, run `make eval` once to record the **baseline** (pass/fail per case). This calls the real API
   and costs tokens - ask the user first.
2. If the change is motivated by a bad answer, first add that input as a new case to the eval set
   (`evals/cases.jsonl`) so it can never regress silently.
3. Make the change in the prompt file / settings. Never inline prompts in code.
4. Run `make eval` again and compare with the baseline. Investigate every newly failing case.
5. Run `make check` (unit tests use a fake client and must stay green).
6. In the PR description, include the before/after eval results and the reason for the change.
