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

Designs: Doop canvas "Metaprev" (Executor app `doop-design`), pages Brand and
Marketing. Judgment: [TASTE.md](TASTE.md).

Token names in Doop: `colors.x` is `--color-x`, `rounded.x` is
`--rounded-x`, `spacing.x` is `--spacing-x`, and `typography.x` gives
`--font-x`, `--text-x`, `--font-weight-x` and `--tracking-x`. In
[site/public/styles.css](site/public/styles.css) the names have no prefix
(`colors.mark` is `--mark`, `rounded.panel` is `--r-panel`), Archivo is
`--font-ui`, the wordmark tracking is `0.005em` (0.1 px at 1.25 rem), and
mono text is `0.875em` of its parent (0.875 rem in body text).

## Overview

The product reads as an inspection instrument: facts and observed risks first,
previews and suggested fixes second. The site treats a share card as a print
proof to check before publication.

## Colors

- Light paper neutrals and dark text carry the page.
- Registration magenta `--mark` marks only the markup layer: crop marks,
  slugs, focus, selection, progress and the selected platform.
- Platform previews keep their own card look; they are reproduced from the CLI
  workspace, not reinterpreted.

## Typography

Archivo (variable width and weight) for UI and display; Geist Mono for URLs,
sizes and code. Both are self-hosted subsets under SIL OFL 1.1:
[site/public/fonts/OFL.txt](site/public/fonts/OFL.txt).

## Layout

Content is at most `--spacing-max` (1200 px) wide. The side gutter is
`clamp(20px, 5vw, 64px)` (`--gutter` in code); a token cannot hold `clamp()`,
so it is not in the front matter.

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

## Versions

| Version | Status | Doop frame |
| --- | --- | --- |
| v1 "Share proof": crop-mark mark, wordmark, palette, type | production | "Metaprev v1 · Mark, palette and type" (Brand page) |
| Link preview 1200×630 | production | "Link preview · 1200×630" (Marketing page) |

Sources: [mark.svg](site/public/mark.svg) (favicon) and
[og.svg](site/public/og.svg), the editable source of `og.png`. Its text is
outlined from the same font instances; regenerate the outlines to change copy.

## Surface map

| Surface | Version used | Use on |
| --- | --- | --- |
| Website and guides | v1 | |
| Favicon | v1 site mark (ink tile) | |
| Link previews (`og.png`) | v1 | |
| CLI output | Terminal colours | |
