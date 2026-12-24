# Metaprev playbook

## Start

Open the [web inspector](https://metaprev.forsvn.com). Enter a public URL
and select **Check link**. For a local page, put [Bun](https://bun.sh/) on
`PATH` and use the CLI. The `npx` examples also require npm.

## Features

### Check a public link

1. Enter the full HTTP or HTTPS URL. Select **Check link**.
2. Read the findings. Select **2. Inspect tags** to check the source values.
3. Review **3. Copy repairs**. Replace comments with facts from your page.

**Result:** The report shows the observed tags, image facts, and representative cards.

**Example:** Check `https://example.com` to see how the report handles missing Open Graph tags.

**Tip:** The form works without JavaScript. With JavaScript, use **Copy metadata** or **Copy JSON**.

**Limits:** The inspector cannot read private networks, pages behind sign-in, its own host, or tags added by scripts.
It reads up to 128 KiB of HTML head and 1 MiB per image.

### Recover a missing preview

1. If an image expires, select **Return to URL**. Check the address.
2. If the service asks you to wait, wait for the stated time. Select **Check link** again.

**Result:** The old findings stay available while you decide whether to request a new report.

**Example:** To check the inspector's own site, run `npx @forsvn/metaprev https://metaprev.forsvn.com` instead.

**Tip:** Use the CLI when the public service is busy or the image is too large.

**Limits:** Images can expire before five minutes. Each Worker instance allows four concurrent inspections and 20 checks per IP per minute.

### Request a JSON report

1. Send a `POST` request to `/api/inspect` with a public `url`.
2. Check `ok`. Read `report` for the facts and `html` for the rendered result.

**Result:** A successful request returns HTTP `200` and `"ok":true`. An inspection failure returns `"ok":false` and `error`.

**Example:** `curl -sS --data-urlencode 'url=https://example.com' https://metaprev.forsvn.com/api/inspect`

**Tip:** On `429` or `503`, read `Retry-After` before you retry.

**Limits:** The endpoint rejects cross-site browser requests and URLs longer than 2,048 characters. A successful request can still report broken tags.

### Inspect a local page

1. Start your development server. Copy its URL, including the port.
2. Run `npx @forsvn/metaprev http://localhost:3000` with that URL.
3. Read the terminal summary and open the file shown after `preview →` if the browser did not open.

**Result:** The CLI fetches the page and its image. The HTML workspace shows the findings and repairs.

**Example:** `npx @forsvn/metaprev http://localhost:3000 -o card.html --no-open` writes `card.html` without opening a browser.

**Tip:** Use `--json` for a full report on standard output. Use `-k` or `--insecure` only for a trusted test server with a self-signed certificate.

**Limits:** The CLI skips certificate checks for local development hosts such as `*.localhost`, `*.test`, and `127.0.0.1`. It reads the server's HTML.

### Trace a finding

1. Run `npx @forsvn/metaprev issues https://example.com --json`.
2. Read `level`, `code`, `field`, and `message`. Compare `impact`, `evidence`, and `fix` with the page.
3. Run the `facts` command below to see the values after redirects.

**Result:** `issues` returns an array. `facts` shows `finalUrl`, `status`, `meta`, and image facts, without the issue list.

**Example:** `npx @forsvn/metaprev facts https://example.com --json` shows the parsed metadata. A page without `og:image` produces `missing-og-image` in `issues`.

**Tip:** Fix `error` findings before `warn` and `info`. Compare the declared dimensions with the decoded file.

**Limits:** The [checks](../app/README.md#what-it-checks) cover required tags, image URL, type, size, crop, alt text, and `twitter:card`. The 5 MB size warning and 1200×630 crop target are separate from the web fetch limits.

### Stop a build on errors

1. Start the page in CI or use a reachable staging URL.
2. Run `issues` as a build step. Keep its exit code.

**Result:** Exit `0` means no errors. Exit `1` means at least one error. Exit `2` means a usage, runtime, or fetch failure.

**Example:** `npx @forsvn/metaprev issues http://localhost:3000 --json` prints `[]` when there are no findings.

**Tip:** Save the JSON output to identify the failing field by its stable code.

**Limits:** Warnings do not fail the build. `facts` exits `0` after a successful inspection even when the card has errors.

### Repair a share card

1. Open the CLI report. In **Platform workspace**, compare Facebook, X, LinkedIn, and Discord in **Light** and **Dark**.
2. In **Image inspection**, compare **Cover crop** with **Whole asset**. Check which values came from fallbacks.
3. In **Repair handoff**, review the tags. Select **Copy repair brief** or **Copy agent prompt**.
4. Edit your page. Run the inspection again.

**Result:** The report shows which edges the crop hides and which tags need changes.

**Example:** `npx @forsvn/metaprev https://metaprev.forsvn.com` opens the site's card in the local workspace.

**Tip:** The report theme and the card appearance have separate controls.

**Limits:** Missing facts and local URLs can appear as comments. Verify them before publication. A fix does not clear a platform's cache.

### Compare messaging previews

1. Open **Messaging previews** in a web report or run the CLI from source.
2. Under Telegram, open **Compare a compact media example**.
3. Open **When a preview is unavailable** to compare the URL alone.

**Result:** You see simulations for Messenger, iMessage, Telegram, WhatsApp, and Slack. X Chat shows **Needs live verification**.

**Example:** In `app/`, after `bun install`, run `bun run dev https://metaprev.forsvn.com`.

**Tip:** Open **Sources and integration limits** to check what each example assumes.

**Limits:** No message is sent. The [0.7.0 source tag](https://github.com/forsvn-labs/metaprev/tree/v0.7.0) includes these examples. The npm 0.6.0 package does not.

### Find a guide

1. Open [Guides](https://metaprev.forsvn.com/guides). Choose the field or delivery problem.
2. Follow **What to check**. Compare the example with your page and check the source.

**Result:** Each of the ten guides explains one problem and links back to the inspector.

**Example:** Open `https://metaprev.forsvn.com/guides/og-image` to check the image URL.

**Tip:** For voluntary support, follow the GitHub Sponsors link on a guide or in the footer.

**Limits:** Examples need your page's values. GitHub handles payments. The site has no ad or tracking scripts.

### Edit a guide locally

1. In `site/`, run `bun install` and `bun run cms`. Open `http://127.0.0.1:4340/admin/`.
2. Select **Login**, then **Metaprev content → Guides**. Edit a record and set **Status**.
3. Select **Publish** to save locally. Follow the [review and publication steps](../site/cms/README.md#review-and-publish).

**Result:** The editor updates `site/data/guides.json`. Only validated `published` records enter the next build.

**Example:** `bun run check:content` in `site/` prints the total, published, and draft counts.

**Tip:** Free ports `4340` and `8081` before you start. Stop the editor with Ctrl+C.

**Limits:** Saving does not deploy. Drafts in Git are public.

### Give an agent the inspection skill

1. Install the [bundled skill](../app/skills/metaprev/SKILL.md) in your project with the command below.
2. Ask the agent to check your page and explain the evidence for each proposed fix.

**Result:** The agent has instructions for the local CLI, issue codes, and fallback rules.

**Example:** `npx skills add forsvn-labs/metaprev` starts the project installation.

**Tip:** Use `-g` for a global installation. See the [installation guide](../app/README.md#agent-skill).

**Limits:** The agent still needs Bun and access to the page. Review any suggested copy against the source.
