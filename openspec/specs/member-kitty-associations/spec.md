# member-kitty-associations Specification

## Purpose

Lets organizers review and manage a member's separate slot enrollments across multiple kitty groups from the member's record, without merging their financial histories.

## Requirements

### Requirement: Organizer can review a member's kitty associations
The system SHALL provide an organizer with a member-level view of every kitty slot associated with that member. Each association SHALL identify its kitty, slot number, and the member's share, and separate slots SHALL remain separately visible.

#### Scenario: Review a member enrolled in multiple kitties
- **WHEN** an organizer opens the kitty associations for a member who holds slots in different kitties
- **THEN** the system shows a separate association for each slot, including its kitty name, slot number, and member share

#### Scenario: Review a member with no kitty associations
- **WHEN** an organizer opens the kitty associations for a member who has no slot holders
- **THEN** the system shows an empty state and keeps the option to add a kitty enrollment available

#### Scenario: Review inactive or completed associations
- **WHEN** a member has a slot or kitty that is no longer active
- **THEN** the system continues to show that association and identifies its inactive or completed status

### Requirement: Organizer can enroll a member in another kitty
The system SHALL let an organizer start a new kitty enrollment from a member's kitty associations view, with that member selected in the enrollment form. The system SHALL automatically populate a positive, kitty-specific slot/ticket number that the organizer cannot edit. Creating the new enrollment SHALL NOT replace or alter the member's existing associations.

#### Scenario: Add an existing member to another kitty
- **WHEN** an organizer starts an enrollment from a member's associations view and completes a slot in another kitty
- **THEN** the new slot is associated with that member and the member's prior kitty associations remain unchanged

#### Scenario: Cancel an additional enrollment
- **WHEN** an organizer starts an enrollment from a member's associations view and cancels before saving
- **THEN** no new association is created and all existing associations remain unchanged

#### Scenario: Populate the first available slot number
- **WHEN** an organizer opens the enrollment form for a kitty
- **THEN** the system disables the slot/ticket number field and fills it with the smallest positive number that is unused by that kitty

#### Scenario: Recalculate the slot number after changing kitty
- **WHEN** an organizer changes the selected kitty in the enrollment form
- **THEN** the system recalculates and replaces the displayed slot/ticket number with the smallest positive number unused by the newly selected kitty

#### Scenario: Prevent editing the generated slot number
- **WHEN** the organizer attempts to change the automatically populated slot/ticket number
- **THEN** the field remains disabled and retains the generated value

### Requirement: Keep kitty enrollment histories independent
The system SHALL keep each kitty slot association's share, installment responsibilities, payments, and kitty-specific history distinct when the same member participates in multiple kitties.

#### Scenario: Review financial activity for a member in multiple kitties
- **WHEN** an organizer reviews a member's activity in one of their kitties
- **THEN** the system shows only records associated with the selected kitty and slot enrollment and does not combine them with activity from other kitties
