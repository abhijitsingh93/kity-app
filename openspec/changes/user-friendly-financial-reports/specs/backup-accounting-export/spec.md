## MODIFIED Requirements

### Requirement: Organizer can export accounting records
The system SHALL let an organizer export selected kitty accounting data as CSV and Excel-compatible workbooks through a user-selected device destination. The export SHALL reconcile dues, payments, dividend credits, penalties, and payouts and SHALL present human-readable member, cycle, slot, and status information without database identifiers.

#### Scenario: Export accounting data
- **WHEN** the organizer selects a kitty and requests an accounting export
- **THEN** the system creates a CSV or workbook containing the selected kitty's reconciled financial data and reports whether the export succeeded

#### Scenario: CSV parsing preserves fields
- **WHEN** the CSV is opened in a spreadsheet or text tool
- **THEN** fields SHALL remain separated and readable even when member names or formatted amounts contain commas or quotes

#### Scenario: No financial data exists
- **WHEN** the selected kitty has no dues, payments, or payouts
- **THEN** the export SHALL state clearly that no financial activity was recorded

#### Scenario: Accounting export destination is cancelled or fails
- **WHEN** the organizer cancels the destination picker or export generation fails
- **THEN** the system SHALL not report the export as successful and SHALL explain cancellation or failure
