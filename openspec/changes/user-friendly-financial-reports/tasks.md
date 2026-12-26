## 1. Establish Report Fixtures and Reconciliation Tests

- [x] 1.1 Add passbook fixtures covering dividend credits, penalties, partial payments, multiple payments, payouts, and no-activity members, and verify the expected paise totals with focused tests.
- [x] 1.2 Add accounting export fixtures covering dues, overpayments, payments, penalties, dividend credits, and payouts, and verify the selected kitty contains no database IDs.
- [x] 1.3 Add CSV parsing and workbook decoding tests that verify quoted names, comma-containing fields, Summary and Transactions sheets, and numeric paise columns.

## 2. Add Shared Financial Report Data

- [x] 2.1 Add a report read model that normalizes dues, payment entries, due status, outstanding, overpaid, and payout allocations, and verify its integer-paise calculations with unit tests.
- [x] 2.2 Route member passbook report loading through the shared read model and existing payment/payout repositories, and verify member fixtures produce reconciled totals.
- [x] 2.3 Route selected-kitty accounting loading through the shared read model, and verify the report contains the same totals as the member passbook and ledger.

## 3. Rebuild Member Passbook PDF

- [x] 3.1 Replace raw due-ID passbook rows with member, report-period, kitty, cycle, slot, due-date, and reconciliation sections, and verify generated PDF bytes are non-empty.
- [x] 3.2 Add individual payment entries and payout allocations to the passbook, and verify PDF text and totals include Unicode, rupee, payment, and payout details.
- [x] 3.3 Add empty and no-payout passbook states, and verify the PDF explains the state without placeholders or database IDs.

## 4. Rebuild Accounting CSV and Workbook Exports

- [x] 4.1 Replace the accounting custom SQL and comma-split CSV parsing with fixed headers and standards-safe quoting, and verify round-trip parsing of text and amounts.
- [x] 4.2 Replace the accounting workbook's single raw sheet with Summary and Transactions sheets, and verify workbook decoding shows human-readable labels and numeric paise columns.
- [x] 4.3 Add selected-kitty summary totals for net payable, paid, outstanding, overpaid, and payouts, and verify summary totals reconcile with transaction rows.

## 5. Wire End-User Export Outcomes

- [x] 5.1 Update accounting export actions and passbook sharing labels only where needed to identify the report type, and verify distinct success, cancellation, and failure outcomes remain intact.
- [x] 5.2 Verify generated filenames are sanitized and retain `.csv`, `.xlsx`, or `.pdf` extensions in widget/action tests.

## 6. Final Validation

- [x] 6.1 Run targeted passbook, accounting, PDF, and workbook tests and verify they pass.
- [x] 6.2 Run `dart analyze lib test` and the complete Flutter test suite and verify no warnings or failures are introduced.
- [x] 6.3 Run `dart format` on changed Dart, test, and integration-test files if used, and verify the worktree contains only planned report changes.
