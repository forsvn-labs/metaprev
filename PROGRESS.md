# Progress

Next action: Observe live reliability and free-tier availability.

## Shipping

- Search baselines: blocked. The Google measurement authorization expired; Hung must reconnect it.
- AdSense site review: Google verified the parent domain and accepted the request; approval is pending. Ads stay off.

## Next

- Publish 0.7.0 to npm: in `app/` at tag `v0.7.0`, run `npm publish` (needs Hung's 2FA code), then create the GitHub release. npm is at 0.6.0.
- Record search demand, indexing, and AI-citation baselines after access returns.
- Before ads: fix the Cloudflare-managed `robots.txt` (no sitemap, no inspection/API exclusions), verify publisher-crawler access, update the privacy disclosure, and approve guide-only placements. Keep inspection output ad-free.

## Backlog

- Test clearer voluntary-support text on guides once traffic data exists.
- Remote CMS OAuth and daily publishing automation.
- Compare messaging simulations with live clients.

## Shipped

- 2026-09-19: `@forsvn/metaprev` 0.6.0 on npm. [v0.6.0](https://github.com/forsvn-labs/metaprev/releases/tag/v0.6.0)
- 2026-12-04: Design home: DESIGN.md holds the site tokens, TASTE.md the judgment, and the Doop canvas "Metaprev" the mark, palette, type and link preview.
- 2026-11-11: The web inspector explains why it cannot inspect its own host. [PR #17](https://github.com/forsvn-labs/metaprev/pull/17)
- 2026-11-11: Busy-service retry guidance, recovery from image-cache failures, and Sponsors links on all guides. [PR #16](https://github.com/forsvn-labs/metaprev/pull/16)
- 2026-11-11: Bounded parsing of malformed pages and cancelled-request recovery. [PR #15](https://github.com/forsvn-labs/metaprev/pull/15)
- 2026-11-07: Ten guides, a GitHub Sponsors link, and a local guide CMS. [PR #13](https://github.com/forsvn-labs/metaprev/pull/13), [PR #14](https://github.com/forsvn-labs/metaprev/pull/14)
- 2026-11-07: Faster inspection with an early HTML head and compressed report JSON. [Commit](https://github.com/forsvn-labs/metaprev/commit/3a5f0a8)
- 2026-11-07: Public web inspector live on Cloudflare Free. [metaprev.forsvn.com](https://metaprev.forsvn.com)
- 2026-10-26: Messaging previews in the report. [PR #9](https://github.com/forsvn-labs/metaprev/pull/9)
- 2026-10-24: Website source. [PR #7](https://github.com/forsvn-labs/metaprev/pull/7)
