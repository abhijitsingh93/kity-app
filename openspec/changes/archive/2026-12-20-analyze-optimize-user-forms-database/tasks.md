## 1. Database preparation

- [x] 1.1 Add Drift indexes for member name ordering and the slot, cycle, due, payment, and active-kitty lookup paths, and verify the generated schema includes them.
- [x] 1.2 Increment the database schema version and add an upgrade migration that creates only the new indexes, and verify existing database tests still pass.

## 2. Repository optimization

- [x] 2.1 Centralize and reuse member record validation in the member repository and verify invalid members cannot be persisted through repository calls.
- [x] 2.2 Batch enrollment reads and dues writes inside the existing transaction and verify a failed enrollment leaves no partial rows.
- [x] 2.3 Remove avoidable repeat reads in kitty schedule writes and verify kitty updates retain existing financial activity protections.

## 3. Form reliability

- [x] 3.1 Update member, kitty, and enrollment save flows to ignore duplicate submissions and restore actionable state after repository or database failures, verified by focused widget tests.
- [x] 3.2 Add or update loading and error behavior around member, kitty, and enrollment saves and verify lists reload correctly after success or remain unchanged after cancellation/failure.

## 4. Verification

- [x] 4.1 Add focused repository, widget, and database migration tests for the specified validation, transaction, index, reload, and duplicate-save scenarios.
- [x] 4.2 Run the focused tests followed by the full Flutter test suite and verify no existing workflow regressions.
