# backup-accounting-export Specification

## Purpose

Provides readable profile, accounting, backup, and export workflows for member and kitty records.

## Requirements

### Requirement: Organizer can export readable member profiles
The system SHALL let an organizer export one selected member or all members as PDF and Excel files. The exports SHALL include each member's stored profile fields, including name, phone, UPI ID, notes, nominee, reference, and creation date, using human-readable labels and without exposing database IDs. Bulk exports SHALL contain all members in one user-selected file per chosen format.

#### Scenario: Export one member profile
- **WHEN** the organizer requests a PDF or Excel export for one member
- **THEN** the system creates a readable file containing that member's stored profile information

#### Scenario: Export all member profiles
- **WHEN** the organizer requests a bulk PDF or Excel member export
- **THEN** the system creates one file containing every member profile with clear boundaries between records

#### Scenario: A member field is empty
- **WHEN** an exported member has an optional field with no value
- **THEN** the system renders the field as empty or clearly marks it as not provided without leaving unresolved placeholders

### Requirement: Organizer can export readable kitty profiles
The system SHALL let an organizer export one selected kitty or all kitties as PDF and Excel files. Each kitty profile SHALL include its stored configuration, associated member names and slot/share details, and scheduled cycle numbers and due dates. Profile exports SHALL use human-readable labels and formatted dates and currency, SHALL NOT expose database IDs, and SHALL NOT duplicate due, payment, or payout history already available in accounting and passbook exports. Bulk exports SHALL contain all kitty profiles in one user-selected file per chosen format.

#### Scenario: Export one kitty profile
- **WHEN** the organizer requests a PDF or Excel export for one kitty
- **THEN** the system creates a readable file containing that kitty's configuration, member/slot roster, and scheduled cycles

#### Scenario: Export all kitty profiles
- **WHEN** the organizer requests a bulk PDF or Excel kitty export
- **THEN** the system creates one file containing every kitty profile with clear boundaries between profiles

#### Scenario: Kitty has no associated members
- **WHEN** an organizer exports a kitty with no member/slot associations
- **THEN** the export identifies that the kitty has no enrolled members and still includes its configuration and schedule

### Requirement: Organizer controls profile export destinations
The system SHALL save generated profile exports only through a user-selected device destination and SHALL report completion, cancellation, and failure distinctly. Exporting profiles SHALL NOT modify local records.

#### Scenario: Save a profile export
- **WHEN** the organizer selects a destination for a generated profile file
- **THEN** the system saves the file and reports success

#### Scenario: Cancel or fail a profile export
- **WHEN** the organizer cancels destination selection or file generation fails
- **THEN** the system does not report a successful export and explains the cancellation or failure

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
