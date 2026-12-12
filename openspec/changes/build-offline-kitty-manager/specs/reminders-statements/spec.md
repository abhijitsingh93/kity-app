## Purpose

Defines organizer-controlled payment reminders and readable, shareable member and group financial statements.

## ADDED Requirements

### Requirement: Organizer can prepare localized payment reminders
The system SHALL let the organizer create and preview reminder messages in English, Hinglish, or Punjabi using member name, kitty name, month, due amount, and UPI ID placeholders. The organizer SHALL initiate delivery through an available WhatsApp, SMS, or system sharing target; the app SHALL NOT claim a message was delivered unless delivery is confirmed by that target.

#### Scenario: Prepare a reminder with member details
- **WHEN** the organizer chooses a member and reminder template
- **THEN** the system fills available placeholders, formats the due amount in Indian currency, and lets the organizer review the message before sharing

#### Scenario: A placeholder has no value
- **WHEN** a selected member has no value for an optional placeholder such as UPI ID
- **THEN** the system presents a usable preview without exposing an unresolved placeholder token

#### Scenario: No delivery target is available
- **WHEN** no compatible messaging or sharing target is available
- **THEN** the system keeps the reminder text available for copying and explains that it was not sent

### Requirement: System generates member passbooks and group statements
The system SHALL generate a read-only member passbook showing payment history, pending dues, and payout status, and SHALL generate member receipts and monthly group summaries as shareable PNG or PDF documents.

#### Scenario: Generate a member passbook
- **WHEN** an organizer selects a member and requests a passbook
- **THEN** the system generates a read-only statement for that member with recorded payment, due, and payout information

#### Scenario: Share a generated statement
- **WHEN** an organizer shares a generated receipt or statement
- **THEN** the system invokes the device sharing flow with the generated document and leaves delivery to the selected target
