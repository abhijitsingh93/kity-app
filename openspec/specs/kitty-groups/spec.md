# kitty-groups Specification

## Purpose

Defines Lucky Draw, Auction/Bidding, and Retail/Gold kitty configuration and cycle schedules.

## Requirements

### Requirement: Organizer can configure kitty groups
The system SHALL validate named kitty terms, cycle schedules, grace periods, late fees, and mode-specific settings.

#### Scenario: Reject invalid kitty configuration
- **WHEN** required kitty terms are missing or invalid
- **THEN** the system explains the validation error and does not create the kitty

### Requirement: Kitty cycles follow the configured schedule
The system SHALL generate cycles at the configured frequency and present due dates and mode-specific status.

#### Scenario: Generate a monthly schedule
- **WHEN** the organizer creates a monthly kitty
- **THEN** the system creates the configured cycle sequence

### Requirement: Retail schemes track bonus and redemption value
The system SHALL retain retail bonus and redemption valuation details without rewriting historical values.

#### Scenario: Mark a retail scheme redeemed
- **WHEN** the organizer records redemption
- **THEN** the system records redemption status and date
