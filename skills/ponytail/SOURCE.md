# Provenance

- Upstream: https://github.com/DietrichGebert/ponytail
- File: `skills/ponytail/SKILL.md`, copied **verbatim** (do not edit; re-copy to update, so diffs stay clean)
- Licence: MIT, Copyright (c) 2026 DietrichGebert
- Installed: 2026-10-24, upstream at Ponytail 5 (pushed 2026-10-18)

## What was installed

The **skill only:** plain instructions, no executable code.

## What was deliberately NOT installed

The upstream repo also ships `hooks/`, `scripts/` and `pi-extension/`, plus the
"band" UI. Those arrive via the plugin route:

    /plugin marketplace add DietrichGebert/ponytail
    /plugin install ponytail@ponytail

They were skipped because third-party lifecycle hooks would execute in every
session across every project.

**DECIDED 2026-10-24 by the owner, asked directly: the skill is enough; do not
install the hooks or the band.** Settled, not pending. Do not run the `/plugin`
commands above or add them in a later pass; re-open it with the owner if it ever
comes up. The skill delivers the reuse-first behaviour on its own.

The band additionally needs Claude Code 2.1.290+ and stores data in
`~/.config/ponytail/band/`.
