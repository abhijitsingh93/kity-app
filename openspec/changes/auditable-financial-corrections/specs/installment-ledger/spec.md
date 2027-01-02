## MODIFIED Requirements

### Requirement: Organizer can record installment payments
The system SHALL let an organizer record an installment payment against an enrollment and cycle with amount, payment date, payment mode, and optional reference or note. Supported payment modes SHALL include cash, UPI, bank transfer, and cheque. The system SHALL represent currency in integer paise. Recorded payments SHALL also support confirmed correction or reversal.

#### Scenario: Record a payment
- **WHEN** the organizer records a valid payment
- **THEN** the system stores the amount and payment details and updates the amount collected for that due

#### Scenario: Reject a payment for an unknown enrollment or cycle
- **WHEN** an organizer attempts to record a payment whose enrollment or cycle does not belong to the kitty
- **THEN** the system rejects the entry and leaves the ledger unchanged

#### Scenario: Correct a recorded payment
- **WHEN** an organizer confirms a payment correction
- **THEN** the system updates the payment atomically, recalculates due status and outstanding balance, and records the correction audit

#### Scenario: Reverse a recorded payment
- **WHEN** an organizer confirms a payment reversal
- **THEN** the system restores the due's prior unpaid balance and retains the reversed payment in audit history

### Requirement: Ledger calculates due status and penalties
The system SHALL derive Paid, Pending, Overdue, or Partial status from the due date, recorded payments, and configured grace period. Confirmed corrections to cycle dues SHALL recalculate outstanding balances and penalties without silently changing unrelated cycles.

#### Scenario: Identify an overdue due
- **WHEN** a due date and its configured grace period have passed and the amount due is not fully paid
- **THEN** the system marks the due Overdue and shows any applicable penalty

#### Scenario: Apply a configured late fee
- **WHEN** a due remains unpaid beyond its configured grace period
- **THEN** the system calculates and records the penalty in integer paise according to the kitty's configured rule

#### Scenario: Correct a cycle due
- **WHEN** an organizer confirms a correction to one cycle or future-cycle amount
- **THEN** the system updates only the explicitly selected affected dues and recalculates status and penalties
