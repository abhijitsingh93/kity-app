## Why

The Kitty app has a strong offline architecture and passes its current 84-test suite, but the exploration found two P1 production risks: asynchronous UI operations can update disposed widgets, and profile or statement PDFs may render rupee symbols and Unicode content incorrectly. The app is also not covered by an end-to-end integration suite, and several large presentation files may become harder and more expensive to maintain.

This change is needed now to harden the existing application before adding more features, without introducing a broad architectural rewrite.

## What Changes

- Guard asynchronous UI workflows against widget disposal and surface recoverable failures consistently.
- Render PDF exports with Unicode-compatible fonts so rupee amounts and non-Latin text do not disappear or produce font warnings.
- Add integration coverage for PIN unlock, payment, Lucky Draw/Auction payout, and encrypted backup/restore workflows.
- Measure and reduce dashboard database-query overhead only after adding timing evidence.
- Extract reusable widgets from the largest screens and pages incrementally.
- Upgrade dependencies in low-risk patch/minor batches, followed by full analysis and test validation.
- Add a maintainable test and validation strategy, including code coverage for critical flows.

No public API removals or intentional user-interface redesign are planned. Dependency upgrades will avoid major-version migrations unless a separate compatibility change is approved.

## Capabilities

### New Capabilities

- `production-lifecycle-safety`: Requirements for preventing disposed-widget updates and for consistent async success, cancellation, and failure reporting.
- `flutter-integration-validation`: Requirements for repeatable end-to-end validation of critical mobile workflows.

### Modified Capabilities

- `backup-accounting-export`: Profile and statement PDFs must support readable Unicode, Indian rupee formatting, and distinct cancellation, success, and failure outcomes.
- `offline-data`: Async and database workflows must preserve local data integrity and must not cause stale UI updates after navigation or disposal.

## Impact

- Affected UI: [lib/main.dart](/D:/code/kity%20app/lib/main.dart), settings, dashboard, overview, member, kitty, ledger, draw, payout, and export pages.
- Affected services: profile and statement PDF/document generation, encrypted backup/restore, app locking, and dashboard repository queries.
- Affected dependencies: PDF/document font assets, and patch/minor package upgrades resolved by the existing lockfile.
- Affected tests: widget tests, repository/workflow tests, and a new integration-test suite.
