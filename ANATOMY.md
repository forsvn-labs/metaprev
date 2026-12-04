# Anatomy

A Bun TypeScript CLI published to npm as `@forsvn/metaprev`, plus a public web
inspector on a Cloudflare Free Worker at [metaprev.forsvn.com](https://metaprev.forsvn.com).
This repository is public. `app/` is a subtree, not a separate repository.

## Stack

- CLI: TypeScript 5 on Bun 1, with a Node shim (`app/bin/metaprev.mjs`). One runtime dependency, `image-size` 2. Users need Bun on PATH.
- Web: server-rendered HTML from `site/server.ts` on Bun 1.4.3+; Zod 4 and `ipaddr.js` 2 guard input and addresses.
- Hosting: Cloudflare Workers Free and static assets, built with Vite 8, TypeScript 7, and the `cf` 1.0 beta CLI in `site/edge/`. No Containers, database, or paid bindings.
- Container: the root `Dockerfile` pins `oven/bun:1.4.3-debian` for local or container users only. It is not deployed.
- Content: guide records in `site/data/guides.json`, edited in a local Decap CMS 3. Browser checks use Playwright 1.

## Map

- `app/src/`: fetch, parse, fallback resolution (`inputs.ts`), validation and issue codes, repairs, HTML workspace, messaging previews.
- `app/test/`: CLI and pipeline regressions. `app/skills/metaprev/`: bundled agent skill.
- `site/lib/`: public-URL policy, DNS-pinned fetch, shared inspection adapter (`inspect-core.ts`), page shell.
- `site/edge/`: the Worker, its admission slots, cache deadlines, and tests.
- `site/views/`, `site/data/`, `site/public/`: website pages, guide records, assets.
- `site/test/`: security contract, HTTP and browser acceptance, capacity and self-host fixtures.
- `docs/state-machines.md`: deployed lifecycle model, recovery limits, rollback.

## How it connects

```mermaid
flowchart LR
  User["Developer or agent"] --> CLI["CLI<br>app/bin/metaprev.ts"]
  CLI --> CFetch["Fetch<br>app/src/fetch.ts"]
  CFetch --> Page[("Target page and og:image")]
  CLI --> Rules["Parse, inputs, validate<br>app/src/"]
  CLI --> Report["Local HTML workspace and repairs<br>app/src/render.ts, repair.ts"]
  Visitor["Web visitor"] --> Static["Static pages and guides<br>site/scripts/static.ts"]
  Visitor --> Worker["Cloudflare Worker<br>site/edge/src/index.ts"]
  Worker --> Policy["URL and DNS policy<br>site/lib/url-policy.ts"]
  Policy --> WFetch["Bounded fetch<br>site/edge/src/free-fetch.ts"]
  WFetch --> Page
  Worker --> Core["Adapter<br>site/lib/inspect-core.ts"]
  Core --> Rules
  Worker --> Cache[("Edge cache<br>images, 5 min")]
```

The Worker stores no reports or submitted URLs. Image IDs are opaque and can expire early.

## Run

- CLI dev: `cd app && bun install && bun run dev <url> --no-open`
- CLI test: `bun run test`, `bun run lint`, `bun run typecheck` in `app/`.
- Site dev: `cd site && bun install && bun run dev`, then open `http://127.0.0.1:4323`.
- Site test: `bun run test`, `bun run typecheck`, `bun run test:http` in `site/` with the server running.
- Ship web: in `site/edge/`, `bun run typecheck`, then `PUBLIC_INDEXING=on bun run build` and `PUBLIC_INDEXING=on bun run deploy`.
- Ship CLI: tag `vX.Y.Z` and publish to npm. `scripts/publish-mirror.sh` is an old helper.
- Read [site/test/acceptance.md](site/test/acceptance.md) before you change URL inspection or network policy, and [app/docs/messaging-surfaces.md](app/docs/messaging-surfaces.md) before you change messaging previews.

## Sources

- Google Drive project `forsvn/metaprev`: platform references, source images, compatibility research, review captures. Open `OPEN THIS.md` first. Access: the owner's authorized account; resolve with `python3 drive_projects.py forsvn/metaprev` in the private tools repository.
- Cloudflare: Worker `metaprev-free` on Workers Free, domain `metaprev.forsvn.com`. Access: the FORSVN account through Executor, or the owner's local Cloudflare CLI OAuth login. No paid upgrade is approved.
- AdSense publisher account for the parent domain. Access: the owner's authorized account. Ads are off.
- Designs: Doop canvas "Metaprev" (Executor app `doop-design`). Rules in [DESIGN.md](DESIGN.md) and [TASTE.md](TASTE.md).
- npm: [@forsvn/metaprev](https://www.npmjs.com/package/@forsvn/metaprev).
- [docs/progress-log.md](docs/progress-log.md): dated verification history.

## Gotchas

- Keep folder IDs, mounted paths, and credentials out of this public repository.
- `cf deploy` rebuilds assets. Without `PUBLIC_INDEXING=on` on deploy, the live site becomes noindex.
- Worker request guards are per isolate, not global. Workers Free CPU and request ceilings can stop inspections.
- The Worker uses native fetch without DNS pinning; Workers network isolation is part of the safety boundary. Never add private-network bindings, origin-trust headers, or secrets to it.
- Date checks must run at build time. A module-level date check failed Cloudflare's startup clock.
- Inspection responses must stay `no-store` and `noindex`.
