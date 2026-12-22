# installment-ledger Specification

## Purpose

Provides filtering and review of installment dues across kitties and members.

## Requirements

### Requirement: Organizer can filter the ledger by kitty
The system SHALL show all installment dues by default and provide a kitty selector on the unscoped ledger. Selecting a kitty SHALL show only dues belonging to that kitty. Existing ledger views opened with a fixed kitty or member context SHALL retain that context.

#### Scenario: Open the unscoped ledger without filters
- **WHEN** the organizer opens the main ledger
- **THEN** the system shows dues for all kitties and members
- **AND** the kitty selector defaults to All kitties

#### Scenario: Select a kitty
- **WHEN** the organizer selects a kitty
- **THEN** the system shows only dues belonging to that kitty

#### Scenario: Preserve a detail-page ledger context
- **WHEN** the organizer opens a ledger from a kitty or member detail page
- **THEN** the system keeps the existing kitty or member context and does not replace it with an unscoped filter

### Requirement: Organizer can optionally filter a kitty ledger by member
The system SHALL show an optional member selector after a kitty is selected. The selector SHALL contain members associated with that kitty and default to All members. Selecting a member SHALL show only that member's dues in the selected kitty. Changing or clearing the kitty selection SHALL clear the member selection.

#### Scenario: Show members associated with the selected kitty
- **WHEN** the organizer selects a kitty in the unscoped ledger
- **THEN** the system shows a member selector containing members associated with that kitty
- **AND** the selector defaults to All members

#### Scenario: Filter dues by a selected member
- **WHEN** the organizer selects a member from the selected kitty's member selector
- **THEN** the system shows only dues for that member in that kitty

#### Scenario: Change the selected kitty
- **WHEN** the organizer selects a different kitty
- **THEN** the system clears the previous member selection and shows all members' dues for the newly selected kitty

#### Scenario: Clear the kitty selection
- **WHEN** the organizer selects All kitties
- **THEN** the system clears the member selection, hides the member selector, and shows dues for all kitties and members

#### Scenario: Combine status and enrollment filters
- **WHEN** the organizer applies a status filter while a kitty or member filter is selected
- **THEN** the system shows only dues matching both the enrollment filters and the selected status
