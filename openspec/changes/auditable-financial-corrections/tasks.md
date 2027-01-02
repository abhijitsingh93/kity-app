## 1. Correction Foundation

- [x] 1.1 Add typed correction preview and affected-entity models in repositories and verify preview, cancel, and confirmed states in unit tests.
- [x] 1.2 Add shared atomic correction transaction helpers and verify rollback leaves dues, payments, payouts, and audit state unchanged on failure.
- [x] 1.3 Add required correction reason and before/after audit payload fields and verify audit history renders the reason and entities.

## 2. Cycle and Payment Corrections

- [x] 2.1 Add explicit one-cycle due amount/date correction and verify only selected-cycle dues and slot-holder responsibilities change.
- [x] 2.2 Add future-cycle correction scope and verify completed cycles remain unchanged.
- [x] 2.3 Replace blanket kitty-term rejection for completed activity with cycle-specific workflows and verify unrelated kitty settings remain editable.
- [x] 2.4 Add recorded-payment edit and reversal operations and verify outstanding balance, Paid/Partial/Overdue status, and penalty recalculation.

## 3. Auction and Payout Corrections

- [x] 3.1 Add confirmed auction settlement correction and verify pot, commission, payout, dividend, and next-installment credits reconcile atomically.
- [x] 3.2 Block unsafe auction correction after dependent payout disbursement and verify no partial settlement changes occur.
- [x] 3.3 Add payout total, date, mode, allocation, and attachment correction and verify allocations remain reconciled to integer paise.
- [x] 3.4 Add confirmed payout reversal and verify cycle payout state and audit history remain consistent.

## 4. Correction UI

- [x] 4.1 Add correction entry actions to cycle, ledger, auction, payout, and audit views and verify they open the correct entity context.
- [x] 4.2 Add preview dialogs with original, corrected, affected, and blocked-dependency sections and verify cancel requires no writes.
- [x] 4.3 Add correction reason validation and confirmation controls and verify save is disabled until valid input and confirmation exist.
- [x] 4.4 Improve correction and audit history readability with before/after tables or clearly grouped JSON summaries.

## 5. Meaningful Color and Status UI

- [x] 5.1 Add semantic teal, amber, green, red, and neutral state treatments for selected, pending, completed, blocked, and informational states.
- [x] 5.2 Reinforce every color state with text and an icon or label and verify status meaning remains accessible without color.
- [x] 5.3 Apply semantic states consistently to dashboard, ledger, kitty detail, draw, auction, payout, and correction cards.

## 6. Regression and Mobile Validation

- [x] 6.1 Add repository tests for cycle, payment, auction, payout, rollback, and audit correction scenarios and verify they pass.
- [x] 6.2 Add widget tests for preview, confirmation, cancellation, blocked dependencies, and status color semantics and verify they pass.
- [x] 6.3 Run static analysis and focused/full Flutter tests and verify `dart analyze lib test integration_test` and relevant test suites pass.
- [ ] 6.4 Build an Android APK and smoke-test cycle, payment, auction, payout, audit, and correction flows on an emulator/device.
