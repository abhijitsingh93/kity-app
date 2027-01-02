## MODIFIED Requirements

### Requirement: Organizer can optionally filter a kitty ledger by member
The system SHALL show an optional member selector after a kitty is selected. The selector SHALL contain one option for each member associated with that kitty, deduplicated by member ID even when the member holds multiple slots or appears in shared-slot records. It SHALL default to All members. Selecting a member SHALL show only that member's dues in the selected kitty. Changing or clearing the kitty selection SHALL clear the member selection.

#### Scenario: Show members associated with the selected kitty
- **WHEN** the organizer selects a kitty in the unscoped ledger
- **THEN** the system shows a member selector containing members associated with that kitty
- **AND** the selector defaults to All members

#### Scenario: Show a member once across multiple slots
- **WHEN** one member holds two or more slots or shared-slot associations in the selected kitty
- **THEN** the member selector SHALL show that member once
- **AND** it SHALL not create duplicate member options or filter labels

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
