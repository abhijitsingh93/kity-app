## MODIFIED Requirements

### Requirement: Auction settlement uses configured kitty terms
The system SHALL calculate pot, commission, payout, and dividends from configured active-slot and allocation terms. A settled auction SHALL support a confirmed correction that recalculates its payout, commission, dividends, and affected next-installment credits without silent historical mutation.

#### Scenario: Settle an auction
- **WHEN** the organizer records a winning bid
- **THEN** the system reconciles pot, payout, commission, and dividends

#### Scenario: Correct an auction settlement
- **WHEN** an organizer confirms a corrected bid or settlement
- **THEN** the system recalculates the commission, payout, and dividends atomically and records before/after values

#### Scenario: Block a correction after payout disbursement
- **WHEN** auction correction values would invalidate an already disbursed payout
- **THEN** the system SHALL require or direct payout correction first and SHALL NOT partially rewrite the settlement

### Requirement: Organizer can record payout disbursement
The system SHALL record payout status and allocations and reconcile shared-slot allocations to integer paise. Payout corrections SHALL show the original and proposed total, date, mode, allocations, attachments, and dependents before confirmation.

#### Scenario: Record a payout
- **WHEN** the organizer records a disbursement
- **THEN** the system stores the payout details and associated slot

#### Scenario: Correct payout details
- **WHEN** the organizer confirms a payout correction
- **THEN** the system replaces or reverses the affected payout values atomically and records before/after audit details

#### Scenario: Reverse an incorrect payout
- **WHEN** the organizer confirms payout reversal
- **THEN** the system removes the paid status from the cycle, restores reconciliation state, and retains a reversal audit entry
