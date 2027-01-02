## Context

The app currently supports payout corrections, but kitty-level schedule changes are blocked after dues or payouts exist. Payments are append-only, auction settlement is one-time, and audit entries already store JSON before/after payloads. The design should reuse these transaction and audit patterns rather than introduce an external service or silent mutation.

## Goals / Non-Goals

**Goals:
- Provide cycle, payment, auction, dividend, and payout correction previews.
- Apply valid corrections atomically with a required reason.
- Recalculate dependent due, penalty, dividend, payout, and status values.
- Preserve before/after audit history and add meaningful status colors.

**Non-Goals:**
- Changing app-lock behavior or report formats.
- Allowing unchecked edits to kitty records after completed financial activity.
- Deleting historical audit entries.
- Automatic cloud sync or remote audit storage.

## Decisions

### Use domain correction methods rather than generic table updates

Correction operations will live in feature repositories and validate entity relationships, balances, and dependencies. UI widgets will collect values and confirmation, while repositories will own atomic Drift transactions and audit writes.

Alternative considered: expose direct database update helpers. Rejected because financial dependencies can remain inconsistent.

### Separate correction scope

Corrections will support explicit scopes:

```text
One cycle
  - cycle due date or installment amount

Future cycles
  - default schedule amount for cycles not yet completed

Payment
  - amount, date, mode, reference, or reversal

Auction settlement
  - bid/discount, commission, payout, dividends

Payout
  - total, date, mode, allocations, attachments, or reversal
```

Global kitty configuration remains for records with no financial activity. Financial activity requires the specific correction workflow.

### Preview before confirm

Each correction will produce a preview containing:

- Original and corrected values.
- Affected cycles, dues, payments, dividends, and payouts.
- Reconciled totals in integer paise.
- A blocked reason when dependencies prevent a safe change.

Confirmation will include a required short reason. Cancel and preview-only actions will make no writes.

### Reconciliation rules

Cycle corrections will update only selected cycle dues and existing slot-holder responsibilities. Payout and auction corrections will require allocations to remain consistent with integer-paise totals. Payment corrections will ensure total paid never exceeds net due and will recompute status and penalties. Dividend credits and next-cycle installments will be reversed and reallocated together where supported.

Corrections that cannot reverse existing dependent records will remain blocked with an explanation; they will not create partial updates.

### Preserve audit history

Audit payloads will include `reason`, `before`, `after`, `affectedEntities`, and `recordedAt`. Reversals will retain the original record and add a reversal audit action rather than deleting history.

### Add semantic UI state colors

Use the existing Material color scheme with additional semantic containers:

```text
Teal/primary  - selected or in-progress action
Amber         - pending, overdue waiting, or attention
Green         - paid, completed, or successful
Red           - error, unsafe, blocked, or reversal
Neutral       - disabled, not applicable, or informational
```

Every state will include text and an icon or label. Color alone will never carry status meaning.

## Risks / Trade-offs

- **Auction dividend redistribution may affect later cycles** -> Reconcile credits and dividend entries atomically; block when later independent changes conflict.
- **Payment correction can change due status and penalties** -> Recalculate the full affected due in the transaction.
- **Payout correction can invalidate allocation totals** -> Reject mismatched allocations before writing.
- **Audit JSON growth** -> Store structured affected-entity summaries and existing JSON payload format.
- **Long preview dialogs** -> Use scrollable sections and concise before/after tables.

## Migration Plan

No mandatory persisted schema migration is required for an initial implementation because audit reasons and affected entities can be stored in existing JSON payload fields. New correction-specific status fields may be added only if implementation tests show existing fields are insufficient. Rollback is a normal app build rollback; no data migration runs automatically.
