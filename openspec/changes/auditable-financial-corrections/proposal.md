## Why

Recorded payouts, auction settlements, payments, and cycle amounts are currently difficult or impossible to correct after financial activity. Financial mistakes need a controlled correction experience that previews reconciliation impact, requires confirmation, and preserves an audit trail rather than silently rewriting history.

## What Changes

- Add confirmed edit/correction workflows for cycle amounts, installment dues, auction settlement terms, payments, and payout allocations.
- Recalculate dependent balances, dividend credits, and status values atomically after a correction.
- Preserve original and corrected values in local audit history with a required correction reason.
- Block corrections whose dependencies cannot be reconciled safely and explain the affected records.
- Improve meaningful UI color combinations for positive, warning, danger, pending, and selected states, using text or icons in addition to color.
- **BREAKING:** Completed-cycle or disbursed financial records will no longer accept silent kitty-level edits; corrections require an explicit cycle/payment/payout workflow.

## Capabilities

### New Capabilities

- `financial-correction`: A confirmed, auditable workflow for correcting cycle, payment, auction, dividend, and payout financial records.

### Modified Capabilities

- `draws-payouts`: Payout and auction settlement correction behavior changes to support preview, confirmation, recalculation, reversal, and audit.
- `installment-ledger`: Recorded payments and cycle dues become editable or reversible through confirmed corrections.
- `local-security-audit`: Sensitive financial corrections require confirmation and detailed before/after audit records.
- `end-user-guidance`: Status and next-action feedback uses consistent meaningful colors, with accessible text/icon reinforcement.

## Impact

- Affected UI: kitty configuration, cycle views, auction settlement, payout forms, ledger payment forms, audit history, and status cards.
- Affected repositories: kitty schedule updates, installment dues/payments, auction settlements/dividends, payout records/allocations, and audit entries.
- Affected database behavior: corrective updates and reversals must remain atomic and may require new correction/reversal metadata.
- Tests: repository transactions, before/after audit snapshots, dependent balance recalculation, widget confirmations, and accessible status rendering.
