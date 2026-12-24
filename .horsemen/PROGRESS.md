# Progress

## 2026-12-13

**Shipped:** Nothing shipped today. The project records now include a playbook and a map of the production artwork.
The owner approved the [vision](VISION.md#what-we-choose) and the [decisions](DESIGN.md#decisions) on the surface map, the Doop font fallback, and ads on guides only after AdSense approval.

**For people:** You can use the public inspector or install the CLI from npm.
For messaging previews in the CLI, use the 0.7.0 source. npm still serves 0.6.0.

**Next:** The site operator will check reliability and availability on the free plan.
The release maintainer can publish from `app/` at `v0.7.0`, verify npm, and create the GitHub release.

**Blocked:** The publisher must complete npm verification. The owner must reconnect search measurement before we can record search demand, indexing, and AI citations.
Google verified the parent domain. AdSense review is pending. Ads stay off.

**Proof:** [Playbook](FEATURES.md) · [Artwork](BINARY.md#production-artwork) · [npm version](https://registry.npmjs.org/@forsvn%2fmetaprev/latest) · [Source tag](https://github.com/forsvn-labs/metaprev/tree/v0.7.0)

### Before ads

The site operator must add the sitemap and inspection and API exclusions to
the managed `robots.txt`. Check publisher crawler access and update the
privacy disclosure. Choose [positions on guide pages](DESIGN.md#open-questions) that fit the print proof design.
Keep inspection reports free of ads.
Start from the October [guide-only ads branch](https://github.com/forsvn-labs/metaprev/tree/codex/ads-launch-20261026)
(closed #11). It is untested and 36 commits behind `main`.
The [bounded transfer and metadata check branch](https://github.com/forsvn-labs/metaprev/tree/codex/metaprev-quality-20261026)
(closed #12) is a separate untested starting point.

### Backlog

- Test clearer voluntary support text on guides when traffic data is available.
- Consider remote CMS authorization and daily publication. See the [current manual steps](../site/cms/README.md).
- Compare [messaging previews](FEATURES.md#compare-messaging-previews) with live clients.

## 2026-12-07

**Shipped:** The 0.7.0 CLI source tag includes messaging previews and faster checks. The package was not published to npm.

**For people:** You can run the tagged source to compare message layouts before you share a link.

**Next:** The publisher needs to publish the package and create a GitHub release.

**Blocked:** The publisher must complete npm verification.

**Proof:** [Tag](https://github.com/forsvn-labs/metaprev/tree/v0.7.0) · [Publication status](https://github.com/forsvn-labs/metaprev/pull/25) · [Try it](FEATURES.md#compare-messaging-previews)

## 2026-12-04

**Shipped:** Internal design records now cover the site colors, type, mark, and link preview.

**For people:** Contributors can compare the production artwork with the Brand and Marketing pages in Doop.

**Next:** Not recorded

**Blocked:** Not recorded

**Proof:** [Design records](https://github.com/forsvn-labs/metaprev/pull/20) · [Design references](BINARY.md#design-references)

## 2026-11-11

**Shipped:**

- The web inspector explains why it cannot check its own host.
- You can see when to retry a busy service and recover an expired preview. All ten guides link to GitHub Sponsors.
- The inspector limits work on malformed pages and stops work after cancellation.

**For people:** You can keep reading the findings when the image is unavailable. Only you can start a new check.

**Next:** Not recorded

**Blocked:** Not recorded

**Proof:**

- [PR #17](https://github.com/forsvn-labs/metaprev/pull/17) · [Live check](https://github.com/forsvn-labs/metaprev/commit/cb47b27) · [Try it](FEATURES.md#recover-a-missing-preview)
- [PR #16](https://github.com/forsvn-labs/metaprev/pull/16) · [Acceptance](https://github.com/forsvn-labs/metaprev/commit/e4fafc9) · [Try it](FEATURES.md#recover-a-missing-preview) · [Try it](FEATURES.md#find-a-guide)
- [PR #15](https://github.com/forsvn-labs/metaprev/pull/15) · [Deployment](https://github.com/forsvn-labs/metaprev/commit/16f0f02) · [Try it](FEATURES.md#check-a-public-link)

## 2026-11-07

**Shipped:**

- The public web inspector went live on Cloudflare Free.
- The inspector reads the head without waiting for the full page and compresses JSON reports.
- The guide library reached ten articles. Editors gained a local editor. Readers gained a GitHub Sponsors link.

**For people:** You can check a public link without installing the CLI and find a guide for the field that failed.

**Next:** Not recorded

**Blocked:** Not recorded

**Proof:**

- [Public site](https://metaprev.forsvn.com) · [Try it](FEATURES.md#check-a-public-link)
- [Faster inspection](https://github.com/forsvn-labs/metaprev/commit/3a5f0a8) · [Try it](FEATURES.md#request-a-json-report)
- [PR #13](https://github.com/forsvn-labs/metaprev/pull/13) · [PR #14](https://github.com/forsvn-labs/metaprev/pull/14) · [Deployment](https://github.com/forsvn-labs/metaprev/commit/b49e94a) · [Try it](FEATURES.md#find-a-guide) · [Try it](FEATURES.md#edit-a-guide-locally)

## 2026-10-26

**Shipped:** Messaging previews merged into the report source.

**For people:** You can compare five simulated layouts locally. X Chat still needs a live check.

**Next:** Compare simulations with live clients.

**Blocked:** Not recorded

**Proof:** [PR #9](https://github.com/forsvn-labs/metaprev/pull/9) · [Try it](FEATURES.md#compare-messaging-previews)

## 2026-10-24

**Shipped:** The website source merged.

**For people:** You could run the inspector locally. The public site was not live yet.

**Next:** Not recorded

**Blocked:** Not recorded

**Proof:** [PR #7](https://github.com/forsvn-labs/metaprev/pull/7) · [Try it](FEATURES.md#check-a-public-link)

## 2026-09-19

**Shipped:** `@forsvn/metaprev` 0.6.0 reached npm.

**For people:** You can review the crop, compare light and dark cards, and copy a repair brief before you deploy.

**Next:** Not recorded

**Blocked:** Not recorded

**Proof:** [v0.6.0](https://github.com/forsvn-labs/metaprev/releases/tag/v0.6.0) · [Try it](FEATURES.md#repair-a-share-card)
