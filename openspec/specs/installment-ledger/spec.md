# installment-ledger Specification

## Purpose

Provides filtering and review of installment dues across kitties and members.

## Requirements

### Requirement: Organizer can filter the ledger by kitty
The system SHALL show all installment dues by default and provide a kitty selector on the unscoped ledger. Selecting a kitty SHALL show only dues belonging to that kitty. Existing ledger views opened with a fixed kitty or member context SHALL retain that context.

#### Scenario: Open the unscoped ledger without filters
- **WHEN** the organizer opens the main ledger
- **THEN** the system shows dues for all kitties and members
- **AND** the kitty selector defaults to All kitties

#### Scenario: Select a kitty
- **WHEN** the organizer selects a kitty
- **THEN** the system shows only dues belonging to that kitty

#### Scenario: Preserve a detail-page ledger context
- **WHEN** the organizer opens a ledger from a kitty or member detail page
- **THEN** the system keeps the existing kitty or member context and does not replace it with an unscoped filter

### Requirement: Organizer can optionally filter a kitty ledger by member
The system SHALL show an optional member selector after a kitty is selected. The selector SHALL contain members associated with that kitty and default to All members. Selecting a member SHALL show only that member's dues in the selected kitty. Changing or clearing the kitty selection SHALL clear the member selection.

#### Scenario: Show members associated with the selected kitty
- **WHEN** the organizer selects a kitty in the unscoped ledger
- **THEN** the system shows a member selector containing members associated with that kitty
- **AND** the selector defaults to All members

#### Scenario: Filter dues by a selected member
- **WHEN** the organizer selects a member from the selected kitty's member selector
- **THEN** the system shows only dues for that member in that kitty

#### Scenario: Change the selected kitty
- **WHEN** the organizer selects a different kitty
- **THEN** the system clears the previous member selection and shows all members' dues for the newly selected kitty

#### Scenario: Clear the kitty selection
- **WHEN** the organizer selects All kitties
- **THEN** the system clears the member selection, hides the member selector, and shows dues for all kitties and members

#### Scenario: Combine status and enrollment filters
- **WHEN** the organizer applies a status filter while a kitty or member filter is selected
- **THEN** the system shows only dues matching both the enrollment filters and the selected status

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
The system SHALL derive Paid, Pending, Overdue, or Partial status from the due date, recorded payments, and configured grace period. Paid SHALL take precedence when principal is complete; otherwise, Overdue SHALL take precedence after the grace period, including for partially paid dues, and Partial SHALL apply to an incomplete due with a payment still within its grace period. A configured one-time fixed-paise fee or percentage of the original installment SHALL be applied when principal remains unpaid at the end of the grace period.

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
