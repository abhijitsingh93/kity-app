## Purpose

Defines scheduled dues and the local financial ledger used to record, review, and reconcile kitty installment payments.

## ADDED Requirements

### Requirement: Organizer can record installment payments
The system SHALL let an organizer record an installment payment against an enrollment and cycle with amount, payment date, payment mode, and optional reference or note. Supported payment modes SHALL include cash, UPI, bank transfer, and cheque. The system SHALL represent currency in integer paise.

#### Scenario: Record a payment
- **WHEN** an organizer records a valid payment for an enrollment and cycle
- **THEN** the system stores the amount and payment details and updates the amount collected for that due

#### Scenario: Reject a payment for an unknown enrollment or cycle
- **WHEN** an organizer attempts to record a payment whose enrollment or cycle does not belong to the kitty
- **THEN** the system rejects the entry and leaves the ledger unchanged

### Requirement: Ledger supports partial and advance payments
The system SHALL allow multiple payments toward one due and payments recorded ahead of a future due, while keeping each payment linked to its intended enrollment and cycle.

#### Scenario: Record a partial payment
- **WHEN** the amount recorded for a due is less than its amount due
- **THEN** the system retains the outstanding balance and marks the due as Partial

#### Scenario: Complete a due through multiple payments
- **WHEN** cumulative valid payments meet the amount due
- **THEN** the system marks the due as Paid and retains each individual payment entry

#### Scenario: Record an advance payment
- **WHEN** an organizer records a payment for a future cycle
- **THEN** the system associates it with that future enrollment and cycle without marking an unrelated due as paid

### Requirement: Ledger calculates due status and penalties
The system SHALL derive Paid, Pending, Overdue, or Partial status from the due date, recorded payments, and configured grace period. Paid SHALL take precedence when principal is complete; otherwise, Overdue SHALL take precedence after the grace period, including for partially paid dues, and Partial SHALL apply to an incomplete due with a payment still within its grace period. A configured one-time fixed-paise fee or percentage of the original installment SHALL be applied when principal remains unpaid at the end of the grace period, rounded down to integer paise, and shown separately from principal due. A complete payment dated on or before the final grace day SHALL not incur the fee; a later payment SHALL not erase an already accrued fee.

#### Scenario: Identify an overdue due
- **WHEN** a due date and its configured grace period have passed and the amount due is not fully paid
- **THEN** the system marks the due Overdue and shows any applicable penalty

#### Scenario: Apply a configured late fee
- **WHEN** a due remains unpaid beyond its configured grace period
- **THEN** the system calculates and records the penalty in integer paise according to the kitty's configured rule

### Requirement: Organizer can filter ledger statuses
The system SHALL provide one-tap filters for Paid, Pending, Overdue, and Partial installment dues.

#### Scenario: Filter overdue dues
- **WHEN** the organizer selects the Overdue filter
- **THEN** the system shows only dues currently classified as Overdue
