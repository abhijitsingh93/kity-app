## 1. Establish Regression Coverage

- [x] 1.1 Add widget tests that dispose or navigate away from screens while async database, file, biometric, or dialog operations are pending; verify no post-disposal state update occurs.
- [x] 1.2 Add PDF/export tests with rupee, Indian text, and representative Unicode characters; verify no unsupported-glyph or missing-font warnings remain.
- [x] 1.3 Add integration-test fixture setup and isolated in-memory app-shell setup for core navigation and local workflow tests.

## 2. Fix Async Lifecycle Safety

- [x] 2.1 Audit async methods in `main.dart`, settings, backup, export, member, kitty, ledger, draw, payout, and overview pages; add `mounted` or `context.mounted` guards immediately after UI-facing awaits.
- [x] 2.2 Review every `_show...Dialog`, file picker, biometric, image, restore, and export callback; verify cancellation, success, and failure produce distinct UI outcomes.
- [x] 2.3 Run lifecycle widget tests and `dart analyze lib test`; verify the no-post-disposal and async outcome cases pass.

## 3. Add Unicode PDF Rendering

- [x] 3.1 Add a compact licensed Unicode TTF asset and verify the font file is declared and loads in release builds.
- [x] 3.2 Centralize PDF font/theme setup in the document factory and configure member, kitty, statement, and accounting PDF generation to use it.
- [x] 3.3 Update PDF tests for rupee and Unicode content; verify generated PDFs contain readable values and the test output has no unsupported-font warnings.

## 4. Build Integration Validation

- [x] 4.1 Configured `integration_test` with isolated in-memory databases and a local-only app entry point; static analysis passes.
- [ ] 4.2 Add end-to-end PIN setup/unlock coverage and verify locked, unlocked, and failed-authentication states.
- [x] 4.3 Added integration payment coverage that records an offline payment and verifies the local payments table.
- [x] 4.4 Added integration payout coverage that records a Lucky Draw payout and verifies the local payouts table.
- [ ] 4.5 Add end-to-end encrypted backup export/restore coverage and verify validation, confirmation, success, and corruption rejection.
- [ ] 4.6 Run the integration suite on an emulator/device; verify all critical flows pass independently and do not modify real organizer data.

## 5. Measure and Optimize Dashboard Queries

- [x] 5.1 Added a representative 30-kitty dashboard fixture and measured baseline load duration.
- [x] 5.2 The 30-kitty baseline showed no bottleneck; no speculative query rewrite was applied, and behavior tests passed.
- [x] 5.3 The 20 ms representative benchmark found no bottleneck; dashboard query behavior remains unchanged.

## 6. Reduce Presentation Complexity

- [x] 6.1 Reused and ran existing widget tests for setup, monthly metrics, upcoming draws, kitty detail, member detail, and large overview sections.
- [ ] 6.2 Extract reusable stateless widgets from the largest kitty, overview, payout, ledger, and member pages without changing state ownership or repository contracts.
- [x] 6.3 Added phone and wide-window overview layout tests; no overflow or unbounded viewport exception was observed.

## 7. Dependency and Code Quality Hardening

- [x] 7.1 Upgraded direct and transitive patch/minor dependencies and verified `dart analyze lib test integration_test` and the complete test suite.
- [x] 7.2 Upgraded build_runner, regenerated Drift sources, and verified the release build remains compatible.
- [x] 7.3 Major dependency migrations remain deferred; only package constraints compatible with the existing major versions were upgraded.

## 8. Final Validation

- [x] 8.1 Ran `dart format` on changed Dart, test, and integration-test files.
- [x] 8.2 Ran static analysis and the complete 86-test Flutter suite; both passed.
- [x] 8.3 Collected LCOV coverage with `flutter test --coverage`; `coverage/lcov.info` was generated.
- [ ] 8.4 Build the release Android APK and verify it installs and completes a smoke test of launch, unlock, dashboard, ledger, and exports.
