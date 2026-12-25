## Why

The enrollment form currently requires the organizer to type a slot/ticket number and initializes it with an arbitrary value of `1`. This makes repeated enrollment prone to duplicates and incorrect manual entry. The app already stores each kitty's slot records locally, so it can determine a valid next number automatically.

## What Changes

- Disable editing of the slot/ticket number field on the enrollment form.
- Automatically populate the field with the next valid positive number for the selected kitty.
- Recalculate the number whenever the selected kitty changes.
- Submit the generated number through the existing enrollment repository flow.
- Preserve repository-level validation that slot numbers are positive and unique within a kitty.

## Capabilities

### New Capabilities

- None.

### Modified Capabilities

- `member-kitty-associations`: The existing additional-member enrollment flow will automatically populate a disabled kitty-specific slot/ticket number.

## Impact

- Affected UI: `lib/features/members/enrollment_pages.dart`.
- Affected repository: `lib/features/members/enrollment_repository.dart`, including a next-available-number lookup derived from existing slot records.
- Affected tests: Enrollment form and repository tests covering initial population, kitty switching, disabled editing, and uniqueness.
