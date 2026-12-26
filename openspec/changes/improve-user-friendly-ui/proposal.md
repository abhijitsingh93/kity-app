## Why

The Kitty app is functionally complete and has strong offline workflows, but routine organizer tasks can require popup-menu discovery, long flat forms, dense ledger rows, crowded settings, and search-free lists. These patterns increase the steps needed to complete common work and make first-use guidance harder to find.

This change improves daily task clarity without redesigning the local data model or changing financial behavior.

## What Changes

- Make primary kitty and member actions visible and keep destructive or advanced actions secondary.
- Turn the kitty form into clear sections or a guided step flow while preserving existing fields and validation.
- Improve ledger scanning with outstanding amounts, status counts, clear filters, and prominent payment actions.
- Group privacy, backup, export, reminder, statement, and audit controls into understandable settings sections.
- Add search and sorting to kitty and member lists.
- Improve empty states and read failures with one clear recovery action.
- Adapt enrollment and other dense forms for narrow screens.
- Support wide windows with constrained content, responsive navigation, and no horizontal overflow.
- Preserve visible labels, consistent action verbs, text scaling, and accessibility.

No database schema, repository contract, financial calculation, or offline workflow behavior is intended to change.

## Capabilities

### New Capabilities

- `guided-user-workflows`: Clear next-action, form-section, recovery, and confirmation experiences for organizers.
- `list-discovery`: Search, sorting, filtering, and scannable empty states for kitty and member lists.
- `responsive-accessible-layout`: Mobile and wide-window layout adaptation, narrow-screen controls, and text-scaling behavior.

### Modified Capabilities

- `end-user-guidance`: Dashboard and detail views must expose the next useful action and make routine task routing easier to discover.

## Impact

- Affected UI: dashboard, kitty/member lists and forms, enrollment, ledger, detail views, settings, and reminder/statement pages.
- Affected tests: widget tests for layout, overflow, text scaling, search/filtering, form sections, and action routing.
- No new service or database dependency is required.
