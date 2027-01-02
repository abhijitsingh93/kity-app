## MODIFIED Requirements

### Requirement: System generates member passbooks and group statements
The system SHALL generate member passbooks, receipts, and monthly group summaries as shareable documents. Member passbooks SHALL include a usable PDF filename and SHALL invoke the device sharing flow with the generated PDF. The mobile UI SHALL show progress while generating or sharing and SHALL distinguish successful sharing, cancellation, unavailable sharing, and recoverable failure.

#### Scenario: Share a generated statement
- **WHEN** the organizer shares a document
- **THEN** the system invokes the device sharing flow

#### Scenario: Member passbook sharing is in progress
- **WHEN** PDF generation or native sharing is pending
- **THEN** the interface SHALL provide visible progress and SHALL prevent duplicate submission of the same passbook action

#### Scenario: Member passbook share succeeds
- **WHEN** a passbook PDF is generated and the platform reports that the share flow opened
- **THEN** the system reports that the share flow opened without claiming that the recipient saved or received the file

#### Scenario: Member passbook has no share target
- **WHEN** PDF generation completes but no mobile share target is available
- **THEN** the system reports that no share target is available

#### Scenario: Member passbook generation or sharing fails
- **WHEN** PDF generation or the native sharing operation fails
- **THEN** the system reports a useful recoverable failure and SHALL NOT update local records

#### Scenario: Member row starts passbook sharing
- **WHEN** the organizer taps a member row or its share icon on the member passbooks page
- **THEN** the system starts the same passbook generation and sharing action for that member

#### Scenario: Member has dues without payments
- **WHEN** passbook generation processes a member who has one or more dues but no recorded payments
- **THEN** the system SHALL generate the passbook without a list-modification failure and SHALL represent those dues with no-payment information
