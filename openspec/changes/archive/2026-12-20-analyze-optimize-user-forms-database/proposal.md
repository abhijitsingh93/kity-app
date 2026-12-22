## Why

The member, kitty, and enrollment forms work, but validation is distributed across widgets and repositories, and local Drift reads may repeat work as the app's records grow. The optimization is needed to keep primary data-entry flows fast, consistent, and reliable without changing established records or workflows.

## What Changes

- Centralize validation for member, kitty, and enrollment records so every save path produces the same feedback and rejects the same invalid values.
- Prevent duplicate form submissions and ensure saves leave forms in a consistent, recoverable state after success or failure.
- Reduce repeated Drift reads in enrollment and schedule writes and batch independent inserts inside existing transactions.
- Add indexes for relationship and time-range lookups used by forms and detail views.
- Add focused widget, repository, migration, and database tests for optimized behavior.

## Capabilities

### New Capabilities

- `user-form-data-optimization`: Optimizes primary user forms and their local Drift persistence while preserving existing records and workflows.

### Modified Capabilities

None.

## Impact

- Affected areas: member, kitty, and enrollment forms and repositories, `AppDatabase`, generated Drift code, migrations, and focused Flutter tests.
- Existing local data and foreign-key constraints remain preserved. No external API or data-model removal is planned.
