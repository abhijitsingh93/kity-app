## Context

See `proposal.md` for motivation and `specs/kitty-member-overviews/spec.md` for user-visible requirements. The app already has kitty, member, ledger, draw, auction, and payout pages backed by local Drift repositories, but those pages are separate. `PaymentRepository.getDues` supports a kitty filter; enrollment, draw, auction, payout, and reliability repositories expose feature-specific data. The main navigation currently opens kitty and member lists.

## Goals / Non-Goals

**Goals:**

- Provide a single entry point for kitty context and a separate entry point for member context.
- Reuse existing local data and feature calculations, grouping results by kitty, slot, member, and cycle.
- Keep each section navigable to its existing detailed workflow, with visible loading, empty, and error states.

**Non-Goals:**

- Add or change financial records, calculations, payment entry, draw selection, auction settlement, or payout behavior.
- Introduce remote services, new dependencies, or new persisted relationship data.
- Replace the existing ledger, draw, auction, payout, or reliability workflows.

## Decisions

1. **Add dedicated kitty and member detail pages without replacing current entry points.** Add a clear “View details” action for each kitty and a detail action for each member. Preserve the current kitty tile tap behavior and existing edit, payment, draw, auction, payout, redemption, and reliability actions. Dedicated pages give each entity a consistent entry point; putting every detail directly into list rows would create clutter and would not support cycle-level drill-down.

2. **Use a compact summary followed by clearly labeled, mode-aware sections.** Show identity, status, and a few key counts/totals first; group roster/slots, dues/payments, cycles, and outcomes into navigable sections. Display Lucky Draw outcomes for draw kitties, auction settlement/payout data for auction kitties, and redemption/valuation data for Retail/Gold kitties. Keep the existing specialized pages available for full workflows instead of rebuilding their controls.

3. **Extend existing read paths rather than creating duplicate financial logic.** Use current repository results for kitty, enrollment, ledger, draw, auction, payout, and reliability data. Add only the focused kitty/member filters or read queries needed for cross-entity views. Preserve existing status and money calculations as authoritative; associate all displayed activity with its original kitty, slot, and cycle.

4. **Load and report sections independently.** Keep loading, empty, and failure feedback scoped to the affected section. This lets useful details remain available if one dataset fails, while avoiding empty-looking success states for failed reads. Use scrollable section cards and clear navigation labels to keep the overview usable on phone screens.

5. **Treat overview pages as read-only and protect existing workflows.** Overview loads and refreshes must not write database records. Keep mutation actions in their existing workflows and retain their current navigation affordances; this minimizes behavioral risk and avoids reimplementing financial rules.

6. **Add focused integration and regression coverage.** Test kitty/member navigation, shared-slot holders, kitty/member/cycle filtering, mode-specific sections, empty/error states, and deep links. Compare relevant database state before and after overview-only navigation. Run existing tests covering kitty/member CRUD, payments, draws, auctions, payouts, redemptions, and reliability, then run the full Flutter suite, analysis, and an Android debug build.

## Risks / Trade-offs

- [Combining several repositories can issue many reads and make details slow] → Reuse indexed local queries, load independent sections asynchronously, and measure with the established representative dataset.
- [A member can participate in many slots and cycles] → Group and label records by kitty and cycle and keep long sections scrollable rather than flattening all details into one card.
- [Duplicated calculations could disagree with the ledger or payout workflows] → Present repository-calculated values and link to existing workflows; do not recalculate totals in the widgets.
- [One section can fail while others succeed] → Show the error within that section and retain successful sections rather than substituting an empty state.
- [New detail navigation could hide familiar actions or alter existing paths] → Preserve current list taps and action menus, add separate detail actions, and verify existing workflows with regression tests.

## Migration Plan

No persisted schema change is expected. Deploying the new read queries and navigation requires no data migration; rollback consists of removing the detail entry points and pages while leaving all existing local records and workflows unchanged.
