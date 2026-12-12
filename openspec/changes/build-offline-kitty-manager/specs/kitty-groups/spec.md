## Purpose

Defines how organizers create and operate Lucky Draw, Auction/Bidding, and Retail/Gold kitty groups and their scheduled cycles.

## ADDED Requirements

### Requirement: Organizer can configure kitty groups
The system SHALL let an organizer create a named kitty with a mode of Lucky Draw, Auction/Bidding, or Retail/Gold, an installment amount, a cycle count, a frequency, and a start or first due date. The organizer SHALL be able to configure a grace period and no late fee, a fixed-paise late fee, or a percentage late fee. Mode-specific commission, auction dividend basis and disposition, retail bonus, and redemption valuation settings SHALL be captured when applicable. Auction dividend disposition SHALL support crediting the next installment or recording a separate distribution.

#### Scenario: Create an auction kitty with a dividend basis
- **WHEN** an organizer creates an Auction/Bidding kitty and chooses member- or slot-based dividends
- **THEN** the system stores the selected basis with that kitty and uses it for its auction calculations

#### Scenario: Reject invalid kitty configuration
- **WHEN** an organizer saves a kitty with a missing name, non-positive installment amount, invalid cycle count, or unsupported configuration
- **THEN** the system explains the validation error and does not create the kitty

#### Scenario: Preserve terms after financial records exist
- **WHEN** an organizer changes cycle, grace/late-fee, or auction settlement terms after dues or payouts are recorded
- **THEN** the system rejects the change and preserves the existing kitty configuration

### Requirement: Kitty cycles follow the configured schedule
The system SHALL generate the configured number of cycles at the selected frequency and present each cycle's due date and status to the organizer.

#### Scenario: Generate a monthly schedule
- **WHEN** an organizer creates a kitty with a monthly frequency and a valid first due date
- **THEN** the system creates one dated cycle for each configured cycle number in order

#### Scenario: View a kitty's cycles
- **WHEN** an organizer opens a kitty
- **THEN** the system shows its cycles and their due dates, collection status, and draw or payout status where applicable

### Requirement: Retail schemes track bonus and redemption value
The system SHALL let an organizer configure a Retail/Gold scheme's installment duration and bonus, choose cash-value or gold-weight redemption valuation, and record redemption status. For gold-weight valuation, the system SHALL retain the gold value or weight locked for each installment date.

#### Scenario: Record gold value for an installment
- **WHEN** an installment is recorded for a gold-weight Retail/Gold scheme
- **THEN** the system associates the organizer-entered gold rate or locked weight with that installment so later rate changes do not rewrite its recorded value

#### Scenario: Mark a retail scheme redeemed
- **WHEN** the organizer records redemption for a completed Retail/Gold scheme
- **THEN** the system records the redemption status and date without changing historical installment values
