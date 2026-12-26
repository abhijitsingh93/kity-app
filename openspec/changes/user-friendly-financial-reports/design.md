## Context

The app already stores installment principals, dividend credits, penalties, individual payments, cycle payouts, and payout allocations in Drift/SQLite. The current passbook bypasses the ledger repository and the accounting CSV joins raw tables into display rows. This change unifies report inputs around the existing repositories and read models instead of introducing a second accounting model.

## Goals / Non-Goals

**Goals:**

- Produce reconciled member passbooks and selected-kitty accounting exports.
- Keep PDF documents concise and workbook exports detailed.
- Reuse existing penalty, dividend, payment, and payout calculations.
- Preserve integer-paise arithmetic and avoid display-string calculations.
- Keep database IDs out of generated end-user reports.

**Non-Goals:**

- Changing stored schemas or migration versions.
- Replacing the local SQLite database or introducing remote synchronization.
- Adding tax, GST, audit certification, or statutory accounting features.
- Sending reports automatically or storing copies on a server.

## Decisions

### Decision: Add a report data layer shared by PDF and Excel

Create a small financial-report read model that loads member dues, payments, payouts, and allocations. Both `StatementService` and `AccountingExportService` consume normalized report rows rather than each maintaining independent SQL joins.

Alternatives considered:

- Continue using custom SQL per renderer: rejected because balance and field definitions can drift.
- Use the UI ledger widget as report source: rejected because widgets are presentation-bound and do not expose stable export data.

### Decision: Reuse existing ledger and payout repositories

Use `PaymentRepository.getDues` for due, penalty, dividend, status, and paid/outstanding values. Use `PayoutRepository` for cycle payout and allocation details.

Alternatives considered:

- Query tables directly in export services: rejected because penalty refresh and status logic would be duplicated.
- Add a new database aggregate: unnecessary for the current dataset and write model.

### Decision: Calculate every balance in paise

Normalize financial values in integer paise. The report data layer computes:

- Net payable = due principal - dividend credit + penalty
- Outstanding = max(net payable - paid, 0)
- Overpaid = max(paid - net payable, 0)
- Payout total = sum of allocated payout amounts

Alternatives considered:

- Perform calculations from formatted rupee strings: rejected due to locale and rounding risk.
- Store exported display values only: rejected because spreadsheets need numeric values.

### Decision: Design PDF as a summary statement

The member passbook PDF includes a header, totals, and one reconciled section per kitty/cycle/slot. Individual payments are listed under that section. The PDF does not use database IDs.

Alternatives considered:

- Print every raw due/payment/payout table verbatim: rejected because it is difficult for end users to reconcile.
- Generate PDF only from a screenshot or raster: rejected because text selection, accessibility, and Unicode remain less reliable.

### Decision: Design Excel with multiple sheets and numeric fields

Create separate `Summary` and `Transactions` sheets. Summary fields use formatted text for readable totals and numeric paise columns for reconciliation. Transactions include normalized due and payment rows with human-readable identifiers.

Alternatives considered:

- Continue exporting one denormalized sheet: rejected because dues and individual payments have different meanings.
- Convert paise to decimal rupees in spreadsheet cells: possible for display, but paise remains the safer canonical export because the app stores integer paise.

### Decision: Emit standards-safe CSV

CSV rows use a fixed header and RFC-style quote escaping for text fields. Spreadsheet-facing amount columns are emitted as numeric paise or explicitly formatted display text.

Alternatives considered:

- Reuse a comma parser in the workbook builder: rejected because quoting and commas can split fields.
- Export only workbook format: rejected because existing CSV users and text workflows need a supported format.

## Risks / Trade-offs

- **Penalty values may change with report date** -> Refresh penalties against the report date and label the generated date clearly.
- **Payments can exceed the net payable** -> Report overpaid amount separately and cap outstanding at zero.
- **Payout allocations can overlap slot-holder activity** -> Render payouts only from payout allocation records and de-duplicate cycle/holder rows.
- **Large reports may become slow** -> Load each member or kitty with bounded repository queries and batch related records rather than rendering row-by-row after every database call.
- **Workbook numeric cells and PDF text may diverge** -> Share the same normalized report data and add reconciliation tests across both.

## Migration Plan

1. Add focused report read-model tests and fixture data for dues, credits, penalties, partial payments, and payouts.
2. Add passbook and accounting export reconciliation tests.
3. Replace passbook and accounting renderer inputs, preserving existing export file-picker and sharing flows.
4. Update export labels and filenames only where needed to identify passbook versus accounting reports.
5. Run targeted tests, then full Flutter analysis and test suite.

Rollback is file-and-commit based. Existing profile exports and backup flows remain unchanged.

## Open Questions

- None. Report scope and first implementation target are established in the proposal.
