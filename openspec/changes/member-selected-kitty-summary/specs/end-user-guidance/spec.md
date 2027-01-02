## MODIFIED Requirements

### Requirement: Dashboard metrics open relevant workflows
The system SHALL make dashboard metrics and alerts navigate to the relevant existing workflow with the corresponding context or filter where applicable. A member's selected-kitty summary SHALL use readable rupee values and a compact responsive layout that communicates status without relying on color alone.

#### Scenario: Organizer selects active kitties
- **WHEN** the organizer activates the active-kitty metric
- **THEN** the system opens the Kitties view with active kitties available for selection

#### Scenario: Organizer selects overdue dues
- **WHEN** the organizer activates the overdue-due metric
- **THEN** the system opens the Ledger with overdue dues selected

#### Scenario: Organizer selects an upcoming draw
- **WHEN** the organizer activates an upcoming draw card
- **THEN** the system opens the corresponding kitty draw cycle workflow

#### Scenario: Selected-kitty summary is displayed on a phone
- **WHEN** a member's selected-kitty financial summary is visible on a narrow screen
- **THEN** the summary SHALL wrap into an easy-to-scan layout and use clear labels for every amount

#### Scenario: Selected-kitty balance is clear
- **WHEN** the member's outstanding balance is zero
- **THEN** the system SHALL show a clear green or neutral complete state with text and an icon

#### Scenario: Selected-kitty balance is outstanding
- **WHEN** the member still has an outstanding balance
- **THEN** the system SHALL show the amount with an amber or red warning treatment and readable text

#### Scenario: Payouts are unavailable
- **WHEN** the member has no payout allocation in the selected kitty
- **THEN** the system SHALL show a helpful "no payout allocated" state rather than presenting an unexplained placeholder
