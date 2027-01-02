## MODIFIED Requirements

### Requirement: Organizer can review member activity across kitties
The system SHALL group a member's associations, dues, payments, draw or payout activity, and reliability history by kitty and cycle. When the member detail view has a selected kitty context, it SHALL show that member's reconciled selected-kitty totals in a concise summary without removing existing per-cycle and per-slot detail.

#### Scenario: Review a member in multiple kitties
- **WHEN** an organizer opens member activity
- **THEN** the system keeps each kitty's associations and records separately

#### Scenario: Review selected-kitty financial summary
- **WHEN** an organizer opens or selects a kitty within one member's detail view
- **THEN** the system shows total net payable, paid, outstanding, overpaid where applicable, and payout allocations for that member in that kitty
- **AND** totals SHALL aggregate all of the member's slots in the selected kitty

#### Scenario: Member has multiple slots in the selected kitty
- **WHEN** the member holds more than one slot or is included in shared slots
- **THEN** the summary SHALL include all associated dues and payout allocations once by member and slot-holder reconciliation
- **AND** the existing cycle and slot rows SHALL remain separately visible

#### Scenario: Member has no financial activity in the selected kitty
- **WHEN** the member has no dues or payout allocations in the selected kitty
- **THEN** the system SHALL show a helpful no-activity state instead of misleading zero totals or unresolved placeholders
