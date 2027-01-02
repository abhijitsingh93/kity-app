## 1. Unique Member Selection

- [x] 1.1 Aggregate selected-kitty holder records by member ID in the ledger member selector and verify a member appears once even across multiple slots.
- [x] 1.2 Sort unique selected-kitty members by name and retain All members as the default option; verify selector ordering and defaults.
- [x] 1.3 Preserve the selected kitty reset behavior and verify changing or clearing the kitty clears stale member selection.

## 2. Regression Coverage

- [x] 2.1 Add repository/widget fixtures where one member holds multiple slots or shared-slot associations and verify the selector lists that member once.
- [x] 2.2 Verify selecting a unique member filters only that member's dues in the selected kitty and preserves status filtering.
- [x] 2.3 Run focused ledger tests and static analysis, and verify `flutter test test/payment_repository_test.dart test/widget_test.dart` and `dart analyze lib test integration_test` pass.
