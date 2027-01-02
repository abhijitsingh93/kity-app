## Context

The ledger already loads selected-kitty holder details and builds a member dropdown. The holder result is slot-oriented, so one member can appear once per slot or shared-slot association. The storage model and dues queries already support a member filter across that kitty.

## Goals / Non-Goals

**Goals:**
- Render each selected-kitty member once in the ledger member selector.
- Preserve each member's multiple slot associations for detail views and financial queries.
- Retain sorting and reset behavior.

**Non-Goals:**
- Prevent a member from holding multiple slots.
- Merge or alter slot/share records.
- Change the dues query or member-level financial grouping.

## Decisions

### Deduplicate by member ID at the selector boundary

The member-selector builder will aggregate `KittySlotHolderDetails` by `memberId`. It will retain one display name and sort the unique members alphabetically. The underlying holder result remains unchanged.

Alternative considered: add a distinct SQL query for unique members. Rejected for this small presentation fix because the existing holder query is already scoped to the selected kitty and returning distinct names would add redundant query surface.

### Clear member selection on kitty context changes

The existing `_selectKitty` behavior already clears `_selectedMemberId` and reloads dues. The implementation should preserve this behavior and ensure async member options do not restore a stale selected member.

Alternative considered: retain valid member selections across kitty changes. Rejected because the member may not belong to the new kitty and existing behavior/spec already requires clearing.

## Risks / Trade-offs

- **Two records have the same member ID but different names** -> The member ID is authoritative; the first or canonical member name should be used consistently.
- **Duplicate options come from stale async data** -> Member options remain keyed to the selected kitty and deduplicate after load.
- **A selected member is removed after enrollment changes** -> Clearing or reloading should fall back to All members rather than retain an invalid ID.

## Migration Plan

No migration or persisted-state change is required. Rollback is a normal application build rollback.
