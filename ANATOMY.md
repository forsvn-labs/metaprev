# Anatomy

A Bun TypeScript CLI published to npm as `@forsvn/metaprev`, plus a public web
inspector on a Cloudflare Free Worker at [metaprev.forsvn.com](https://metaprev.forsvn.com).
This repository is public. `app/` is a subtree, not a separate repository.

## Stack

- CLI: TypeScript on Bun, with a Node shim (`app/bin/metaprev.mjs`). One runtime dependency, `image-size`. Users need Bun on PATH.
- Web: server-rendered HTML from `site/server.ts` (Bun) for local runs; Zod and `ipaddr.js` guard input and addresses.
- Hosting: Cloudflare Workers Free and static assets (`site/edge/`, `cf` CLI). No Containers, database, or paid bindings. The root `Dockerfile` is for local or container users only.
- Content: guide records in `site/data/guides.json`, edited in a local Decap CMS.

## Map

- `app/src/`: fetch, parse, fallback resolution (`inputs.ts`), validation and issue codes, repairs, HTML workspace, messaging previews.
- `app/test/`: CLI and pipeline regressions. `app/skills/metaprev/`: bundled agent skill.
- `site/lib/`: public-URL policy, DNS-pinned fetch, shared inspection adapter (`inspect-core.ts`), page shell.
- `site/edge/`: the Worker, its admission slots, cache deadlines, and tests.
- `site/views/`, `site/data/`, `site/public/`: website pages, guide records, assets.
- `site/test/`: security contract, HTTP and browser acceptance, capacity and self-host fixtures.
- `docs/state-machines.md`: deployed lifecycle model, recovery limits, rollback.

## How it connects

1. The CLI and website share one parser and validator from `app/src/`.
2. The website checks the URL and DNS, reads the HTML head, then fetches and decodes the image.
3. The Worker keeps images under opaque IDs in the edge cache for up to five minutes. Reports and URLs are not stored.
4. `site/scripts/static.ts` exports the public pages that the Worker serves.

## Run

- CLI dev: `cd app && bun install && bun run dev <url> --no-open`
- CLI test: `bun run test`, `bun run lint`, `bun run typecheck` in `app/`.
- Site dev: `cd site && bun install && bun run dev`, then open `http://127.0.0.1:4323`.
- Site test: `bun run test`, `bun run typecheck`, `bun run test:http` in `site/` with the server running.
- Ship web: in `site/edge/`, `bun run typecheck`, then `PUBLIC_INDEXING=on bun run build` and `PUBLIC_INDEXING=on bun run deploy`.
- Ship CLI: tag `vX.Y.Z` and publish to npm. `scripts/publish-mirror.sh` is an old helper.
- Read [site/test/acceptance.md](site/test/acceptance.md) before you change URL inspection or network policy, and [app/docs/messaging-surfaces.md](app/docs/messaging-surfaces.md) before you change messaging previews.

## Sources

- Google Drive project `forsvn/metaprev`: platform references, source images, compatibility research, review captures. Open `OPEN THIS.md` first. Access: Hung's personal account; resolve with `python3 drive_projects.py forsvn/metaprev` in the private tools repository.
- Cloudflare: Worker `metaprev-free` on Workers Free, domain `metaprev.forsvn.com`. Access: the FORSVN account through Executor, or the owner's local Cloudflare CLI OAuth login. No paid upgrade is approved.
- AdSense publisher account for the parent domain. Access: Hung's Google account. Ads are off.
- npm: [@forsvn/metaprev](https://www.npmjs.com/package/@forsvn/metaprev).
- [docs/progress-log.md](docs/progress-log.md): dated verification history.

## Gotchas

- Keep folder IDs, mounted paths, and credentials out of this public repository.
- `cf deploy` rebuilds assets. Without `PUBLIC_INDEXING=on` on deploy, the live site becomes noindex.
- Worker request guards are per isolate, not global. Workers Free CPU and request ceilings can stop inspections.
- The Worker uses native fetch without DNS pinning; Workers network isolation is part of the safety boundary. Never add private-network bindings, origin-trust headers, or secrets to it.
- Date checks must run at build time. A module-level date check failed Cloudflare's startup clock.
- Inspection responses must stay `no-store` and `noindex`.
