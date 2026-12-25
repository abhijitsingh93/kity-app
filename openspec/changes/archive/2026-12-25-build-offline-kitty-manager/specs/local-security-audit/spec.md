## Purpose

Defines privacy safeguards for local financial information and a traceable history of sensitive organizer actions.

## ADDED Requirements

### Requirement: Organizer can protect app access
The system SHALL support an app lock using a device biometric when available and a user-configured PIN. The app SHALL not expose protected financial screens until the configured lock is satisfied.

#### Scenario: Unlock with configured biometric
- **WHEN** a user opens a locked app and successfully authenticates with the configured device biometric
- **THEN** the app grants access to protected screens

#### Scenario: Unlock when biometric is unavailable
- **WHEN** biometric authentication is unavailable or fails
- **THEN** the app offers the configured PIN path without disabling the lock

### Requirement: Destructive and historical financial actions require confirmation and audit
The system SHALL require explicit confirmation before deleting a kitty, resetting a draw, or editing a past payout. After a confirmed action, it SHALL write an audit entry locally with entity, action, timestamp, and sufficient before-and-after details to identify the change.

#### Scenario: Cancel a destructive action
- **WHEN** the organizer declines the confirmation for a kitty deletion, draw reset, or past-payout edit
- **THEN** the system leaves the affected data unchanged and creates no success record for the action

#### Scenario: Complete a confirmed sensitive action
- **WHEN** the organizer confirms one of the specified sensitive actions
- **THEN** the system applies the change and records its audit entry as part of the same successful operation

### Requirement: Audit history remains available locally
The system SHALL let the organizer review audit history for sensitive kitty, draw, and payout changes while the device is offline.

#### Scenario: Review audit history offline
- **WHEN** the organizer opens the audit history without network access
- **THEN** the system shows locally recorded audit entries in time order
