## Why

The unscoped ledger currently shows dues across every kitty and member, while only providing status filters. Organizers need to narrow the list to a kitty and optionally a member to review collections without losing the all-records overview.

## What Changes

- Add a Kitty selector to the main ledger, defaulting to All kitties.
- When a kitty is selected, show an optional Member selector populated with that kitty's associated members; default it to All members.
- Apply kitty and member filters together with the existing status filter. Reset the member selection when the kitty changes.
- Keep ledger pages opened from kitty or member details scoped to their existing context.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `installment-ledger`: Specify filtering ledger dues by kitty and optionally by a member associated with that kitty.

## Impact

- UI: `LedgerPage` and its main navigation entry; context-specific ledger pages retain their existing fixed filters.
- Existing data access: `PaymentRepository.getDues` accepts kitty/member filters, and `EnrollmentRepository.getSlotHoldersForKitty` provides kitty-associated member choices.
- No database migration or new dependency is expected.
