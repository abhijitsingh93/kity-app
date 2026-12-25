## Purpose

Defines portable encrypted backups for restoring local kitty records and accounting exports for organizer review.

## ADDED Requirements

### Requirement: Organizer can export an encrypted backup
The system SHALL let an organizer export a backup of local application data encrypted with a user-provided secret or an approved device-protected key, and SHALL clearly report success or failure.

#### Scenario: Export a backup
- **WHEN** the organizer requests a backup and completes the required protection step
- **THEN** the system creates an encrypted backup that can be saved through an available device destination

#### Scenario: Backup protection is not completed
- **WHEN** the organizer cancels or fails the required protection step
- **THEN** the system does not create or report an unencrypted backup as successful

### Requirement: Organizer can restore a validated backup
The system SHALL validate a selected backup before restoring it, explain incompatible or corrupt backup errors, and require explicit confirmation before restored data replaces or merges with current local data.

#### Scenario: Restore a valid backup
- **WHEN** the organizer selects a compatible backup, supplies valid protection credentials, and confirms the restore
- **THEN** the system restores the backup and reports completion

#### Scenario: Reject a corrupt or incompatible backup
- **WHEN** validation fails for the selected backup
- **THEN** the system explains the failure and leaves current local data unchanged

### Requirement: Organizer can export accounting records
The system SHALL let an organizer export relevant kitty, enrollment, cycle, payment, and payout records as CSV and Excel-compatible workbook data through a user-selected device destination.

#### Scenario: Export accounting data
- **WHEN** the organizer selects a kitty and requests an accounting export
- **THEN** the system creates a file containing the selected kitty's recorded financial data and reports whether the export succeeded
