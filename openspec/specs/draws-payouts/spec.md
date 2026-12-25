# draws-payouts Specification

## Purpose

Defines eligible winner selection, auction settlement calculations, and traceable payout records.

## Requirements

### Requirement: Lucky Draw selects an eligible person
The system SHALL exclude prior winners and shall not select a person after every person in the kitty has won.

#### Scenario: Run a random draw
- **WHEN** at least one eligible person remains
- **THEN** the system records an eligible winner

### Requirement: Organizer can override a draw result with an audit trail
The system SHALL require confirmation for overrides and record prior and replacement results locally.

#### Scenario: Confirm a draw override
- **WHEN** the organizer confirms a replacement winner
- **THEN** the system records the replacement and audit details

### Requirement: Auction settlement uses configured kitty terms
The system SHALL calculate pot, commission, payout, and dividends from configured active-slot and allocation terms.

#### Scenario: Settle an auction
- **WHEN** the organizer records a winning bid
- **THEN** the system reconciles pot, payout, commission, and dividends

### Requirement: Organizer can record payout disbursement
The system SHALL record payout status and allocations and reconcile shared-slot allocations to integer paise.

#### Scenario: Record a payout
- **WHEN** the organizer records a disbursement
- **THEN** the system stores the payout details and associated slot
