## Context

The enrollment form currently initializes `TextEditingController(text: '1')` and allows the organizer to enter or change the slot/ticket number. The repository stores slots in the `kittySlots` table, whose unique key is the combination of kitty and slot number.

The existing `EnrollmentRepository.getSlots(String kittyId)` returns slot records ordered by slot number. It is the most local source for calculating the next available number. See `proposal.md` for motivation and the modified member-kitty-association specification for observable behavior.

## Goals / Non-Goals

**Goals:**
- Generate a valid positive slot/ticket number for the selected kitty.
- Populate it automatically on form open and kitty change.
- Prevent manual editing.
- Preserve repository-level validation and database uniqueness.

**Non-Goals:**
- Supporting separate slot and ticket number domains.
- Introducing renumbering or migrating existing slots.
- Changing share-ratio, due-generation, or shared-slot behavior.

## Decisions

- **Choose the smallest positive unused number.**
  The repository will sort the selected kitty's existing slot numbers and find the smallest positive integer absent from the set. This is preferable to simply returning the highest number plus one because it can reuse a gap left by an existing data state while remaining unique.
  Alternative: always use `max + 1`; rejected because it can skip valid lower numbers and provides no gap recovery behavior.

- **Expose a repository lookup rather than calculate in the UI.**
  Add `Future<int> getNextSlotNumber(String kittyId)` to `EnrollmentRepository`. The UI calls it after reading the selected kitty and repository tests can verify the calculation independently.
  Alternative: calculate in the UI from `getSlots`; rejected because it duplicates the business rule and weakens testing.

- **Maintain a generated controller as form state.**
  Keep the slot number text controller but mark the field disabled and update its text only after the repository lookup succeeds for the selected kitty. On kitty change, load the new number asynchronously and avoid displaying stale state by clearing or updating the controller only for the latest selected kitty.
  Alternative: replace the text field with static text; rejected because the save path already consumes a text controller and static text would require broader form changes.

- **Keep final validation in `createSlot`.**
  `createSlot` continues to reject non-positive numbers and relies on the existing `(kittyId, slotNumber)` unique key. The generated value is submitted normally, and the save path remains responsible for showing repository errors.

## Risks / Trade-offs

- **Concurrent enrollment may choose the same number** → The database's unique key prevents duplicate slots. The repository should recheck or surface the existing uniqueness error through the save path.
- **An asynchronous kitty lookup may finish after a later selection** → Track the selected kitty and apply a result only when it still matches the current selection.
- **Number lookup fails** → Keep save disabled until a valid number is available and show the repository/form error state consistently.
- **A slot is removed or inactive** → The lookup uses all persisted slot records for the kitty unless a delete or inactive-state rule is intentionally changed.

## Migration Plan

No data migration is required. Existing slot records remain unchanged. The form behavior changes only for newly opened enrollment forms.

No rollback migration is required; rollback restores manual editing and removes the lookup call.
