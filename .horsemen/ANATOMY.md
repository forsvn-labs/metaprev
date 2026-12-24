# Anatomy

The CLI and the [public inspector](https://metaprev.forsvn.com) use the same
Open Graph and X checks. The CLI writes a local report. The Cloudflare Free
Worker sends the report to the browser without saving the URL or report.

## Stack

| ID | Version | Job | Source |
| --- | --- | --- | --- |
| `runtime:bun` | >=1.0 | Run TypeScript and tests. The site needs 1.4.3 or later. | [CLI](../app/package.json), [site](../site/README.md) |
| `manager:bun` | 1 | Install packages in each directory | [CLI](../app/package.json), [site](../site/package.json), [edge](../site/edge/package.json) |
| `runtime:node` | managed | Launch Bun from the npm entry point | [Shim](../app/bin/metaprev.mjs) |
| `manager:npm` | managed | Run the published CLI with npx and publish packages | [Install and release](../app/README.md) |
| `npm:typescript` | 5 \|\| 7 | Check the CLI and site with 5, edge with 7 | [CLI](../app/package.json), [site](../site/package.json), [edge](../site/edge/package.json) |
| `npm:@types/bun` | 1 | Type Bun APIs | [CLI](../app/bun.lock), [site](../site/bun.lock) |
| `npm:image-size` | 2 | Decode image dimensions | [CLI](../app/package.json), [site](../site/package.json) |
| `npm:oxlint` | 1.81.0 | Lint CLI code | [CLI](../app/package.json) |
| `npm:@oxlint/plugins` | 1.81.0 | Support [local rules](../app/tools/oxlint/anti-slop/) | [CLI](../app/package.json) |
| `npm:ipaddr.js` | 1 \|\| 2 | The site uses 2 to classify IP addresses. `proxy-addr` uses 1. | [Site](../site/package.json), [lock](../site/bun.lock#L1487) |
| `npm:zod` | 4 | Validate site data | [Site](../site/package.json) |
| `npm:decap-cms` | 3.17.3 | Edit guides locally | [Site](../site/package.json) |
| `npm:decap-server` | 3.12.0 | Save local edits through the file proxy | [Editor](../site/scripts/cms.ts) |
| `npm:playwright` | 1 | Run Chrome acceptance tests | [Site](../site/package.json) |
| `npm:sharp` | 0.35 | Convert the share artwork to PNG | [Export](../site/scripts/og.ts) |
| `npm:vite` | 8 | Build the static site and Worker | [Build](../site/edge/vite.config.ts) |
| `npm:@cloudflare/vite-plugin` | 2 beta | Connect Vite to Workers | [Edge lock](../site/edge/bun.lock) |
| `npm:cf` | 1.0.0-beta.21 | Generate types, build, and deploy | [Edge commands](../site/edge/package.json) |
| `image:oven/bun` | 1.4.3-debian | Run the optional local container | [Dockerfile](../Dockerfile) |
| `cli:bash` | managed | Run browser checks and the old mirror helper | [Checks](../site/test/), [helper](../scripts/publish-mirror.sh) |
| `cli:agent-browser` | managed | Isolate browser tests by session | [Capacity test](../site/test/capacity-browser.sh) |
| `cli:grep` | managed | Match expected retry text | [Capacity test](../site/test/capacity-browser.sh#L22) |
| `cli:git` | managed | Review content changes and tag releases | [Editor guide](../site/cms/README.md) |
| `cli:publish-public-mirror.sh` | managed | Legacy helper outside this checkout. Do not use for releases. | [Wrapper](../scripts/publish-mirror.sh) |
| `cli:seo` | managed | List search properties after authorization | [Measurement](../site/cms/README.md#measure-the-pilot) |
| `service:cloudflare` | managed | Serve static assets, inspections, and temporary images | [Worker](../site/edge/cloudflare.config.ts) |
| `service:dns` | managed | Screen public host addresses through Cloudflare DNS | [Fetcher](../site/edge/src/free-fetch.ts) |
| `service:target` | managed | Serve the selected page and image | [CLI fetch](../app/src/fetch.ts), [web fetch](../site/edge/src/free-fetch.ts) |
| `service:npm` | managed | Distribute the CLI | [Registry](https://www.npmjs.com/package/@forsvn/metaprev) |
| `service:github` | managed | Host public code, releases, and Sponsors | [Repository](https://github.com/forsvn-labs/metaprev) |
| `service:search-console` | managed | Measure search demand and indexing | [Measurement](../site/cms/README.md#measure-the-pilot) |
| `service:adsense` | managed | Review the site for ads. Ads are off. | [Handoff](PROGRESS.md) |
| `service:drive` | managed | Keep private business records outside Git | [Measurement](../site/cms/README.md#measure-the-pilot) |
| `service:doop` | managed | Review the brand and link preview | [Design](DESIGN.md#surface-map) |

Lock inventories: [CLI](../app/bun.lock), [site](../site/bun.lock), [edge](../site/edge/bun.lock).

## Map

- [CLI entry](../app/bin/metaprev.ts) — read options, fetch the page, print findings, and set the exit code. `app/` is part of this repository.
- [Shared checks](../app/src/) — parse tags, resolve [fallbacks](../app/src/inputs.ts), [validate](../app/src/validate.ts), and [suggest repairs](../app/src/repair.ts).
- [Local report](../app/src/render.ts) — draw cards and crops. [CLI tests](../app/test/) cover the pipeline. The [agent skill](../app/skills/metaprev/SKILL.md) explains the findings.
- [Local site](../site/server.ts) — serve the [form and report](../site/views/home.ts), [guides](../site/data/guides.json), and [assets](../site/public/). The local fetcher pins the public address.
- [Worker](../site/edge/src/index.ts) — handle inspection and image requests. [Admission](../site/edge/src/admission.ts) limits work per instance. The [adapter](../site/lib/inspect-core.ts) calls the shared checks.
- [Site tests](../site/test/) and [edge tests](../site/edge/test/) — check network limits, recovery, and browser behavior.

## How it connects

```mermaid
flowchart LR
  User -->|Local or public URL| CLI
  User -->|Public URL| Worker
  Worker -->|Host name| DNS
  DNS -->|Addresses| Worker
  Worker -->|Screened request| Target
  CLI -->|Page and image request| Target
  Target -->|HTML and image facts| Checks
  Checks -->|CLI findings| Local[Local HTML or JSON]
  Checks -->|Web findings| Report[Browser report]
  Worker -->|Raster image for up to five minutes| Cache
  Cache -->|Image by opaque ID| Report
```

```mermaid
flowchart LR
  Editor -->|Save locally| Decap
  Decap -->|Guide records| JSON
  JSON -->|Validate dates and status| Static[Static site builder]
  Static -->|Pages and sitemap| Vite
  Vite -->|Assets and Worker via cf| Cloudflare
  Maintainer -->|Publish tagged package| npm
  npm -->|Install CLI| Developer
```

| Caller | Destination | Data or action | Account |
| --- | --- | --- | --- |
| Browser | `service:cloudflare` | Submit URL and fetch preview by ID | none |
| Worker | `service:dns` | Resolve host names before fetch | none |
| CLI or web fetcher | `service:target` | Read HTML and image bytes | none |
| `cf` | `service:cloudflare` | Upload public site and Worker | `web` |
| npm CLI | `service:npm` | Publish the tagged package | `release` |
| Maintainer | `service:github` | Create the release | `repo` |
| Guide reader | `service:github` | Follow the optional Sponsors link | none |
| `seo` | `service:search-console` | Read search data | `search` |

The Worker uses native fetch after DNS checks. It cannot pin an address.
Keep network isolation in place. Never add private bindings, origin-trust
headers, or secrets. The free plan limits requests and CPU. Cache entries
can expire early. Keep inspection responses `no-store` and `noindex`.

## Run

Run `bun install` in each package directory before its commands.

- **Start:** In `app/`, run `bun run dev https://example.com --no-open`. Look for the report path. Missing tags can cause exit `1`. In `site/`, run `bun run dev`. Open `http://127.0.0.1:4323` and check for **Check link**.
- **Verify:** In `app/`, run `bun run test`, `bun run lint`, and `bun run typecheck`. In `site/`, run `bun run check:content`, `bun run test`, and `bun run typecheck`. With the server running, run `bun run test:http`. Expect the checks to exit `0`.
- **Ship the site:** In `site/edge/`, run `bun run typecheck`, `PUBLIC_INDEXING=on bun run build`, then `PUBLIC_INDEXING=on bun run deploy`. Deployment rebuilds the assets. Keep date checks in the static build. Confirm the public pages allow indexing and run the [live HTTP checks](../site/README.md#cloudflare-free-deployment).
- **Ship the CLI:** Match the package and entry point versions. Tag `vX.Y.Z`. From the tagged `app/`, check `npm pack --dry-run`, then publish with `npm publish --access public`. Verify `npm view @forsvn/metaprev version` before creating the GitHub release.

## Accounts

These are role labels. Ask the project owner for access. Keep private
locators and credentials outside this public repository.

| Alias | Service ID | Environment | Owner and role | Access route | Credential name |
| --- | --- | --- | --- | --- | --- |
| `web` | `service:cloudflare` | Production | Site operator | Authorized Cloudflare CLI | OAuth |
| `release` | `service:npm` | Public registry | Package publisher | npm login and second factor | npm session |
| `repo` | `service:github` | Public repository | Release maintainer | Repository permissions | GitHub session |
| `search` | `service:search-console` | Public site | Search analyst | `seo auth login` | Google OAuth |
| `ads` | `service:adsense` | Site review | Publisher | AdSense console | Google session |
| `originals` | `service:drive` | Private project | Project owner | Project key below | Google session |
| `design` | `service:doop` | Design review | Design owner | Doop canvas selector | Doop session |

## Sources

- [Originals and exports](BINARY.md#production-artwork) — use the Git files for production. See [design references](BINARY.md#design-references) for the canvas.
- Use the neutral key `forsvn/metaprev` for private project records. The Drive inventory was empty at the 2026-12-02 cleanup.
- Read the [acceptance contract](../site/test/acceptance.md) before changing inspection, the [recovery model](../docs/state-machines.md) before changing limits, and the [messaging contract](../app/docs/messaging-surfaces.md) before changing previews.
- [Verification history](../docs/progress-log.md) — earlier checks and launch attempts.

## Detection notes

| Source | Token | Mapped ID or non-tool | Reason |
| --- | --- | --- | --- |
| [Capacity](../site/test/capacity-browser.sh#L4) | `session` | `cli:agent-browser` | `session id` is an agent-browser subcommand. |
| [Inspection](../site/test/inspection-browser.sh#L6) | `session` | `cli:agent-browser` | `session id` selects the test session. |
| [Self-host](../site/test/self-host-browser.sh#L6) | `session` | `cli:agent-browser` | `session id` selects the test session. |
| [Support](../site/test/support-browser.sh#L4) | `session` | `cli:agent-browser` | `session id` selects the test session. |
