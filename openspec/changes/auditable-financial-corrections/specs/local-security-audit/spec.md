## MODIFIED Requirements

### Requirement: Sensitive actions require confirmation and audit
The system SHALL require confirmation before deleting kitties, resetting draws, reversing or editing past payouts, correcting auction settlements, correcting payments, or correcting cycle financial amounts. Confirmed corrections SHALL include a reason and detailed before/after values in the local audit history.

#### Scenario: Cancel a destructive action
- **WHEN** the organizer cancels confirmation
- **THEN** the system leaves affected data unchanged

#### Scenario: Review a financial correction
- **WHEN** the organizer opens audit history for a correction
- **THEN** the system shows the action, reason, original values, corrected values, and affected entity context
