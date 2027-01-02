## Why

When an organizer selects a kitty, the member filter should present a clear list of associated people rather than repeating the same member for multiple slots or shared-slot records.

## What Changes

- Deduplicate the selected kitty's member options by member ID.
- Preserve separate slot associations and financial histories; deduplication applies only to the member selector.
- Keep sorting by member name and retain the All members option.
- Prevent stale or out-of-kitty member selections when the kitty selection changes.

## Capabilities

### New Capabilities

- None.

### Modified Capabilities

- `installment-ledger`: The selected-kitty member selector SHALL contain one option per associated member, even when that member holds multiple slots.

## Impact

- Affected UI: kitty/member filtering in `lib/features/ledger/payment_pages.dart`.
- Affected repository/query behavior: selected-kitty holder reads in `lib/features/members/enrollment_repository.dart`, if normalization is moved out of presentation.
- Affected tests: ledger widget and enrollment repository coverage for one-member/multiple-slots and selected-kitty changes.
