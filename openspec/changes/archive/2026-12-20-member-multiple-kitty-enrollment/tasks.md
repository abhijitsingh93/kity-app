## 1. Member association data

- [x] 1.1 Add a typed member-kitty-slot association query over the existing local relations and verify repository tests return separate slots across multiple kitties with their share and status.
- [x] 1.2 Cover members with no associations and inactive or completed slots/kitties; verify empty and historical results are returned without losing status.

## 2. Member association experience

- [x] 2.1 Add a member-level associations screen and navigation from the member list; verify widget tests show kitty, slot, share, status, loading/error states, and an empty state.
- [x] 2.2 Add an enrollment entry point from the association screen that preselects the member in the existing form; verify the selected member and shared-slot editing remain usable.
- [x] 2.3 Verify cancelling an additional enrollment creates no slot and leaves previously listed associations unchanged.

## 3. Integration and regression checks

- [x] 3.1 Verify the same member can be listed in separate kitty slots without merging their shares, installment responsibilities, payments, or kitty-specific history.
- [x] 3.2 Run focused member/enrollment tests and `flutter analyze`; verify all checks pass and no schema migration or new external dependency is required.
