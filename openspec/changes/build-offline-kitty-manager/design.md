## Context

The workspace has OpenSpec configuration but no Flutter source, tests, or package manifest. The product behavior is defined in the capability specs; the implementation must establish the mobile app and its local persistence from scratch. See `proposal.md` for motivation and the capability specs for user-visible requirements.

The initial Flutter app targets Android and iOS phones, using the minimum OS versions declared by the selected Flutter plugins. Device-specific contacts, biometrics, file access, and sharing will be behind platform-supported interfaces so unsupported features degrade explicitly rather than blocking core workflows.

## Goals / Non-Goals

**Goals:**
- Keep kitty operations and financial records available without network access or a backend.
- Preserve ledger and payout integrity across updates, backup, and restore.
- Support the supplied feature set with maintainable Flutter modules and testable domain calculations.
- Measure local navigation against the specified sub-100 ms target on a documented representative dataset.

**Non-Goals:**
- Cloud synchronization, accounts, remote administration, or mandatory online services.
- Automatic message delivery or guarantees about third-party messaging and storage services.
- A web or desktop client in the initial mobile implementation.

## Decisions

1. **Use Flutter with a feature-oriented application structure.** Keep kitty groups, members, ledger, draws/payouts, statements, dashboard, security, and backup as separate feature modules. Put financial rules in domain services independent of widgets and storage. Use repositories as the boundary between those rules and local persistence. This keeps calculations unit-testable and avoids coupling business behavior to device plugins. A single large screen-oriented module was considered but would make the financial workflows harder to test and evolve.

2. **Use SQLite through Drift as the typed local persistence layer.** Drift provides typed queries, schema migrations, transaction support, and SQLite foreign-key enforcement needed for ledger integrity. An in-memory-only store or key-value database was rejected because cross-entity financial updates and reporting require relational constraints and transactions. Enable and verify foreign keys on every database connection; run related payment, payout, winner, and audit updates atomically.

3. **Normalize the domain model around kitties, cycles, people, slots, and ledger entries.** Keep stable IDs for kitties, members, cycles, and transactions. Represent a ticket/slot separately from its holder records so one slot can have multiple holders with configured shares and one person can hold multiple slots. Link each payment to a holder/enrollment and cycle; store due-date data separately from payment events so partial and advance payments remain traceable. Keep auction terms, retail valuation snapshots, payout allocations, and audit snapshots as historical records rather than recomputing them from mutable current settings.

4. **Use integer paise for every persisted and calculated monetary amount.** Isolate pot, commission, penalty, installment balance, payout, and dividend calculations in tested domain services. For divisions that leave remainder paise, allocate the remainder deterministically in stable recipient order so aggregate allocations reconcile exactly; retain the selected member- or slot-based auction dividend basis with the kitty.

5. **Keep the local database authoritative and make external integrations optional adapters.** No networking or remote service is required for core operations. Wrap contacts, biometric authentication, file pickers, document rendering, and OS sharing behind app services. If an adapter or external destination is unavailable, report the limitation and retain the core local data or draft. Do not label a reminder delivered solely because a sharing intent was opened.

6. **Treat backups and accounting exports as explicit user-initiated file operations.** Version the backup format, encrypt it before handing it to the platform file destination, validate version and integrity before restore, and require confirmation before changing existing local data. Export CSV and an Excel-compatible workbook from a consistent local snapshot. Keep encryption keys out of exported metadata and use platform-protected secret handling where available.

7. **Record sensitive changes in the same local transaction as the change.** Store audit events with entity ID, action, timestamp, and before/after snapshots for kitty deletion, draw reset/override, and past-payout edits. Require confirmation in the UI before those operations; an operation that fails must not leave a success-shaped audit entry or partially updated financial state.

8. **Use local-first dashboard queries and indexed, paginated ledger views.** Aggregate targets, collected amounts, overdue dues, and draw dates from SQLite. Add indexes for kitty/cycle, enrollment, and due/payment lookups. Keep the high-contrast ledger and Indian currency formatting consistent across summary, detail, and export views.

## Risks / Trade-offs

- [Flutter plugins differ in platform support and permission behavior] → Keep integrations behind adapters, confirm Android/iOS support before selecting packages, and test unavailable/denied permission paths.
- [Rounding or edits can make auction and shared-slot amounts fail to reconcile] → Centralize integer-paise calculations, define deterministic remainder allocation, and add boundary and invariant tests for every settlement path.
- [Device loss can remove the authoritative local database] → Provide encrypted, versioned user-controlled backups and exercise restore validation; do not imply that local-only storage is automatically recoverable.
- [Large ledgers can slow local queries and miss the navigation target] → Index high-volume relations, paginate history, measure with a documented representative dataset, and profile release builds on supported devices.
- [A restore or schema update can corrupt or replace valuable records] → Use transactional schema migrations, validate backups before restore, require restore confirmation, and test rollback on failure.
- [App lock and encrypted backup do not by themselves prevent all device-level data exposure] → Rely on platform file protections, minimize sensitive data in logs and notifications, and communicate the local security boundary clearly.

## Migration Plan

There is no existing application database or deployed app in this workspace, so the first release creates the initial schema without importing legacy records. Add versioned Drift schema migrations from the first release. For subsequent releases, back up before destructive migrations when feasible, migrate transactionally, and preserve the ability to restore a previously exported compatible backup. If a migration fails, leave the prior database intact and report recovery steps; do not silently reset user data.

## Open Questions

- Select the exact biometric, secure-key, contact, PDF/image, and sharing packages after verifying their current platform support and maintenance status.
- Define the representative dataset and test-device baseline used to measure the under-100 ms navigation target.
