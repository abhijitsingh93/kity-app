## MODIFIED Requirements

### Requirement: Organizer can enroll a member in another kitty
The system SHALL let an organizer start a new kitty enrollment from a member's kitty associations view, with that member selected in the enrollment form. The system SHALL automatically populate a positive, kitty-specific slot/ticket number that the organizer cannot edit. Creating the new enrollment SHALL NOT replace or alter the member's existing associations.

#### Scenario: Add an existing member to another kitty
- **WHEN** an organizer starts an enrollment from a member's associations view and completes a slot in another kitty
- **THEN** the system submits the automatically generated slot/ticket number and records the new association without changing prior associations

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
