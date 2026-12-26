## Why

The current member passbook and kitty accounting exports expose database-oriented identifiers or incomplete financial rows, so organizers and members can receive amounts that do not explain what is owed, paid, adjusted, or outstanding. End-user reports need to reconcile installments, dividends, penalties, payments, and payouts using the same calculations as the in-app ledger.

## What Changes

- Replace raw member-passbook rows with readable cycle statements grouped by kitty and slot.
- Add separate summary and transaction views to PDF and Excel exports.
- Rebuild kitty accounting exports as structured, human-readable financial statements instead of comma-joined raw records.
- Include installment principal, dividend credits, penalties, net payable, individual payments, outstanding balance, and payout allocations.
- Export workbook amounts as numeric paise values with formatted display columns and separate summary/transactions sheets.
- Prevent database IDs and internal record names from appearing in end-user reports.
- Add clear report period, generated date, payment status, payment mode, payment reference, and empty-data messaging.

## Capabilities

### New Capabilities

- `financial-reporting`: End-user passbooks and accounting statements with reconciled balances, transaction detail, and readable PDF/Excel formats.

### Modified Capabilities

- `backup-accounting-export`: Extend the accounting export requirement from raw relevant records to correct, structured, user-readable financial reports.
- `reminders-statements`: Expand member passbook and statement requirements to include reconciled installment and payout information.

## Impact

- Affected services: `StatementService`, `AccountingExportService`, and existing PDF/workbook document creation.
- Affected repositories: `PaymentRepository` and `PayoutRepository` will provide shared report calculations and details.
- Affected UI: accounting export actions and the member passbook sharing flow.
- Affected tests: accounting export, passbook, PDF rendering, workbook parsing, Unicode, and balance reconciliation tests.
- No remote APIs or database schema migration are required.
