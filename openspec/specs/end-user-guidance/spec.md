# end-user-guidance Specification

## Purpose

Helps organizers understand setup progress and choose the next useful kitty, payment, or cycle action without searching across separate app sections.

## Requirements

### Requirement: Dashboard shows setup progress
The system SHALL show a setup checklist for organizers when core setup work remains incomplete. The checklist SHALL derive progress from local kitties, members, slot enrollments, and recorded payments and SHALL identify the next incomplete action.

#### Scenario: New organizer opens the dashboard
- **WHEN** the organizer has no kitties
- **THEN** the dashboard highlights creating a kitty as the next setup action

#### Scenario: Existing kitty has no members
- **WHEN** a kitty exists but no member or slot enrollment is recorded
- **THEN** the dashboard shows member enrollment as the next setup action

#### Scenario: Setup is complete
- **WHEN** the organizer has at least one kitty, member, slot enrollment, and applicable recorded operational activity
- **THEN** the dashboard does not present setup guidance as incomplete

### Requirement: Dashboard metrics open relevant workflows
The system SHALL make dashboard metrics and alerts navigate to the relevant existing workflow with the corresponding context or filter where applicable.

#### Scenario: Organizer selects active kitties
- **WHEN** the organizer activates the active-kitty metric
- **THEN** the system opens the Kitties view with active kitties available for selection

#### Scenario: Organizer selects overdue dues
- **WHEN** the organizer activates the overdue-due metric
- **THEN** the system opens the Ledger with overdue dues selected

#### Scenario: Organizer selects an upcoming draw
- **WHEN** the organizer activates an upcoming draw card
- **THEN** the system opens the corresponding kitty draw cycle workflow

### Requirement: Kitty detail recommends the next action
The system SHALL present one clear next-action recommendation on a kitty detail view based on the kitty's current setup and operational state.

#### Scenario: Kitty has no slot enrollments
- **WHEN** an organizer views an active kitty with no enrolled slots
- **THEN** the system recommends enrolling members

#### Scenario: Kitty is ready for cycle activity
- **WHEN** an active kitty has enrolled slots and a cycle is ready for Lucky Draw, Auction, or payout activity
- **THEN** the system recommends the appropriate existing cycle action

#### Scenario: Completed or redeemed kitty needs no pending action
- **WHEN** the organizer views a completed or redeemed kitty with no required next action
- **THEN** the system shows the completed state without recommending setup or transaction work
