# local-security-audit Specification

## Purpose

Defines privacy safeguards and traceable local financial action history.

## Requirements

### Requirement: Organizer can protect app access
The system SHALL support device biometric and PIN fallback for protected financial screens.

#### Scenario: Unlock when biometric is unavailable
- **WHEN** biometric authentication is unavailable
- **THEN** the app offers the configured PIN path

### Requirement: Sensitive actions require confirmation and audit
The system SHALL require confirmation before deleting kitties, resetting draws, or editing past payouts and SHALL record audit details.

#### Scenario: Cancel a destructive action
- **WHEN** the organizer cancels confirmation
- **THEN** the system leaves affected data unchanged
