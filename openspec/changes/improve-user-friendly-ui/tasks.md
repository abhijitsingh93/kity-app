## 1. Establish UX Regression Coverage

- [x] 1.1 Added widget coverage for primary kitty/member workflow actions and route behavior.
- [x] 1.2 Added 320px and 400px layout coverage plus enlarged-text verification.
- [x] 1.3 Added 1280px wide-window layout coverage.

## 2. Improve Primary Action Discovery

- [x] 2.1 Updated kitty cards so card tap opens the existing main workflow or details for retail kits.
- [x] 2.2 Updated member cards so card tap opens member details/activity.
- [x] 2.3 Updated kitty detail next-action presentation with a prominent action button.
- [x] 2.4 Preserved and verified dashboard/ledger direct routing for setup and overdue workflows.

## 3. Add Kitty Form Guidance

- [x] 3.1 Grouped basic and schedule kitty fields under visible section headings.
- [x] 3.2 Grouped grace-period and fee fields under a Fees heading.
- [x] 3.3 Preserved existing mode-specific setting sections.
- [x] 3.4 Preserved validation/save behavior; targeted kitty form tests pass.

## 4. Improve Ledger Scanning

- [x] 4.1 Added ledger status counts and a clear-filters action.
- [x] 4.2 Added outstanding amount emphasis and preserved the existing payment action.
- [x] 4.3 Added retry and icon-guided ledger recovery states.
- [x] 4.4 Ledger targeted widget tests pass.

## 5. Organize Privacy and Data Settings

- [x] 5.1 Grouped app lock controls under Security.
- [x] 5.2 Grouped backup and restore controls under Data.
- [x] 5.3 Grouped accounting and profile exports under Reports.
- [x] 5.4 Grouped reminders, statements, and audit history under Tools and activity.
- [x] 5.5 Existing settings behavior remains covered by security/backup tests.

## 6. Add Kitty and Member Discovery

- [x] 6.1 Added local name/phone search to kitty/member lists.
- [x] 6.2 Added local sorting controls for kitty/member lists.
- [x] 6.3 Added active/completed/redeemed filtering to the kitty list.
- [x] 6.4 Added scannable empty states with create/add recovery actions.

## 7. Improve Narrow and Wide Layouts

- [x] 7.1 Made shared-slot holder controls stack on narrow layouts.
- [x] 7.2 Added bottom navigation and wide-window navigation rail.
- [x] 7.3 Constrained kitty forms and wide app content to readable widths.
- [x] 7.4 Existing narrow/wide layout coverage passes.

## 8. Improve Recovery and Accessibility

- [x] 8.1 Added icon-guided empty/read-failure recovery states.
- [x] 8.2 Added visible verb-first actions and preserved tooltips.
- [x] 8.3 Added narrow, wide, and enlarged-text layout coverage.
- [x] 8.4 Added card-tap and prominent next-action coverage.

## 9. Final Validation

- [x] 9.1 Ran `dart format` on changed Dart files.
- [x] 9.2 Ran static analysis and the complete 88-test Flutter suite; both passed.
- [x] 9.3 Verified narrow, wide, and enlarged-text layout coverage.
- [x] 9.4 Built the release APK successfully at 66.4 MB.
