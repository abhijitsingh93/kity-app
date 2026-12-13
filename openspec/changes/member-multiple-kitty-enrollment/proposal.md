## Why

Organizers need to associate one member with more than one kitty and see those associations together. The existing enrollment flow can create separate slot-holder records for a member in different kitties, but the Members page does not make cross-kitty participation visible or manageable from the member's record.

## What Changes

- Add a member-level view of the kitty slots in which that member participates.
- Allow an organizer to start another kitty enrollment from the member's associations view without replacing existing enrollments.
- Keep each kitty's slot, share ratio, dues, payment, and reliability history independent.

## Capabilities

### New Capabilities

- `member-kitty-associations`: View and manage a member's distinct enrollments across multiple kitties.

### Modified Capabilities

None.

## Impact

- Affected areas: member navigation and UI, enrollment/member repositories, and local Drift queries.
- The existing `Members` → `SlotHolders` → `KittySlots` → `Kitties` relations already permit one member to participate in different kitties. The change should build on that model; a new relationship table is not expected.
- No new dependency or network service is expected.
