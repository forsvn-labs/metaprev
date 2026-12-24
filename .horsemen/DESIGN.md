---
version: alpha
name: Metaprev
description: Production tokens for the website, from site/public/styles.css. Light only.
colors:
  primary: "{colors.mark}"
  paper: "#F2F4EF"
  sheet: "#FAFBF8"
  white: "#FFFFFF"
  ink: "#0B0F0C"
  ink-2: "#565B57"
  rule: "#D7DCD8"
  rule-soft: "#E4E8E4"
  rule-strong: "#BFC5C0"
  field: "#747975"
  mark: "#C8006E"
  mark-wash: "#FBE8F2"
  error: "#B42318"
  warn: "#8A5A00"
  info: "#1F5FBF"
  ok: "#1E7B34"
typography:
  wordmark:
    fontFamily: Archivo
    fontSize: 1.25rem
    fontWeight: 760
    letterSpacing: 0.1px
    fontVariation: "'wdth' 125"
  article-title:
    fontFamily: Archivo
    fontSize: 2.75rem
    fontWeight: 720
    fontVariation: "'wdth' 112"
  body:
    fontFamily: Archivo
    fontSize: 1rem
  mono:
    fontFamily: Geist Mono
    fontSize: 0.875rem
rounded:
  control: 6px
  panel: 10px
spacing:
  max: 1200px
motion:
  ease:
    timingFunction: cubic-bezier(0.16, 1, 0.3, 1)
---

# Metaprev design

See the [production artwork](BINARY.md#production-artwork) and
[taste and rationale](#taste-and-rationale).

Token names in Doop: `colors.x` is `--color-x`, `rounded.x` is
`--rounded-x`, `spacing.x` is `--spacing-x`, and `typography.x` gives
`--font-x`, `--text-x`, `--font-weight-x` and `--tracking-x`. In
[site/public/styles.css](../site/public/styles.css) the names have no prefix
(`colors.mark` is `--mark`, `rounded.panel` is `--r-panel`), Archivo is
`--font-ui`, the wordmark tracking is `0.005em` (0.1 px at 1.25 rem), and
mono text is `0.875em` of its parent (0.875 rem in body text).

## Overview

The product reads as an inspection instrument: facts and observed risks first,
previews and suggested fixes second. The site treats a share card as a print
proof to check before publication.

## Colors

- Use dark ink on light paper. Keep status labels readable without color.
- Registration magenta `--mark` marks only the markup layer: crop marks,
  slugs, focus, selection, progress and the selected platform.
- Platform previews keep their own card look; they are reproduced from the CLI
  workspace, not reinterpreted.

## Typography

- Use variable Archivo for controls and titles. Fall back to Helvetica Neue, Arial, then the system sans serif.
- Use Geist Mono for URLs, sizes, and code. Fall back to the system monospace, Menlo, or Courier New.
- Serve both subsets locally under the [SIL Open Font License 1.1](../site/public/fonts/OFL.txt).

## Layout

Content is at most `--spacing-max` (1200 px) wide. The side gutter is
`clamp(20px, 5vw, 64px)` (`--gutter` in code); a token cannot hold `clamp()`,
so it is not in the front matter.

- At 560 px or less, stack **Check link** below the URL field.
- At 700 px or less, show the messaging cards in one column.
- Below 1100 px, keep the report in one column.

## Motion

One ease-out curve. Reduced motion cuts animations and transitions to near
zero.

## Components

- Missing fields and image failures stay visible. The UI never invents a
  successful inspection. Empty-state data is labelled as an example.
- Keep keyboard access to the inspection form, platform previews and repair
  actions.
- The CLI must stay usable without reading colour alone.
- Inspection output carries no ads.

## Do's and Don'ts

- Do show the missing field or failed image beside its explanation.
- Do label simulated cards and examples. Keep the CLI's text labels when color is off.
- Don't use magenta for decoration or override a platform card's own colors.
- Don't hide findings when a preview expires or show ads in a report.

## Versions

| Version | Surface | Status | Frames | Notes |
| --- | --- | --- | --- | --- |
| v1 Share proof | Website and guides | production | [Metaprev v1 · Mark, palette and type](BINARY.md#design-references) | [Public inspector](https://metaprev.forsvn.com) |
| v1 Ink tile | Favicon | production | [Metaprev v1 · Mark, palette and type](BINARY.md#design-references) | [Site mark](../site/public/mark.svg) |
| v1 Share proof | Link previews | production | [Link preview · 1200×630](BINARY.md#design-references) | [PNG export](../site/public/og.png) |
| 0.6.0 | CLI output | production | Terminal text | [Published CLI](https://www.npmjs.com/package/@forsvn/metaprev/v/0.6.0) |
| 0.6.0 | Local HTML report | production | [Report themes](../app/src/render.ts) | [Release](https://github.com/forsvn-labs/metaprev/releases/tag/v0.6.0) |
| 0.7.0 | Local HTML report | candidate | [Messaging layouts](../app/src/messaging-render.ts) | [Source tag](https://github.com/forsvn-labs/metaprev/tree/v0.7.0) |

## Surface map

| Surface | Where in code | Canvas page |
| --- | --- | --- |
| Website and guides | [Styles](../site/public/styles.css), [pages](../site/server.ts), [report](../site/views/home.ts) | [Brand](BINARY.md#design-references) |
| Favicon | [Browser icon](../site/lib/page.ts), [SVG](../site/public/mark.svg) | [Brand](BINARY.md#design-references) |
| Link previews | [Social tags](../site/lib/page.ts), [editable SVG](../site/public/og.svg) | [Marketing](BINARY.md#design-references) |
| CLI output | [Terminal summary](../app/bin/metaprev.ts) | In code |
| Local HTML report | [Workspace](../app/src/render.ts) | In code |

## Taste and rationale

### North star

A share card is a print proof: check it before it goes to press.

### References

- **Print proofing**: crop marks, slugs and registration magenta, as drawn in
  the site mark and the link preview (Doop Brand and Marketing pages).
- **FORSVN house Day neutrals and type**: the paper, ink, Archivo and Geist Mono
  base.

### Voice

Plain, factual English. The promise: "Catch a broken social card before you
share the link."

### Decisions

| Date | Decision | Why | Source |
| --- | --- | --- | --- |
| 2026-12-13 | Show observed evidence. Do not promise an exact rendering. | Platform cards are simulations. | Owner · [Vision](VISION.md#what-we-choose) |
| 2026-12-13 | Keep the [surface map](#surface-map) for future work. | It identifies the code and artwork for each surface. | Owner · [Design references](BINARY.md#design-references) |
| 2026-12-13 | Keep the fallback font for Archivo in Doop. | The Free plan's font library is full. | Owner · [Typography](#typography) |
| 2026-12-13 | Allow ads only on guides after AdSense approval. | Keep inspection reports free of ads. | Owner · [Before ads](PROGRESS.md#before-ads) |
| 2026-10-24 | Website identity: share card as a print proof | The product reads as an inspection instrument | [Original brand guide](https://github.com/forsvn-labs/metaprev/blob/f680f2a/brand/BRAND.md) |
| 2026-10-24 | Self-hosted Archivo and Geist Mono subsets | Inherited from the FORSVN design system | [Website source](https://github.com/forsvn-labs/metaprev/commit/f680f2a) |

### Open questions

- Which positions on guide pages fit the print proof design?
