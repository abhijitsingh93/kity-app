## MODIFIED Requirements

### Requirement: Organizer can export accounting records
The system SHALL let an organizer select a kitty and export that kitty's relevant enrollment, cycle, payment, payout, and reconciled accounting records as CSV and Excel-compatible workbook data through a user-selected device destination. The mobile UI SHALL show progress while generating or saving the report and SHALL distinguish success, cancellation, and recoverable failure.

#### Scenario: Export accounting data
- **WHEN** the organizer selects a kitty and requests an accounting export
- **THEN** the system creates a file containing the selected kitty's recorded financial data and reports whether the export succeeded

#### Scenario: Select and export accounting data
- **WHEN** the organizer chooses a kitty and requests a CSV or workbook accounting export
- **THEN** the system creates the report for the selected kitty and opens the device destination selection for the corresponding file format

#### Scenario: Mobile export is in progress
- **WHEN** report generation or destination selection is pending on mobile
- **THEN** the interface SHALL provide visible progress and SHALL prevent duplicate submission of the same export action

#### Scenario: Mobile save succeeds
- **WHEN** the organizer selects a destination and the accounting file is saved
- **THEN** the system reports that the selected kitty's accounting CSV or workbook was exported

#### Scenario: Mobile save is cancelled
- **WHEN** the organizer cancels kitty selection or destination selection
- **THEN** the system reports cancellation and SHALL NOT report the export as successful

#### Scenario: Mobile export fails
- **WHEN** report generation or file saving fails
- **THEN** the system reports a useful recoverable failure and SHALL NOT mutate local accounting records
