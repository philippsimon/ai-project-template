# 0004. Zensical for documentation on GitHub Pages

- Status: Accepted · Date: 2026-12-15

## Context

Material for MkDocs entered maintenance mode in November 2025; its authors' successor Zensical reads
`mkdocs.yml` and Markdown unchanged. Alternatives: Astro Starlight, VitePress, Docusaurus (Node-based).

## Decision

Zensical, run via `uvx zensical build` - no Node required for docs, works for every project type,
and a migration back to MkDocs (or forward) is cheap because content is plain Markdown + `mkdocs.yml`.

## Consequences

Zensical is pre-1.0; the docs workflow is simple enough to switch tools if needed.
