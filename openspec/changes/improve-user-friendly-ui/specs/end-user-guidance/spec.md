## MODIFIED Requirements

### Requirement: Kitty detail recommends the next action
The system SHALL present one clear next-action recommendation on a kitty detail view based on the kitty's current setup and operational state. The recommendation SHALL be displayed as a visible primary action with concise explanation rather than only as text or inside a popup menu.

#### Scenario: Kitty has no slot enrollments
- **WHEN** an organizer views an active kitty with no enrolled slots
- **THEN** the system recommends enrolling members and shows a visible action to start enrollment

#### Scenario: Kitty is ready for cycle activity
- **WHEN** an active kitty has enrolled slots and a cycle is ready for Lucky Draw, Auction, or payout activity
- **THEN** the system recommends the appropriate existing cycle action and provides a visible action to open that workflow

#### Scenario: Completed or redeemed kitty needs no pending action
- **WHEN** the organizer views a completed or redeemed kitty with no required next action
- **THEN** the system shows the completed state without recommending setup or transaction work
