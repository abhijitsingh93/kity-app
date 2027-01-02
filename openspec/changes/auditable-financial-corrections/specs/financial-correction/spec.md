## Purpose

Provides confirmed, reversible financial correction workflows that preserve local audit history and reconcile dependent balances.

## ADDED Requirements

### Requirement: Financial corrections use preview and confirmation
The system SHALL show the original value, corrected value, and affected records before applying a sensitive financial correction. The organizer MUST confirm the correction and provide a reason.

#### Scenario: Preview a cycle amount correction
- **WHEN** an organizer opens a correction for a recorded cycle amount
- **THEN** the system shows the old and new amounts, affected dues, and whether dividends or payouts require recalculation

#### Scenario: Cancel a financial correction
- **WHEN** the organizer cancels the preview or confirmation
- **THEN** no financial record or audit entry SHALL be changed

#### Scenario: Confirm a financial correction
- **WHEN** the organizer confirms a valid correction
- **THEN** all affected updates SHALL complete atomically and an audit entry SHALL record the reason and before/after values

### Requirement: Unsupported corrections remain safely blocked
The system SHALL prevent corrections that cannot be reconciled safely and SHALL explain the blocked dependency.

#### Scenario: Disbursed payout blocks incompatible cycle correction
- **WHEN** a cycle amount correction would invalidate an existing disbursed payout or allocation
- **THEN** the system SHALL explain the dependency and SHALL NOT change the cycle or payout

#### Scenario: Correction would exceed due balances
- **WHEN** a payment or due correction would create an invalid overpayment or negative balance
- **THEN** the system SHALL reject the correction and leave existing records unchanged
