## 1. Add selector data and controls

- [x] 1.1 Provide kitty and enrollment repositories to the unscoped ledger while leaving detail-page ledger contexts fixed; verify detail-page ledger tests still open with their current kitty/member context.
- [x] 1.2 Add the Kitty selector defaulting to All kitties and populate the optional Member selector from unique members associated with the selected kitty; verify the member selector is hidden before kitty selection and defaults to All members afterward.

## 2. Apply filters and verify interactions

- [x] 2.1 Pass selected kitty and optional member IDs to the existing dues query, clear the member selection when the kitty changes or is cleared, and preserve status filtering; verify widget tests cover all dues by default, kitty-only dues, member-only dues within a kitty, and filter reset.
- [x] 2.2 Verify the selected kitty's member list excludes members without an association and lists a member only once when they hold multiple slots; cover these cases in focused ledger widget tests.

## 3. Validate the change

- [x] 3.1 Run focused ledger and detail-page widget tests and verify the full suite and `flutter analyze` pass.
