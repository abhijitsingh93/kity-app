## Why

Organizers currently have to move between separate kitty, ledger, draw, auction, payout, and member screens to understand one kitty or one member's complete activity. A clear kitty-first and member-first overview would make existing records easier to find and review without duplicating financial workflows.

## What Changes

- Add a kitty detail overview for its members and slots, dues and payments, cycles/status, draw or auction outcomes, and payouts or redemptions.
- Add a member detail overview of their kitty and slot associations, payment activity by kitty, draw/payout activity, and reliability history.
- Organize information into readable summaries and drill-down sections that link to existing detailed workflows.
- Keep overview browsing read-only and preserve current kitty actions, financial workflows, and stored records.

## Capabilities

### New Capabilities

- `kitty-member-overviews`: Review existing kitty and member records through friendly, cross-feature detail views.

### Modified Capabilities

None.

## Impact

- Affected areas: kitty and member navigation/pages, local repository queries across enrollment, ledger, draws, auctions, and payouts, and regression/UI/repository tests.
- Existing Drift/SQLite data remains authoritative. The overviews should reuse current records and existing feature workflows; no new dependency, remote service, or persisted relationship is expected.
- Existing navigation and write behavior must remain available; verify with the current test suite, static analysis, and an Android debug build.
