# member-enrollments Specification

## Purpose

Defines local member records and multi-ticket, shared-slot enrollment behavior.

## Requirements

### Requirement: Organizer can maintain member records
The system SHALL add and edit member details and SHALL require permission for explicit contact import.

#### Scenario: Add a member manually
- **WHEN** the organizer saves a valid member
- **THEN** the system stores the member locally

### Requirement: Organizer can enroll multiple or shared slots
The system SHALL support multiple tickets and shared slots with ratios totaling 100 percent.

#### Scenario: Share a slot
- **WHEN** the organizer assigns holders totaling 100 percent
- **THEN** the system records the shared enrollment
