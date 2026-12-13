## 1. Kitty detail data

- [x] 1.1 Add or reuse a local query for kitty members, slots, and holder shares; verify repository tests include shared slots and keep each member/slot association distinct.
- [x] 1.2 Provide kitty-filtered due and payment details grouped by cycle, slot, and member; verify tests exclude other kitties and preserve existing ledger status/amount calculations.
- [x] 1.3 Assemble cycle and mode-specific draw, auction, payout, or redemption data; verify repository tests cover each kitty mode and retain the correct cycle context.

## 2. Member detail data and navigation

- [x] 2.1 Add member-filtered activity reads for kitty/slot associations, dues/payments, draw or payout activity, and reliability history; verify results stay grouped by kitty and cycle.
- [x] 2.2 Add kitty and member detail pages with clear summary sections, mode-aware content, and loading/empty/error states; verify widget tests cover both entry points and representative content while existing kitty/member list actions remain available.
- [x] 2.3 Link summaries to existing detailed workflows with the selected kitty, member, or cycle context; verify navigation opens the correct filtered records without replacing existing actions or duplicating financial controls.

## 3. Integration and regression checks

- [x] 3.1 Verify database state is unchanged when opening and refreshing overview-only sections; compare records before and after navigation in a repository/widget integration test.
- [x] 3.2 Run regression tests for existing kitty/member editing, payment recording, draw/auction actions, payouts, redemption, and reliability; verify their previous routes, validation, and saved results still work.
- [ ] 3.3 Measure initialized detail-screen transitions on the documented representative dataset and verify the existing under-100 ms target or record any regression using the documented baseline.
  - Pending validation: no physical Android API 35/iOS 18 baseline device is connected; an emulator result would not satisfy the documented baseline.
- [x] 3.4 Run the full `flutter test` suite, `flutter analyze`, and an Android debug build; verify all pass and no persisted schema or dependency change is introduced.
