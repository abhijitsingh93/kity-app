# reminders-statements Specification

## Purpose

Defines localized payment reminders and readable shareable financial statements.

## Requirements

### Requirement: Organizer can prepare localized payment reminders
The system SHALL prepare English, Hinglish, and Punjabi reminders and hand them to available device sharing targets.

#### Scenario: Prepare a reminder
- **WHEN** the organizer chooses a member and template
- **THEN** the system fills available placeholders for review

### Requirement: System generates member passbooks and group statements
The system SHALL generate member passbooks, receipts, and monthly group summaries as shareable documents.

#### Scenario: Share a generated statement
- **WHEN** the organizer shares a document
- **THEN** the system invokes the device sharing flow
