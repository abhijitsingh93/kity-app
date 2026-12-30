## Purpose

Provides organizers with a complete, accurate, illustrated guide that explains every existing Kitty Manager feature and how to use it.

## ADDED Requirements

### Requirement: User manual contains complete feature coverage
The system SHALL provide one primary user manual covering installation, initial setup, dashboard navigation, kitty management, member management, enrollment, ledger payments, draws, auctions, payouts, reports, reminders, backup and restore, security, and settings.

#### Scenario: Organizer opens the manual
- **WHEN** the organizer opens the primary manual
- **THEN** the manual presents a feature index and describes how to reach and use each feature

#### Scenario: Feature behavior differs by kitty mode
- **WHEN** the manual describes Lucky Draw, Auction, or Retail/Gold workflows
- **THEN** it explains the applicable steps and does not present a different mode's actions as universal

### Requirement: User manual explains workflows step by step
The system SHALL describe tasks as ordered organizer actions and SHALL state the success, cancellation, validation, and failure outcome.

#### Scenario: Organizer creates or edits a record
- **WHEN** the manual describes a kitty, member, enrollment, payment, draw, auction, or payout workflow
- **THEN** it identifies required fields, save actions, and the result shown after success or cancellation

#### Scenario: Organizer encounters a local validation error
- **WHEN** a workflow rejects invalid or incomplete input
- **THEN** the manual explains the correction and confirms that local records remain unchanged

### Requirement: User manual includes real app screenshots
The system SHALL use real screenshots of the running app for major workflows and SHALL associate each image with nearby instructions.

#### Scenario: Organizer reads a navigation or form workflow
- **WHEN** the manual explains a screen or primary action
- **THEN** it includes the relevant screenshot from the running app with a descriptive caption

#### Scenario: Screenshot no longer matches the app
- **WHEN** a documented screen changes
- **THEN** the screenshot SHALL be recaptured and replaced rather than retaining a misleading image

### Requirement: User manual is easy to maintain
The system SHALL keep the guide in one primary Markdown file and SHALL store screenshots in a dedicated documentation folder with descriptive filenames.

#### Scenario: Documentation maintainer updates a feature
- **WHEN** a feature or screen changes
- **THEN** the maintainer can update the relevant section and corresponding screenshot without creating a second full manual

#### Scenario: Documentation is reviewed offline
- **WHEN** the manual is opened from the repository
- **THEN** all screenshot and relative document links SHALL resolve locally
