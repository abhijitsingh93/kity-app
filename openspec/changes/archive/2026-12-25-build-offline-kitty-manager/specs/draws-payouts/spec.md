## Purpose

Defines eligible winner selection, auction settlement calculations, and traceable payout records for kitty cycles.

## ADDED Requirements

### Requirement: Lucky Draw selects an eligible person
The system SHALL offer an animated random draw and manual selection from eligible people in a Lucky Draw kitty. A person who has already won in that kitty SHALL not be eligible again, including when that person holds multiple tickets. The system SHALL keep winners paying scheduled installments through the end of the kitty.

#### Scenario: Run a random draw
- **WHEN** the organizer starts a draw for a cycle with at least one eligible person
- **THEN** the picker selects only an eligible person and records the result and audit timestamp

#### Scenario: Exclude a previous winner
- **WHEN** a person has already won a cycle in the same kitty
- **THEN** that person is excluded from subsequent random and manual selections in that kitty

#### Scenario: No eligible person remains
- **WHEN** the organizer attempts a draw after every person has won
- **THEN** the system does not select a winner and explains that no eligible person remains

### Requirement: Organizer can override a draw result with an audit trail
The system SHALL let an organizer lock or explicitly override a draw result. An override SHALL require confirmation and SHALL record the prior result, replacement result, action time, and action details in the local audit history.

#### Scenario: Confirm a draw override
- **WHEN** the organizer confirms a replacement winner
- **THEN** the system records the replacement and its audit details and displays the updated result

### Requirement: Auction settlement uses configured kitty terms
For an Auction/Bidding cycle, the system SHALL calculate total pot as the configured installment amount multiplied by the number of active slots, record the winning bid discount, and calculate payout as total pot minus bid discount minus organizer commission. When configured as a percentage, organizer commission SHALL be calculated from the total pot. The system SHALL calculate an equal dividend for each distinct active member or active slot according to the kitty's configured basis, allocate remainder paise in stable recipient-ID order, and ensure the aggregate dividend equals the bid discount. For a shared slot, a next-installment slot dividend SHALL be allocated among holders by their configured share ratios; a member-based credit SHALL be distributed across that member's available next-cycle dues in proportion to remaining due capacity. The system SHALL reject a next-installment settlement when there is no next cycle or a recipient's next-cycle dues cannot absorb the full credit. It SHALL apply the kitty's configured dividend disposition by either crediting the next installment or recording a separate distribution.

#### Scenario: Settle an auction with commission
- **WHEN** the organizer records a winning bid and a configured commission rate
- **THEN** the system shows the pot, discount, commission, payout, configured dividend basis, and calculated dividend

#### Scenario: Settle an auction without commission
- **WHEN** the kitty has no organizer commission and the organizer records a winning bid
- **THEN** the system calculates payout as the total pot less the bid discount

#### Scenario: Credit dividends to the next installment
- **WHEN** the kitty is configured to credit auction dividends to the next installment
- **THEN** the system records each recipient's credit against that next due and preserves the original payment and bid records

#### Scenario: Record dividends as a separate distribution
- **WHEN** the kitty is configured to distribute auction dividends separately
- **THEN** the system records each recipient's distribution separately from installment payments

### Requirement: Organizer can record payout disbursement
The system SHALL let an organizer record payout status, date, payment method, and optional receipt photo or digital signature for a cycle. For a shared slot, the organizer SHALL record the actual payout allocation among its holders.

For a Lucky Draw payout, the organizer SHALL select one active slot held by the drawn person; for an auction payout, the organizer SHALL select the winning slot when recording the disbursement. The selected slot's payout allocations SHALL include each holder and reconcile exactly to the cycle payout in integer paise. Receipt and signature attachments SHALL be copied into app-local storage before their local paths are recorded.

#### Scenario: Record a payout
- **WHEN** the organizer records a disbursement for a cycle
- **THEN** the system stores its payout details and displays the cycle as paid out

#### Scenario: Allocate a shared-slot payout
- **WHEN** a winning enrollment is a shared slot
- **THEN** the organizer can record the actual amount allocated to each holder and the recorded allocations reconcile to that slot's payout

#### Scenario: Associate the draw winner with a slot
- **WHEN** the organizer records a payout for a drawn person who holds one or more active slots
- **THEN** the organizer selects one of that person's active slots and the payout is associated with that slot

#### Scenario: Correct a past payout
- **WHEN** the organizer edits a previously recorded payout
- **THEN** the system requires explicit confirmation and writes the change to the local audit history
