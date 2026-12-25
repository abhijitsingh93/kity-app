## Purpose

Helps organizers understand and complete common setup and transaction tasks through clear sections, visible actions, recovery states, and safe confirmations.

## ADDED Requirements

### Requirement: Kitty setup is presented in understandable sections
The system SHALL organize kitty configuration fields into clear sections or a guided sequence while preserving all existing kitty settings and validation rules.

#### Scenario: Organizer creates or edits a kitty
- **WHEN** the organizer opens the kitty form
- **THEN** the form SHALL present basic setup, schedule, fee, and mode-specific settings in distinct understandable groups

#### Scenario: Organizer leaves mode-specific settings
- **WHEN** the organizer changes between Lucky Draw, Auction, and Retail/Gold modes
- **THEN** only settings relevant to the selected mode SHALL remain prominently visible

### Requirement: Routine actions are recoverable and clearly labeled
The system SHALL provide a visible recovery action for empty or read-failure states and SHALL use clear verb-first labels for primary actions.

#### Scenario: A list has no data
- **WHEN** the organizer opens an empty kitty or member list
- **THEN** the screen SHALL explain the next step and provide an action such as creating a kitty or adding a member

#### Scenario: A local read fails
- **WHEN** a screen cannot load local records
- **THEN** the system SHALL explain that records could not be loaded and provide a retry action

### Requirement: Settings are organized by organizer purpose
The system SHALL group security, data, reports, reminders, statements, and audit controls into understandable settings sections.

#### Scenario: Organizer opens privacy and data settings
- **WHEN** the organizer reviews app lock, backup, exports, reminders, statements, or audit history
- **THEN** the controls SHALL be grouped under purpose-based headings rather than presented as one unstructured list

### Requirement: Narrow enrollment controls remain usable
The system SHALL present shared-slot member and share controls in a usable vertical or wrapping layout on narrow screens.

#### Scenario: Organizer enrolls multiple shared-slot holders on a narrow device
- **WHEN** the available width cannot comfortably display member and share controls side by side
- **THEN** the system SHALL stack or wrap those controls without horizontal overflow
