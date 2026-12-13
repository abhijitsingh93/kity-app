## Context

See `proposal.md` for motivation and `specs/installment-ledger/spec.md` for the user-visible contract. The main ledger currently calls `PaymentRepository.getDues` without filters and applies status chips in the UI. The repository already accepts optional `kittyId` and `memberId`; kitty and enrollment repositories can provide selector data. `LedgerPage` is also reused inside kitty/member details with fixed context.

## Goals / Non-Goals

**Goals:**
- Keep the main ledger's initial view unfiltered and apply kitty/member criteria through the existing query.
- Populate member choices from the selected kitty's actual slot holders.
- Preserve the current status filter and detail-page ledger behavior.

**Non-Goals:**
- Change enrollment, payment, due-status, or penalty rules.
- Add database fields, migrations, or a new filtering abstraction.
- Add a global member selector independent of a selected kitty.

## Decisions

1. **Load selector data through existing repositories.** Supply the unscoped ledger with kitty and enrollment repository access in addition to its payment repository. Use the kitty repository to populate All kitties and `getSlotHoldersForKitty` for the selected kitty's member options. Deduplicate member choices by member ID because one member can hold multiple slots, and present each member once. Use `getDues(kittyId:, memberId:)` for the actual ledger rows instead of loading every due and filtering the full list in the widget.

2. **Keep filter state in the ledger page.** Start with no selected kitty/member. Selecting a kitty loads its associated members, resets any previous member selection, and reloads dues. Selecting a member reloads dues with both IDs; All members passes a null member ID. Clearing the kitty selection clears the member selection and restores all dues. Continue applying the existing status chip to the resulting rows.

3. **Expose selectors only for the unscoped ledger.** The main navigation entry provides selector data. Ledger pages launched with a fixed kitty/member context from detail screens retain their current presentation and filtering; they do not offer controls that would contradict that context.

4. **Do not migrate the database.** The required query keys and relationships already exist. A schema change or caching layer would add complexity without improving correctness for this feature.

## Risks / Trade-offs

- **A member may appear in several slots in one kitty** → Deduplicate selector options by stable member ID while leaving separate slot dues intact in ledger results.
- **Changing a kitty while member options are loading could show stale choices** → Clear the selected member and choices immediately, and only display choices loaded for the current kitty.
- **The all-dues query remains larger than a filtered query** → Preserve the requested all-record default and use repository filters as soon as the organizer narrows the view.

## Migration Plan

No database migration or data conversion is required. Rollback consists of removing the UI filters; existing records and repository behavior remain compatible.
