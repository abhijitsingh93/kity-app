## Purpose

Provides repeatable end-to-end validation for the app's critical offline, security, and financial workflows on a supported mobile device or emulator.

## ADDED Requirements

### Requirement: Critical mobile workflows have integration coverage
The system SHALL have integration tests for the organizer workflows that combine navigation, database operations, platform services, and user feedback.

#### Scenario: PIN lock workflow is exercised
- **WHEN** the integration suite runs the app lock setup and unlock workflow
- **THEN** the suite SHALL verify setup, unlock, and locked-state behavior

#### Scenario: Financial workflow is exercised
- **WHEN** the integration suite records a payment and completes a draw or payout workflow
- **THEN** the suite SHALL verify navigation, persisted state, and displayed confirmation

#### Scenario: Backup restore workflow is exercised
- **WHEN** the integration suite exports and restores an encrypted backup
- **THEN** the suite SHALL verify destination selection, validation, confirmation, and restored state

### Requirement: Integration tests are repeatable and isolated
The integration suite SHALL use isolated local test data and SHALL avoid dependence on production records or external network services.

#### Scenario: Test run starts with isolated data
- **WHEN** an integration test starts
- **THEN** the app SHALL use a test database or equivalent isolated state that does not replace organizer data

#### Scenario: Test run uses local-only services
- **WHEN** the integration suite exercises core workflows
- **THEN** it SHALL complete without requiring a remote API or network connection
