## Context

The app is feature-oriented, uses Drift/SQLite for local-first storage, repositories for data access, and `StatefulWidget`/`setState` for presentation state. The current source and tests are structurally healthy: application/test analysis is clean and the existing suite has 84 passing tests.

The remaining changes are cross-cutting because lifecycle safety appears in multiple feature pages, PDF rendering affects several document services, integration coverage spans the app shell and repositories, and performance work requires evidence before optimization.

## Goals / Non-Goals

**Goals:**

- Prevent stale async UI updates across navigation, dialogs, exports, restores, and page disposal.
- Ensure PDF exports render Unicode and rupee currency correctly.
- Establish repeatable end-to-end coverage for critical offline workflows.
- Make safe, incremental maintainability improvements without redesigning the app.
- Identify measurable dashboard bottlenecks before applying query or caching changes.

**Non-Goals:**

- A full MVVM, Riverpod/Bloc, or dependency-injection migration.
- A declarative router rewrite.
- A remote API or synchronization architecture.
- Major dependency upgrades or a visual redesign.
- Premature caching or eager query optimization without measurements.

## Decisions

### 1. Use explicit mounted/context checks rather than a global async framework

Apply `mounted` checks immediately after awaited operations that feed UI state, and use `context.mounted` after awaits that access navigation or dialogs. Keep the existing `StatefulWidget` model so the change remains low-risk.

Alternatives considered:

- Central state-management rewrite: rejected due to scope and lack of a confirmed architectural blocker.
- Automatic cancellation for every operation: rejected because database mutations may need to finish atomically even if the originating screen closes.

### 2. Centralize PDF font configuration

Load one licensed Unicode TTF asset and configure the document factory and PDF widgets to use it. Add a regression test that verifies rupee and representative Unicode text are included without font-missing warnings.

Alternatives considered:

- Replace `₹` with `Rs.`: rejected because existing requirements and UI use the rupee symbol.
- Generate only rasterized values: rejected because it would reduce PDF text quality and accessibility.

### 3. Add integration_test incrementally

Create an Android integration suite around one stable app entry point and a dedicated test database or controlled fixture data. Start with PIN, payment, draw/payout, and backup/restore workflows. Use stable widget keys and avoid external network calls.

Alternatives considered:

- Flutter Driver legacy tests: rejected because the integration_test package is the current modern approach.
- Expanding only widget tests: rejected because they do not exercise navigation, platform integration, and persisted state together.

### 4. Benchmark dashboard queries before optimization

Capture a representative timing/fixture baseline for dashboard loading. If evidence confirms a bottleneck, parallelize independent reads or combine narrow SQL queries; otherwise leave the implementation unchanged.

Alternatives considered:

- Immediate speculative caching: rejected because it adds invalidation and stale-state complexity.
- Moving all work to background isolates: rejected because SQLite access and small offline datasets do not justify it yet.

### 5. Split widgets only after behavior-level tests exist

Extract stateless/reusable widgets from the large page files in small patches. Preserve public constructors, state ownership, and repository boundaries unless a test shows a reason to change them.

Alternatives considered:

- Introducing ViewModels across all features: rejected as a high-risk broad rewrite.
- Leaving files unchanged: rejected because maintainability risk will compound with more features.

### 6. Upgrade dependencies in patches/minors, not all at once

Audit lockfile resolutions and upgrade direct/package groups separately. Validate analysis and tests after each batch. Defer major upgrades, especially package APIs that may break application behavior.

## Risks / Trade-offs

- **Mounted guards can be missed in deeply nested async callbacks** → Use a lifecycle review checklist and widget tests that dispose pages during pending operations.
- **A Unicode font asset increases APK size** → Select one compact font covering the app's required scripts and verify APK size after the change.
- **Integration tests can become environment-sensitive** → Use controlled database fixtures, stable keys, and Android-only or emulator-backed flows with no remote dependency.
- **PDF font licensing or glyph coverage may be incomplete** → Confirm font licensing and test names, Hindi/Unicode text, and rupee output before acceptance.
- **Widget extraction could change layout constraints** → Extract only stateless or self-contained sections and run layout/widget tests.
- **Package upgrades could change platform behavior** → Batch by package family and run Android build, tests, and smoke flows after each batch.

## Migration Plan

1. Add lifecycle and PDF regression tests.
2. Fix async UI lifecycle guards and add the Unicode font.
3. Add isolated integration-test infrastructure and critical workflows.
4. Benchmark dashboard loading; apply only evidenced optimizations.
5. Extract reusable widgets in small, test-backed patches.
6. Upgrade patch/minor dependencies in controlled batches.
7. Run formatting, application/test analysis, the full test suite, integration tests, and a release APK build.

Rollback is file-and-commit based: each work item should remain independently reviewable so a failing patch batch can be reverted without rolling back unrelated behavior.

## Open Questions

No open questions are required to start the planning or implementation sequence. Targeted choices such as the exact Unicode font and integration fixture strategy are implementation details that can be resolved while applying the change.
