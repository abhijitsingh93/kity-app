## Purpose

Makes kitty and member records easy to find, scan, sort, and filter so organizers can reach routine workflows quickly.

## ADDED Requirements

### Requirement: Organizer can search kitty and member lists
The system SHALL provide search for organizer record lists.

#### Scenario: Organizer searches for a kitty
- **WHEN** the organizer enters a kitty name fragment
- **THEN** the list SHALL show only matching kitty records

#### Scenario: Organizer searches for a member
- **WHEN** the organizer enters a member name or phone fragment
- **THEN** the list SHALL show only matching member records

### Requirement: Kitty and member lists support useful sorting
The system SHALL provide sorting that does not change the underlying local records.

#### Scenario: Organizer sorts records
- **WHEN** the organizer chooses a supported sort option
- **THEN** the visible kitty or member list SHALL be reordered and the local database SHALL remain unchanged

### Requirement: Kitty list supports status-oriented filtering
The system SHALL let the organizer filter kitty records by useful operational status.

#### Scenario: Organizer filters active or completed kitties
- **WHEN** the organizer chooses an active or completed/redeemed filter
- **THEN** the visible kitty list SHALL contain only records matching that filter
