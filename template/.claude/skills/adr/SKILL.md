---
name: adr
description: Record an architecture decision (ADR). Use when a significant technical choice is made or changed - a new dependency, service, data store, framework, model/provider or major pattern.
argument-hint: "<decision title>"
---

# Architecture Decision Record

1. Find the next number: list `docs/adr/` and take the highest `NNNN` + 1.
2. Copy `docs/adr/template.md` to `docs/adr/NNNN-<kebab-title>.md`.
3. Fill in context, the options considered (at least two, with honest pros/cons), the decision and its consequences.
   Status starts as `Proposed`; the user sets it to `Accepted`.
4. If it supersedes an earlier ADR, set that one's status to `Superseded by NNNN` and link both ways.
5. Add the ADR to the `nav` in `mkdocs.yml` under "Decisions".
