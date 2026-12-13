## Context

See `proposal.md` for motivation and `specs/member-kitty-associations/spec.md` for user-visible requirements. `Members`, `SlotHolders`, and `KittySlots` already represent one member's participation in separate kitty slots; `EnrollmentFormPage` creates those enrollments, while `MemberListPage` currently opens only member editing and reliability history.

## Goals / Non-Goals

**Goals:**

- Reuse the current local relationship model to retrieve all slot associations for one member.
- Expose a member-level associations screen and pass the selected member into the existing enrollment flow.
- Keep historic/inactive associations visible and preserve current share and financial calculations.

**Non-Goals:**

- Add a separate member-to-kitty table or duplicate enrollment data.
- Change slot creation, installment calculations, payment allocation, or kitty lifecycle rules.
- Add cloud synchronization or external dependencies.

## Decisions

1. **Use a dedicated member associations screen.** Add a discoverable action from each member row that opens a list of the member's kitty slots. A separate screen is preferable to expanding every member row, which would make the existing member list harder to scan and would not scale well for members with many slots.

2. **Query the existing relationship tables.** Add a typed association result and a repository query joining slot holders to slots and kitties, filtered by member ID. Include kitty name/status, slot number/activity, and the holder's share. Keep inactive slots and non-active kitties in the results so historical relationships are not hidden. Reuse the established local Drift database and repository pattern instead of introducing a new table.

3. **Pass a member ID into the existing enrollment form.** When enrollment starts from the associations screen, initialize the form with that member selected as a holder at the default full-slot share. Keep the existing kitty selection, slot-number validation, shared-holder editing, and transactional slot creation unchanged. This avoids creating a second enrollment workflow with divergent validation.

4. **Keep financial and reliability records scoped to their existing keys.** Association display is only a navigation and summary layer; it must not aggregate unrelated dues, payments, or kitty-specific history. Existing repositories remain authoritative for those records.

5. **Add focused repository and widget coverage.** Repository tests should prove a member's associations span multiple kitties and preserve distinct slot/share/status values. Widget tests should verify navigation, empty-state behavior, the preselected member, and cancellation without a new association.

## Risks / Trade-offs

- [A member can have many historical slots, making one screen long] → Use a scrollable list with each slot represented separately and preserve kitty/slot labels.
- [A member preselected from the new entry point could be confused with a kitty-wide enrollment] → Show the member's name in the enrollment form and retain existing share controls.
- [A query could omit or combine shared-slot records] → Return one association per slot-holder relation and test shared-slot and multi-kitty cases.

## Migration Plan

No persisted schema change is expected because the existing foreign-key relationships contain the required data. Deploying the UI and read query requires no data migration. Rollback consists of removing the new navigation/query path; existing enrollment records remain untouched.
