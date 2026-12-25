## 1. Setup Guidance

- [x] 1.1 Add setup-progress derivation from existing kitty, member, slot, and payment records; verify test cases for no kitties, missing enrollments, and complete setup.
- [x] 1.2 Add a setup checklist to the dashboard and route each incomplete step to an existing workflow; verify the checklist is accurate after create, enroll, and payment actions.

## 2. Actionable Dashboard

- [x] 2.1 Make active-kitty and overdue-due summaries open relevant existing views with appropriate context; verify navigation and preserved filters.
- [x] 2.2 Make upcoming draw cards open the corresponding kitty draw cycle; verify the correct kitty and cycle are shown.

## 3. Kitty Next Actions

- [x] 3.1 Add a single prioritized next-action recommendation to kitty detail; verify no-enrollment, cycle-ready, and completed states.
- [x] 3.2 Route recommendations to existing Lucky Draw, Auction, payout, enrollment, or ledger workflows without changing those workflows; verify navigation in each supported kitty mode.

## 4. Regression Safety

- [x] 4.1 Add or update widget tests for dashboard and kitty-detail guidance; verify existing metrics and detail sections remain visible.
- [x] 4.2 Run the focused dashboard, detail, ledger, enrollment, and draw/auction test files; verify all prior behavior remains passed.
- [x] 4.3 Run the full Flutter test suite and `flutter analyze`; verify no failures or analyzer issues.
- [x] 4.4 Run `openspec validate improve-end-user-guidance --strict`; verify the proposal is valid and all required artifacts are complete.
