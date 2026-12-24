# Metaprev changelog

## Unreleased

The CLI changes in the [0.7.0 source tag](https://github.com/forsvn-labs/metaprev/tree/v0.7.0)
await npm publication. Use the [source instructions](.horsemen/FEATURES.md#compare-messaging-previews) to try them.

## CLI 0.7.0 source tag — 2026-12-07

### Added

- Compare Messenger, iMessage, Telegram, WhatsApp, and Slack layouts in the local report. Expand the compact and unavailable preview examples.

### Changed

- Page reads stop at `</head>`. The `facts` and `issues` commands can stop image reads once they have the dimensions and size.

### Fixed

- `image-size` 2.3.0 fixes two high severity issues that could stall image checks.

[Source at `d55bc6b`](https://github.com/forsvn-labs/metaprev/tree/v0.7.0) · [Package details](app/CHANGELOG.md)

## Web inspector recovery — 2026-11-11

### Added

- [Retry guidance](.horsemen/FEATURES.md#recover-a-missing-preview) distinguishes a busy service from a request limit. You can inspect again without an automatic retry.
- All ten guides now offer a voluntary GitHub Sponsors link without tracking.

### Changed

- The inspector explains why it cannot inspect its own host, even after a redirect. Use the [CLI](.horsemen/FEATURES.md#inspect-a-local-page) or enter a different URL.
- Site operators must enable indexing during deployment as well as the build.

### Fixed

- The inspector limits the time it spends on malformed tags and temporary image storage. It stops work on cancelled requests.
- Verified image facts remain visible if storage fails. Inspection errors and images stay private.

Each deployment passed 60 live HTTP checks and browser checks. The final
check also confirmed public indexing and the correction flow. The npm version did not change.

[Parsing deployment](https://github.com/forsvn-labs/metaprev/commit/16f0f02) · [Capacity deployment](https://github.com/forsvn-labs/metaprev/commit/e4fafc9) · [Own-host check](https://github.com/forsvn-labs/metaprev/commit/cb47b27)

## Public web inspector — 2026-11-07

### Added

- [Check a public link](.horsemen/FEATURES.md#check-a-public-link), review the findings, and copy repairs on Cloudflare Free. The site runs without Containers. The CLI remains available.
- Six new guides bring the [library](.horsemen/FEATURES.md#find-a-guide) to ten. The footer and repository link to GitHub Sponsors.
- Editors can [edit a guide locally](.horsemen/FEATURES.md#edit-a-guide-locally) with Decap. The build validates the records and excludes drafts.

### Changed

- The inspector reads the HTML head without downloading the full body or rejecting a large `Content-Length`. It compresses private JSON reports and preloads the main font.

### Fixed

- Guide review dates are checked at build time so the Worker can start.

[Public site](https://metaprev.forsvn.com) · [Launch](https://github.com/forsvn-labs/metaprev/commit/79ba583) · [Performance](https://github.com/forsvn-labs/metaprev/commit/3a5f0a8) · [Guide deployment](https://github.com/forsvn-labs/metaprev/commit/b49e94a)

## CLI 0.6.0 — 2026-09-19

### Changed

- [Repair a share card](.horsemen/FEATURES.md#repair-a-share-card) locally. Change the report theme without changing the cards. Review observed evidence and copy a fix.
- The CLI renders page values safely and returns stable [CI exit codes](.horsemen/FEATURES.md#stop-a-build-on-errors).

[Release at `c030fb3`](https://github.com/forsvn-labs/metaprev/releases/tag/v0.6.0) · [npm 0.6.0](https://www.npmjs.com/package/@forsvn/metaprev/v/0.6.0) · [Full package history](app/CHANGELOG.md)
