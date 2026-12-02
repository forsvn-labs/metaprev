# metaprev

Inspect Open Graph metadata before sharing a page. Use the local CLI or [the free web app](https://metaprev.forsvn.com).

- [VISION.md](VISION.md): intended users, outcomes, and scope.
- [USAGE.md](USAGE.md): what the CLI and website do, and how to use them.
- [PROGRESS.md](PROGRESS.md): shipping, next, and shipped work.
- [ANATOMY.md](ANATOMY.md): architecture, repository map, and external sources.

## Run from source

Requires Bun on PATH.

```bash
cd app
bun install
bun run dev http://localhost:3000 --no-open
bun run test
bun run lint
bun run typecheck
```

For the published CLI, use `npx @forsvn/metaprev <url>` with Bun installed.
[app/README.md](app/README.md) covers usage and CI exit codes;
[CHANGELOG.md](CHANGELOG.md) links the versioned release history.

## Run the website

```sh
cd site
bun install
bun run dev
```

Open `http://127.0.0.1:4323`. [site/README.md](site/README.md) covers the public URL
inspector, limits, verification, and host configuration. The website is separate
from the published CLI. The free public site includes ten guides and a GitHub Sponsors link.
To edit guides, run `bun run cms` from `site/` and follow
[the publishing guide](site/cms/README.md). The CMS is local; ads and daily publishing
automation are not configured.
