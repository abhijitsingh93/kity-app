## Context

The app uses Flutter and Drift for local persistence. Member, kitty, and enrollment forms already validate values in their widgets and repositories, while repository operations may issue several individual reads or writes. The existing schema is at version 1 and includes foreign keys, unique constraints, and a small set of table indexes.

## Goals / Non-Goals

**Goals:**
- Keep form state consistent during asynchronous saves.
- Reuse domain validation before and inside repository writes.
- Reduce avoidable reads and N+1-style writes in the affected repositories.
- Improve common lookup and ordering queries with compatible indexes.
- Add regression coverage for validation, transactions, and reload behavior.

**Non-Goals:**
- Replace Drift or migrate to a remote database.
- Change existing financial formulas or enrollment rules.
- Redesign unrelated screens or add new external services.
- Remove or rename existing data fields.

## Decisions

- Keep domain records as the shared validation boundary. Widgets may retain fast inline validation, but repositories remain authoritative and use the same record validation where the record exists.
- Keep enrollment and kitty schedule changes in their existing Drift transactions. Use bulk inserts or one joined/batched read when a set of rows can be processed together.
- Add schema indexes only for established hot paths: member name ordering, slot relationships, kitty cycle schedule lookups, dues/payments relationships, and active kitty ordering. Preserve existing table and column names.
- Increment `AppDatabase.schemaVersion` and generate Drift code before testing. Migration `onUpgrade` will create only new indexes or schema objects, while `onCreate` continues to create the complete schema.
- Preserve save UI behavior and show repository failures through mounted-state checks and snackbars. Prevent repeated submissions with an existing `_saving` guard.

## Risks / Trade-offs

- [A migration may leave stale generated code] → Run Drift generation and validate that generated schema metadata matches the source tables.
- [Bulk writes could change partial-failure behavior] → Keep operations inside the existing transaction and use existing unique constraints as rollback boundaries.
- [New indexes may add small write cost] → Limit indexes to confirmed lookup and ordering paths and keep tests focused on behavior rather than hardware-specific timing.

## Migration Plan

1. Update table index annotations and increment the Drift schema version.
2. Add an `onUpgrade` migration path that creates the new indexes for existing databases.
3. Regenerate Drift source code and run schema/database tests.
4. Run focused widget and repository tests, then the project test suite.
5. Rollback is limited to app downgrade compatibility: existing tables and rows remain unchanged; no migration data transformation or destructive operation is planned.

