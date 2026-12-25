# kitty-member-overviews Specification

## Purpose

Provides organizers with readable kitty-focused and member-focused views of existing enrollment, payment, cycle, draw, auction, payout, redemption, and reliability records.

## Requirements

### Requirement: Organizer can review complete kitty activity
The system SHALL provide a kitty detail view for members and slots, dues and payments, cycle status, and applicable draw, auction, payout, or redemption activity.

#### Scenario: Review members and shared slots
- **WHEN** an organizer opens a kitty detail view
- **THEN** the system lists slots, holders, and configured shares

### Requirement: Organizer can review member activity across kitties
The system SHALL group a member's associations, dues, payments, draw or payout activity, and reliability history by kitty and cycle.

#### Scenario: Review a member in multiple kitties
- **WHEN** an organizer opens member activity
- **THEN** the system keeps each kitty's associations and records separately

### Requirement: Overview navigation preserves existing workflows
The system SHALL navigate to existing detailed workflows and keep overview browsing read-only.

#### Scenario: Continue an existing workflow
- **WHEN** an organizer selects a summary record
- **THEN** the system opens the correct existing kitty, member, or cycle context
