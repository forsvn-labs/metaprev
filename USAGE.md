# Usage

Check how a page's share card will look, and get evidence-led fixes, before
you share the link.

## Start

- Web: open [metaprev.forsvn.com](https://metaprev.forsvn.com), enter a public URL, and submit.
- CLI: `npx @forsvn/metaprev http://localhost:3000`. Requires Bun on PATH.

## Features

### CLI inspection

`metaprev <url>` fetches the page and its `og:image`, parses Open Graph and X
metadata, validates the image, and opens a local HTML repair workspace. It
works against `localhost` on any framework and port, or a deployed page.

- `--json`: machine-readable output; implies `--no-open`.
- `-o <file>`: write the workspace to a path. `--no-open`: do not open a browser.
- `-k, --insecure`: skip TLS checks. Automatic for `*.localhost`, `*.test`, and `127.0.0.1`.
- `metaprev issues <url>`: only the issue list. `metaprev facts <url>`: only the parsed facts; exits `0` after a successful fetch and parse, whatever the findings.

### Findings

Each issue has a stable `code`, `level` (error, warn, info), `field`,
`impact`, `evidence`, and `fix`. Checks cover required Open Graph fields,
absolute and reachable `og:image`, content type, 1200×630 crop, 5 MB size,
declared versus decoded dimensions, `og:image:alt`, and `twitter:card`.

### CI gate

Exit codes: `0` no errors, `1` at least one error, `2` fetch or usage failure.
Example: `npx @forsvn/metaprev issues https://staging.example.com --json || exit 1`.

### Repair workspace

Representative Facebook, X, LinkedIn, and Discord cards in light and dark;
cover-versus-fit crop evidence; resolved fallbacks; and copy-ready metadata,
a repair brief, or a guarded coding-agent prompt. Messaging previews cover
Messenger, iMessage, Telegram, WhatsApp, and Slack; X Chat is marked unverified.

### Public web inspector

The website inspects public HTTP(S) pages with the same parser and validator.
The HTML form works without JavaScript. Limits: no private networks, sign-in
pages, JavaScript-rendered metadata, or the site's own host; 128 KiB of HTML
head; 1 MiB per image; 20 inspections per minute per IP. Image previews
expire within five minutes. Use the CLI for large or blocked pages.

### Guides and support

Ten server-rendered guides answer Open Graph and delivery questions. Editors
run `bun run cms` in `site/` and follow [the publishing guide](site/cms/README.md).
The footer links to Hung's GitHub Sponsors page. No ads or tracking.

### Agent skill

`app/skills/metaprev/` teaches coding agents to run metaprev and read its
findings. Install steps: [app/README.md](app/README.md#agent-skill).

Full reference: [app/README.md](app/README.md) and [site/README.md](site/README.md).
