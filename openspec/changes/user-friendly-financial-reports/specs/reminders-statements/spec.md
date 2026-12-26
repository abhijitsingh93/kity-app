## MODIFIED Requirements

### Requirement: System generates member passbooks and group statements
The system SHALL generate member passbooks and monthly group summaries as shareable PDF documents. A member passbook SHALL reconcile each member's installments and payout allocations by kitty and cycle and SHALL list individual payments without exposing database IDs.

#### Scenario: Share a generated statement
- **WHEN** the organizer shares a document
- **THEN** the system invokes the device sharing flow

#### Scenario: Member passbook is shared
- **WHEN** the organizer shares a member passbook
- **THEN** the document SHALL identify the member and report period and SHALL include reconciled due, payment, outstanding, and payout totals

#### Scenario: Passbook contains Unicode text
- **WHEN** member or kitty names contain Unicode characters
- **THEN** the PDF SHALL render the names and rupee amounts without missing glyphs or unsupported-font warnings
