# Frontend (apps/frontend) - agent notes

React + Vite + TypeScript, managed with pnpm. Root `AGENTS.md` rules apply.

- Scripts: `pnpm run lint|format|typecheck|test|e2e|build`. Add deps with `pnpm add` (`-D` for tooling).
- Components are function components in `src/`, tests next to them as `*.test.tsx` (Vitest + Testing Library).
  Query by role/label like a user would; avoid test ids unless there is no accessible handle.
- Network calls go through small typed modules (e.g. `src/api.ts`); mock `fetch` in unit tests,
  use `page.route` in Playwright e2e tests (`e2e/`).
- Biome is the linter and formatter - don't hand-format; strict TypeScript, no `any`.
- Accessibility is part of "done": labelled inputs, semantic elements, keyboard reachable.
