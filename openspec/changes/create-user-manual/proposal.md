## Why

The app now contains a broad set of offline workflows, but the repository has no complete user-facing guide. A single illustrated manual will help organizers install, configure, operate, audit, export, restore, and troubleshoot the app without reading source code or OpenSpec specifications.

## What Changes

- Add one primary Markdown user manual at `docs/user-manual.md`.
- Include real screenshots captured from a running copy of the app in `docs/screenshots/`.
- Cover dashboard, kitties, members, enrollment, ledger, draws, auctions, payouts, reports, reminders, backup/restore, PIN/security, and settings.
- Include setup steps, step-by-step workflows, confirmation/cancellation behavior, troubleshooting guidance, and a feature index.
- Keep application source code and existing behavior unchanged.

## Capabilities

### New Capabilities
- `user-manual-documentation`: Provides a complete illustrated organizer guide and repeatable screenshot/documentation conventions.

### Modified Capabilities
- None.

## Impact

- Affected documentation: README and `docs/`.
- Affected screenshot source: running Android app screens; no application source or asset pipeline changes are planned.
- Validation: Markdown links, screenshot references, feature coverage checklist, and manual review against existing app workflows.
