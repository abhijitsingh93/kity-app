## Why

Kitty organizers currently need to coordinate rotating savings groups, collections, payouts, and member statements across disconnected tools, often without reliable internet access. This change plans a privacy-first Flutter mobile app that keeps core kitty operations available offline and makes financial activity traceable.

## What Changes

- Add a local-first mobile experience for creating and managing Lucky Draw, Auction/Bidding, and Retail/Gold kitties.
- Manage members, multi-ticket enrollments, and shared slots, with optional contact import and member reliability history.
- Generate installment schedules and maintain a payment ledger supporting partial and advance payments, penalties, and payment references.
- Run eligible-member draws, record auction results and payout calculations, and maintain payout receipts and an auditable history.
- Provide reminders and shareable member statements/receipts, plus a dashboard for collections, overdue dues, and upcoming draws.
- Protect local financial data with app lock, encrypted backup/restore, and accounting exports.
- Store monetary values precisely and keep mandatory backend services out of the core operating path.

## Capabilities

### New Capabilities
- `kitty-groups`: Create and manage the three kitty modes, their cycles, schedules, and lifecycle.
- `member-enrollments`: Maintain member records, tickets, shared slots, and kitty enrollment relationships.
- `installment-ledger`: Track due schedules, payments, partial/advance payments, penalties, and payment status.
- `draws-payouts`: Select eligible draw winners, record auction results, calculate payout/dividend amounts, and track disbursements.
- `reminders-statements`: Compose localized payment reminders and generate shareable receipts and passbooks.
- `dashboard-analytics`: Summarize active kitties, collection targets and actuals, overdue dues, and upcoming draws.
- `local-security-audit`: Protect local app access and record auditable changes to sensitive financial operations.
- `backup-accounting-export`: Create and restore encrypted backups and export accounting data.
- `offline-data`: Define the offline-first behavior and local data integrity expectations shared by the app's capabilities.

### Modified Capabilities

None. The repository currently has no existing capability specifications.

## Impact

The workspace currently contains OpenSpec configuration and workflow files, but no Flutter application source, tests, or dependency manifest. Implementation will therefore establish the Flutter app structure and select compatible local persistence, biometric/PIN, document generation, contact, and sharing packages. Core data will be stored locally in SQLite with foreign-key integrity and transactional ledger operations; monetary amounts will use integer paise. Optional device integrations and user-initiated exports must not make core workflows depend on a network or cloud backend.
