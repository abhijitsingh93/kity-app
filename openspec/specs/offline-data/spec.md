# offline-data Specification

## Purpose

Defines local-first behavior and data-integrity guarantees for core workflows.

## Requirements

### Requirement: Core kitty workflows operate without a network
The system SHALL provide core kitty, member, ledger, draw, payout, and reporting workflows without a server.

#### Scenario: Complete an offline workflow
- **WHEN** the device has no network
- **THEN** the organizer can complete and review local workflows

### Requirement: Local financial records preserve integrity
Related financial updates SHALL complete atomically or leave prior records unchanged.

#### Scenario: A related update fails
- **WHEN** a transaction fails
- **THEN** the system rolls back incomplete changes

### Requirement: Currency calculations use integer paise
The system SHALL store and format currency using Indian grouping and integer paise.

#### Scenario: Display a rupee amount
- **WHEN** the system displays one hundred thousand rupees
- **THEN** it presents ₹1,00,000
