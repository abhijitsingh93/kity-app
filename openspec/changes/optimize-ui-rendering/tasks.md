## 1. Establish Rendering Regressions

- [x] 1.1 Add widget test instrumentation that records repository load calls when a detail page rebuild occurs, and verify unchanged rebuilds do not start duplicate loads.
- [x] 1.2 Add widget coverage for switching primary tabs and resizing between narrow and wide layouts, and verify selected tab and page state are retained.
- [x] 1.3 Add kitty/member search tests that enter rapid text, advance the debounce interval, and verify only the final filtered result is rendered.
- [x] 1.4 Add random-draw widget coverage that verifies candidate timing rebuilds the candidate presentation and preserves success and error outcomes.

## 2. Cache Build-Sensitive Futures

- [x] 2.1 Update kitty detail next-action loading to store a state-owned future and replace it only on reload-token or redemption changes; verify unrelated rebuild tests trigger no duplicate load.
- [x] 2.2 Update kitty detail section content, audit history, and enrollment installment-preview futures to use state-owned futures; verify refresh or relevant input changes replace them once.
- [x] 2.3 Confirm existing ledger, dashboard, draw, payout, member-history, and association futures remain explicitly invalidated and add no global cache or repository changes; verify existing workflow tests pass.

## 3. Retain Primary Navigation State

- [x] 3.1 Update the home shell presentation to retain one page instance per primary destination while preserving the existing selected-index and ledger-context behavior; verify tab switches retain search/filter/scroll state.
- [x] 3.2 Preserve the selected destination across phone bottom-navigation and wide-window navigation-rail layout changes; verify responsive widget tests pass.

## 4. Batch Local Search Presentation

- [x] 4.1 Add a 200 ms cancelable search debounce to the kitty list and cache the latest final filtered/sorted result; verify rapid typing renders the final match and timer disposal is safe.
- [x] 4.2 Add the same local search batching behavior to the member list without changing name/phone matching or sort semantics; verify existing member search tests pass.

## 5. Isolate Random-Draw Animation Rebuilds

- [x] 5.1 Extract the periodic candidate presentation to a small stateful or animated widget owned by the existing random-draw dialog; verify candidate timers rebuild only that presentation.
- [x] 5.2 Verify the existing draw winner success, lock, override, cancellation, and error paths remain unchanged after timer isolation.

## 6. Final UI Rendering Validation

- [x] 6.1 Run targeted kitty, member, overview, audit, ledger, and draw widget tests and verify no duplicate-load or layout regressions.
- [x] 6.2 Run `dart analyze lib test integration_test` and the complete Flutter test suite and verify no warnings or failures are introduced.
- [x] 6.3 Run `dart format` on changed Dart and test files and verify the worktree contains only approved UI-rendering proposal and implementation changes.
