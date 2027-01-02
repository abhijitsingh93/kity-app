## Context

Member detail already loads dues/payments and payout allocations, but it presents them as individual rows without an aggregate reconciliation summary. The existing financial report service already contains integer-paise reconciliation logic for member-wide totals.

## Goals / Non-Goals

**Goals:**
- Add a selected-kitty and selected-member summary in member detail.
- Reconcile dues, payments, dividends, penalties, and payout allocations across all member slots.
- Present readable rupee values in a responsive card with semantic status treatments.
- Preserve existing per-cycle and per-slot detail.

**Non-Goals:**
- Adding selected-kitty summaries to passbooks or accounting exports.
- Combining the member's separate kitty histories.
- Changing database tables or financial transaction formulas.
- Adding editing or mutation controls to the summary.

## Decisions

### Reuse member report reconciliation

A focused read helper will accept `memberId` and `kittyId`, build on `PaymentRepository.getDues`, and sum `PayoutRepository.getActivitiesForMember` for allocations in that kitty. The existing `FinancialReportService.createMemberReport` can remain member-wide; a selected-kitty variant should filter at the summary boundary instead of duplicating reconciliation rules.

Alternatives considered:
- Summing raw payment and payout rows directly: rejected because due dividend credits, penalties, outstanding, and overpaid values require normalized reconciliation.
- Reusing the full member passbook report: possible, but its UI filtering would be less direct and could mix unrelated kitties.

### Introduce a small summary model

The summary model will contain:

```text
kittyName
netPayablePaise
paidPaise
outstandingPaise
overpaidPaise
payoutPaise
hasActivity
```

The model should only expose aggregate amounts and a has-activity flag. Cycle and slot detail remain in existing list models.

### Render a responsive summary card

The member detail page will render a card only when a selected kitty context is active. The card will show an emphasized balance line and wrapped stat tiles:

- Net payable
- Paid
- Outstanding
- Payout received
- Overpaid, only when greater than zero

The UI will use existing rupee formatting and semantic text/icon states:

- Green with "All paid" when outstanding is zero.
- Amber or red with "Outstanding" and the amount.
- Neutral for no payout allocation or no activity.

Narrow layouts will wrap into two columns or a vertical stack. Wide layouts will use a single responsive row.

### Keep existing detail lists

The summary card is additive. Existing dues/payments, payout activity, and slot rows remain in place and continue to expose cycle and slot context.

## Risks / Trade-offs

- **Shared/member multiple-slot duplication** -> Aggregate due/payment/payout amounts only after filtering by member and kitty; preserve existing records separately.
- **Display mismatch after corrections** -> Reuse read-only repositories and refresh the summary with the member-detail reload token.
- **Too much information on mobile** -> Emphasize one balance state and use compact labels; keep detailed rows below.
- **No activity is indistinguishable from zero** -> Use `hasActivity` and separate no-activity/no-payout guidance.

## Migration Plan

No data or schema migration is required. The feature is read-only and can roll back with a normal app build rollback.
