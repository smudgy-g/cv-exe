# CV.exe

CV.exe generates tailored, ATS-friendly CVs and cover letters in French or English from a job ad and candidate profile.
It uses SvelteKit, Neon Postgres and Auth, and OpenRouter.

## Commands

```sh
bash .factory/sandbox-setup.sh
pnpm install
pnpm dev
pnpm run check
pnpm test
pnpm build
pnpm db:migrate
```

## Layout

- `src/routes/` — SvelteKit pages and API endpoints.
- `src/lib/` — shared logic, rendering, browser helpers and server modules.
- `migrations/` — database schema migrations.
- `scripts/` — database migration runner.
- `static/` — static assets.
- `.factory/` — Flowline configuration, acceptance scripts and project docs.
- `.vscode/` — editor recommendations.

## Tests

Unit tests use Vitest and live alongside their modules as `*.test.ts` files.

## Project references

- `.factory/docs/context.md` — project terminology.
- `.factory/docs/primitives.yaml` — reusable building blocks.
- `.factory/docs/adrs/` — architectural decisions, when present.
