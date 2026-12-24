# metaprev

Check a link before you share it. Developers, authors, and coding agents
can see which Open Graph or X tags a page sends and how to fix a broken card.

## Quick start

1. Open the [free web inspector](https://metaprev.forsvn.com).
2. Enter a public URL such as `https://example.com`. Select **Check link**.
3. Compare the preview with the tags. Fix the first error and check the link again.

For a local page, install [Bun](https://bun.sh/) and run
`npx @forsvn/metaprev http://localhost:3000`. Use your server's port.
The CLI opens an HTML report. Previews cannot predict a platform's cache.

## Run from source

Use Bun on `PATH` and start the page you want to check.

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

Use Bun 1.4.3 or later.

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

## Explore

- [Use a feature](.horsemen/FEATURES.md) · [Read release notes](CHANGELOG.md)
- [Our mission](.horsemen/VISION.md) · [Current work and blockers](.horsemen/PROGRESS.md)
- [How it works](.horsemen/ANATOMY.md) · [Design rules](.horsemen/DESIGN.md) · [Original files](.horsemen/BINARY.md)

## Contributing

Report a problem in [Issues](https://github.com/forsvn-labs/metaprev/issues).
Include a public example, the expected result, and the result you saw.
For a change, run the [checks for that component](.horsemen/ANATOMY.md#run).
Open a pull request with the results.

## License

The [CLI uses the MIT license](app/LICENSE). The [site fonts](site/public/fonts/OFL.txt)
use the SIL Open Font License. The repository has no separate root license.
