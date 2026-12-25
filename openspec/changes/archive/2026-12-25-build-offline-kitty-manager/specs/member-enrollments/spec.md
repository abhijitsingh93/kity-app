## Purpose

Defines local member records and the ticket, shared-slot, and reliability information used across a person's kitty enrollments.

## ADDED Requirements

### Requirement: Organizer can maintain member records
The system SHALL let an organizer add and edit a member's name and optional phone/WhatsApp number, UPI ID, notes, nominee, and reference information. Contact import SHALL require the user's explicit action and contact permission.

#### Scenario: Add a member manually
- **WHEN** an organizer saves a member with a valid name and optional contact details
- **THEN** the system stores the member locally and makes the record available for kitty enrollment

#### Scenario: Import a contact with permission
- **WHEN** an organizer chooses a device contact and grants the requested permission
- **THEN** the system imports the selected contact details into a local member record

#### Scenario: Contact permission is denied
- **WHEN** the organizer denies contact permission
- **THEN** the system does not read contacts and keeps manual member entry available

### Requirement: Organizer can enroll multiple or shared slots
The system SHALL support multiple tickets for one person and a slot shared by multiple people with explicit share ratios. A shared slot's configured share ratios SHALL total 100 percent before the enrollment can be finalized. Each holder's installment responsibility for a shared slot SHALL follow that holder's configured share ratio.

#### Scenario: Enroll a member in multiple tickets
- **WHEN** an organizer enrolls one member in more than one ticket in a kitty
- **THEN** the system records each ticket as a distinct enrollment associated with that member

#### Scenario: Share a slot between members
- **WHEN** an organizer assigns a slot to multiple members with share ratios totaling 100 percent
- **THEN** the system records the shared enrollment and each member's ratio

#### Scenario: Calculate shared-slot installment responsibility
- **WHEN** a shared slot has a due installment
- **THEN** the system shows each holder's share of the installment according to the configured ratio

#### Scenario: Reject an incomplete shared-slot ratio
- **WHEN** the configured share ratios do not total 100 percent
- **THEN** the system explains the validation error and does not finalize the shared enrollment

### Requirement: Organizer can review member reliability history
The system SHALL let an organizer record a member reliability tag and SHALL show that member's relevant payment and default history across kitties without conflating separate member records.

#### Scenario: Review history before enrollment
- **WHEN** an organizer views a member with prior kitty activity
- **THEN** the system presents the recorded reliability tag and relevant past payment or default history
