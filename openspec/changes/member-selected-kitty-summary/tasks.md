## 1. Selected-Kitty Summary Data

- [x] 1.1 Add a member-and-kitty summary model and read helper and verify net payable, paid, outstanding, overpaid, and payout allocation totals reconcile in integer paise.
- [x] 1.2 Aggregate dues/payments across the member's slots in the selected kitty and verify shared and multiple slots do not inflate totals.
- [x] 1.3 Sum payout allocations for the member in the selected kitty and verify payouts from other kitties are excluded.
- [x] 1.4 Add has-activity behavior and verify no dues and no payouts produce explicit no-activity state data.

## 2. User-Friendly Member Detail UI

- [x] 2.1 Add a selected-kitty financial summary card to member detail and verify it shows the kitty name and plain-language totals.
- [x] 2.2 Add responsive stat tiles for net payable, paid, outstanding, payout received, and conditional overpaid and verify phone/wide layouts do not overflow.
- [x] 2.3 Add text-and-icon semantic states for all paid, outstanding, no payout, and no activity and verify color is not the only signal.
- [x] 2.4 Preserve existing per-cycle and per-slot dues and payout rows beneath the summary and verify detail navigation remains unchanged.
- [x] 2.5 Refresh the summary with the member-detail reload token and verify corrections or payment/payout changes appear after refresh.

## 3. Regression and Validation

- [x] 3.1 Add repository tests for one slot, multiple slots, shared slots, no activity, partial payment, overpayment, and payout allocation cases and verify them pass.
- [x] 3.2 Add member-detail widget tests for summary rendering, no activity, no payout, narrow layout, and wide layout and verify they pass.
- [x] 3.3 Run static analysis and focused/full Flutter tests and verify `dart analyze lib test integration_test` and relevant suites pass.
