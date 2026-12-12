## 1. Flutter and local-data foundation

- [x] 1.1 Create the Flutter Android/iOS app shell, feature-oriented structure, and high-contrast Indian-currency theme; verify the app starts and `flutter analyze` passes.
- [x] 1.2 Add Drift/SQLite schema, foreign-key enforcement, initial migrations, and indexes for kitty, cycle, enrollment, due, and payment lookups; verify schema, foreign-key, and migration tests pass.
- [x] 1.3 Implement shared domain types, repository boundaries, paise-based money formatting/calculation, and schedule date helpers; verify focused unit tests cover Indian grouping and monthly, bi-weekly, and weekly dates.
- [x] 1.4 Select and configure Android/iOS-compatible contact, biometric/PIN key storage, file-picker, document, and sharing integrations using plugin-declared minimum OS versions; verify dependency resolution and adapter tests for unavailable or denied capabilities.

## 2. Kitty and member workflows

- [x] 2.1 Implement creation and editing for Lucky Draw, Auction/Bidding, and Retail/Gold kitty settings with validation; verify mode-specific configuration and invalid-input tests pass.
- [x] 2.2 Generate cycle schedules and implement Retail/Gold bonus, cash/gold valuation snapshots, and redemption tracking; verify schedule and historical-value tests pass.
- [x] 2.3 Implement local member records, explicit device-contact import, and permission-denied handling; verify CRUD and contact-adapter tests pass without network access.
- [x] 2.4 Implement multiple-ticket and shared-slot enrollment, ratio validation, shared installment responsibility, and member reliability history; verify enrollment and ratio reconciliation tests pass.

## 3. Ledger, draws, and payouts

- [x] 3.1 Implement installment dues and payment recording for cash, UPI, bank transfer, and cheque, including partial and advance payments; verify ledger status and payment-linkage tests pass.
- [x] 3.2 Implement configurable grace periods, late-fee rules, and Paid/Pending/Overdue/Partial filters; verify boundary-date and integer-paise penalty tests pass.
- [x] 3.3 Implement Lucky Draw random/manual selection with one win per person, result locking, overrides, and continued winner installments; verify eligibility, no-winner, and audit scenarios pass.
- [x] 3.4 Implement auction pot, commission, payout, member/slot dividend basis, deterministic remainder allocation, and configured dividend disposition; verify calculation invariants reconcile pot, payout, commission, and dividends in paise.
- [x] 3.5 Implement payout records, shared-slot manual allocation, receipt/signature attachments, and confirmed historical corrections; verify successful and cancelled edits preserve payout and audit consistency.

## 4. Dashboard and sharing

- [x] 4.1 Implement local dashboard aggregates for active kitties, monthly target/collection, overdue dues, and upcoming draws; verify aggregates refresh from local changes while offline.
- [x] 4.2 Implement English, Hinglish, and Punjabi reminder templates with dynamic placeholders and preview; verify missing optional values render cleanly and unavailable share targets do not report delivery.
- [x] 4.3 Generate read-only member passbooks, receipts, and monthly group statements as PNG/PDF and share them through the device sheet; verify generated content reflects the selected member or kitty and sharing failures are reported.

## 5. Privacy, audit, and data portability

- [x] 5.1 Implement app lock with biometric and PIN fallback on Android and iOS; verify successful, failed, and unavailable biometric paths keep protected screens locked until authentication.
- [x] 5.2 Implement transactional audit history and confirmation for kitty deletion, draw reset/override, and past-payout edits; verify cancelled actions do not mutate data and confirmed changes have before/after audit entries.
- [x] 5.3 Implement versioned encrypted backup export and validated restore with explicit confirmation; verify valid round-trip restore and corrupt/incompatible backup rejection leave data consistent.
- [x] 5.4 Implement CSV and Excel-compatible accounting exports from a consistent local snapshot; verify exported rows and Indian-currency values match the selected kitty's local records.

## 6. Integration and performance verification

- [x] 6.1 Run end-to-end offline workflows across kitty creation, enrollment, payment, draw/auction, payout, reporting, and backup restore; verify they complete without a backend and failed multi-record operations roll back atomically.
- [ ] 6.2 Define and document the representative dataset and Android/iOS test-device baseline, then measure initialized local screen transitions in release builds; verify each transition meets the under-100 ms target or record and resolve measured regressions.
- [ ] 6.3 Run the applicable Flutter analysis, unit/widget/integration tests, and Android/iOS build checks; verify the supported targets build and all required checks pass.
