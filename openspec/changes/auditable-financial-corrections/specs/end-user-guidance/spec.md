## MODIFIED Requirements

### Requirement: Kitty detail recommends the next action
The system SHALL present one clear next-action recommendation on a kitty detail view based on the kitty's current setup and operational state. Pending actions SHALL use a visible amber treatment, completed states SHALL use green, and unsafe or blocked states SHALL use red, with text labels and icons so meaning does not rely on color alone.

#### Scenario: Kitty has no slot enrollments
- **WHEN** an organizer views an active kitty with no enrolled slots
- **THEN** the system recommends enrolling members

#### Scenario: Kitty is ready for cycle activity
- **WHEN** an active kitty has enrolled slots and a cycle is ready for Lucky Draw, Auction, or payout activity
- **THEN** the system recommends the appropriate existing cycle action

#### Scenario: Completed or redeemed kitty needs no pending action
- **WHEN** the organizer views a completed or redeemed kitty with no required next action
- **THEN** the system shows the completed state without recommending setup or transaction work

#### Scenario: Unsafe or blocked correction
- **WHEN** a financial action is blocked or a value is invalid
- **THEN** the interface SHALL use a red danger treatment with an explanatory icon and readable text

#### Scenario: Pending or selected state
- **WHEN** a cycle, filter, or action is awaiting work or selected
- **THEN** the interface SHALL use distinct amber or teal/primary treatments that remain understandable without color
