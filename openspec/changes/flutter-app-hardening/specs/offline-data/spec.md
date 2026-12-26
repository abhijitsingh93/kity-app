## MODIFIED Requirements

### Requirement: Core kitty workflows operate without a network
The system SHALL provide core kitty, member, ledger, draw, payout, and reporting workflows without a server. Async workflow completion SHALL remain safe after the organizer changes screens or closes the app.

#### Scenario: Complete an offline workflow
- **WHEN** the device has no network
- **THEN** the organizer can complete and review local workflows

#### Scenario: Async workflow screen closes
- **WHEN** an organizer starts an offline operation and leaves or closes the screen before completion
- **THEN** the operation SHALL not update disposed widget state or affect local records outside the operation's normal validation and transaction rules

### Requirement: Local financial records preserve integrity
Related financial updates SHALL complete atomically or leave prior records unchanged.

#### Scenario: A related update fails
- **WHEN** a transaction fails
- **THEN** the system rolls back incomplete changes
