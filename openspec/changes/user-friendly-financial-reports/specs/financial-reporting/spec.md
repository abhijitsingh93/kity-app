## Purpose

Provides reconciled, end-user-readable member passbooks and kitty accounting statements across PDF and Excel exports.

## ADDED Requirements

### Requirement: Member passbooks show reconciled installment balances
The system SHALL generate a member passbook that groups financial activity by kitty, cycle, and slot and explains each installment balance in human-readable terms.

#### Scenario: Passbook includes a complete due
- **WHEN** a member has an installment with no dividend credit or penalty
- **THEN** the passbook SHALL show the kitty name, cycle number, slot number, due date, net payable, payment entries, and remaining balance

#### Scenario: Passbook includes dividend and penalty adjustments
- **WHEN** a due has a dividend credit or a late fee
- **THEN** the passbook SHALL show the original installment separately from each adjustment and calculate net payable as installment minus dividend credit plus penalty

#### Scenario: Passbook includes partial or multiple payments
- **WHEN** a due has one or more payments
- **THEN** the passbook SHALL retain each payment's date, mode, and reference and reconcile the sum of payments against the net payable

#### Scenario: Passbook has no financial activity
- **WHEN** a member has no dues or payout allocations
- **THEN** the passbook SHALL report that no financial activity is available instead of displaying database identifiers or empty placeholder rows

### Requirement: Member passbooks include payout allocations
The system SHALL include payout disbursements allocated to the member when they are available.

#### Scenario: Allocated payout is displayed
- **WHEN** a member received an allocated payout
- **THEN** the passbook SHALL show the kitty, cycle, slot, payout date, payment mode, and allocated amount

#### Scenario: Payout details are unavailable
- **WHEN** no payout allocation exists for a member
- **THEN** the passbook SHALL omit the payout rather than inventing a zero or unknown payout

### Requirement: Passbook totals reconcile exactly
The system SHALL calculate passbook totals only in integer paise and SHALL not rely on rounded display strings.

#### Scenario: Totals are rendered
- **WHEN** the passbook is generated
- **THEN** it SHALL show total net payable, total paid, total outstanding, and total payouts received as reconciled amounts

#### Scenario: Displayed money is formatted
- **WHEN** an amount is shown
- **THEN** the system SHALL format it with the rupee symbol and Indian currency grouping

### Requirement: Accounting exports distinguish summary and transaction detail
The system SHALL provide a selected-kitty accounting summary and an itemized transaction view in CSV and Excel exports.

#### Scenario: CSV export is end-user readable
- **WHEN** the organizer exports accounting data as CSV
- **THEN** the file SHALL use stable human-readable headers and SHALL contain summary and transaction records without database IDs

#### Scenario: Excel export separates report views
- **WHEN** the organizer exports accounting data as Excel
- **THEN** the workbook SHALL contain separate Summary and Transactions sheets and SHALL use numeric paise values for calculation columns

### Requirement: Accounting transaction detail is complete
The system SHALL include dues, payments, penalties, dividend credits, and payouts in the selected kitty transaction view.

#### Scenario: A due is exported
- **WHEN** a cycle has one or more installment dues
- **THEN** the export SHALL show member, slot, cycle, due date, installment, dividend credit, penalty, net payable, paid, outstanding, and status

#### Scenario: A payment is exported
- **WHEN** a payment is recorded
- **THEN** the export SHALL show member, slot, cycle, payment date, mode, reference, and amount

#### Scenario: A payout is exported
- **WHEN** a payout is disbursed
- **THEN** the export SHALL show cycle, payout date, mode, allocated member or slot activity, and amount
