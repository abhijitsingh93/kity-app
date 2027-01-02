## Why

Member details currently show dues and payout allocations as individual rows, but they do not give an organizer a quick reconciliation summary for one member inside one selected kitty. This makes it harder to answer basic questions such as how much is paid, how much is outstanding, and how much was received.

## What Changes

- Add a selected-kitty financial summary to the member detail view.
- Aggregate the selected member's net payable, paid, outstanding, overpaid, and payout allocations across all of that member's slots in the kitty.
- Display concise rupee totals with accessible green, amber, red, and neutral state treatments.
- Show helpful empty guidance when the member has no dues or payout allocations in the selected kitty.
- Preserve existing cycle and slot detail rows; do not merge or replace their records.
- Keep passbooks and accounting exports unchanged.

## Capabilities

### New Capabilities

- None.

### Modified Capabilities

- `kitty-member-overviews`: Add a member-and-kitty scoped financial summary while preserving per-cycle and per-slot detail.
- `end-user-guidance`: Display status and totals with clear labels, icons, and responsive visual emphasis.

## Impact

- Affected UI: member detail selected-kitty sections and perhaps the kitty/member association entry point.
- Affected repositories: payment, payout, and member detail read helpers.
- Affected tests: repository aggregation and member-detail widget layout, empty state, and reconciliation cases.
- No database schema or financial export behavior changes are planned.
