# Kitty Manager User Manual

## Purpose

Kitty Manager is an offline organizer app for members, installment kitties, payments, draws or auctions, payouts, reports, reminders, and encrypted backups.

All core records are stored on the device. The app does not require an account or remote server to operate.

## Contents

1. [Install and open the app](#install-and-open-the-app)
2. [Understand the main screens](#understand-the-main-screens)
3. [Set up a complete kitty](#set-up-a-complete-kitty)
4. [Manage members](#manage-members)
5. [Enroll slots](#enroll-slots)
6. [Record and review payments](#record-and-review-payments)
7. [Run Lucky Draw cycles](#run-lucky-draw-cycles)
8. [Run Auction kitty cycles](#run-auction-kitty-cycles)
9. [Record payouts](#record-payouts)
10. [Use Retail/Gold kitty features](#use-retailgold-kitty-features)
11. [Review kitty and member details](#review-kitty-and-member-details)
12. [Generate reports, statements, and exports](#generate-reports-statements-and-exports)
13. [Protect the app and use audit history](#protect-the-app-and-use-audit-history)
14. [Back up and restore](#back-up-and-restore)
15. [Troubleshooting](#troubleshooting)
16. [Feature quick reference](#feature-quick-reference)

## Install and open the app

### Android

1. Copy `app-release.apk` to the Android phone or send it through a trusted transfer method.
2. Open the APK from Files or the transfer app.
3. Approve installation from the source if Android asks for permission.
4. Open **Kitty Manager** from the app drawer.

If Android blocks the APK, allow installation only from the app or file source you recognize. Do not install the APK through an untrusted website.

### First launch

On first launch, the app shows the dashboard. A setup checklist identifies the next action:

- Create a kitty.
- Add at least one member.
- Enroll a slot.
- Record the first payment.

![Example dashboard with setup guidance and local-record summary](screenshots/01-dashboard.png)

**Screen: Dashboard.** Use the setup cards and metric cards to open the relevant Kitty, Member, or Ledger workflow.

## Understand the main screens

The primary navigation has four destinations:

| Destination | Use |
|---|---|
| Dashboard | Review collections, overdue dues, setup progress, and upcoming draws |
| Kitties | Create, search, filter, edit, export, or open kitty workflows |
| Members | Add, search, edit, import, and review member activity |
| Ledger | Review all dues or filter by kitty, member, and status |

On small phones, these destinations appear in the bottom navigation. On wide screens, the app uses a navigation rail.

### Dashboard

The dashboard calculates totals from local records. It can show:

- Active kitties
- Monthly collections and target
- Overdue dues
- Upcoming draws
- Setup actions

Selecting a metric normally opens the relevant list or filtered ledger.

### Core data rules

- Payments and payouts use paise internally.
- A single rupee is stored as 100 paise.
- Data stays in the local database until you export or back it up.
- Deleting or changing sensitive records may require confirmation.

## Set up a complete kitty

### Create a kitty

1. Open **Kitties**.
2. Tap **New kitty**.
3. Enter a name.
4. Select the kitty mode:
   - Lucky Draw
   - Auction
   - Retail/Gold
5. Enter the installment amount, cycle count, and schedule frequency.
6. Set the first due date.
7. Add grace days and any fixed or percentage late fee.
8. Add mode-specific settings.
9. Tap **Create kitty** or **Save**.

The app rejects missing names, invalid amounts, invalid cycle counts, or unsupported configuration.

![Example kitty creation form](screenshots/05-create-kitty.png)

**Screen: Create kitty.** Review all required terms before saving. Some mode-specific settings appear only for the selected kitty type.

### Kitty modes

#### Lucky Draw

Lucky Draw kitties use eligible member selection for each cycle. A person who has already won is not eligible again in the same kitty.

#### Auction

Auction kitties use configured bid, commission, pot, payout, and dividend terms. Review the auction result before settlement.

#### Retail/Gold

Retail/Gold kitties track retail or gold bonus and redemption values. Mark the scheme redeemed only after the configured cycle and redemption conditions are complete.

### Edit or remove a kitty

Open a kitty card and use the popup menu:

- **View details**
- **Edit kitty**
- **Mark redeemed** for Retail/Gold
- **View payouts**
- **Delete kitty**
- **Export profile**

Editing schedule or financial terms can be blocked after financial activity has started. This prevents changing historical accounting terms.

Deletion is destructive and requires confirmation. The app records the deletion in audit history where the workflow provides it.

![Kitties list with synthetic example records](screenshots/02-kitties.png)

**Screen: Kitties.** Search by name, filter by status, or open a kitty card.

## Manage members

### Add a member manually

1. Open **Members**.
2. Tap **Add member**.
3. Enter the member name.
4. Optional fields include phone, UPI ID, notes, nominee, and reference.
5. Tap **Save**.

The member name is required. Optional fields remain empty until populated.

![Example member creation form](screenshots/06-create-member.png)

**Screen: Add member.** Enter only the details you need. Contact, UPI, and nominee values remain local.

### Import from contacts

1. Open **Members**.
2. Tap the contacts/import icon.
3. Grant permission only if you want to select a device contact.
4. Choose a contact.

If permission is denied or unavailable, return to the manual member form. Import is optional.

### Search and sort members

Use the search field to match names or phones. Use the sort icon to change between name order and newest-first order.

Search updates after a short typing pause to reduce repeated filtering.

![Example members list](screenshots/03-members.png)

**Screen: Members.** Use the member card or menu to open details, edit, view history, or export.

### Member actions

From a member menu you can:

- View activity
- Edit the member
- View or add reliability history
- Export a profile

## Enroll slots

An enrollment connects a member or shared holders to a kitty slot.

### Enroll a single holder

1. Open **Members** or use a kitty detail's enrollment action.
2. Choose **Enroll a slot**.
3. Select the kitty.
4. Confirm or accept the displayed next slot number.
5. Select the member.
6. Set the holder share to 100%.
7. Tap **Enroll** or **Save**.

The next slot number is generated by the app and is not normally manually editable.

### Enroll a shared slot

1. Add more than one holder to the slot.
2. Enter each holder's share in basis points or percentage.
3. Verify the total equals 100%.
4. Save only after the share total is complete.

The app splits the installment amount into paise and reconciles the total.

![Example slot enrollment form](screenshots/07-enroll-slot.png)

**Screen: Enroll a slot.** Review the selected kitty, generated slot number, holders, and 100% share total before saving.

## Record and review payments

### Open the ledger

Open **Ledger** to see dues across kitties and members. The ledger can filter by:

- All or one kitty
- All or one member within the selected kitty
- Paid
- Pending
- Overdue
- Partial

The all-kitties view does not show a member selector until a kitty is selected.

![Ledger with synthetic payment examples](screenshots/08-payment-ledger.png)

**Screen: Ledger.** Use status chips and kitty/member filters to narrow dues.

### Record a payment

1. Open the due card.
2. Tap **Record payment**.
3. Enter the amount in rupees or paise-supported form.
4. Choose the payment date.
5. Select Cash, UPI, Bank transfer, or Cheque.
6. Add an optional reference or note.
7. Tap **Save payment**.

The app validates positive amounts and prevents the payment from exceeding the due's outstanding balance.

After saving:

- A partial payment creates or retains a Partial or Pending status.
- A completed due becomes Paid.
- The ledger retains each individual payment entry.

Advance payments are associated with the selected future cycle and do not mark unrelated dues paid.

### Status definitions

| Status | Meaning |
|---|---|
| Paid | Principal is fully paid |
| Pending | Principal is incomplete and still within the allowed grace period |
| Partial | A payment exists but principal remains incomplete |
| Overdue | Grace period elapsed and principal remains unpaid |

A configured late fee is calculated according to the kitty's fixed or percentage rule.

## Run Lucky Draw cycles

1. Open **Kitties**.
2. Open a Lucky Draw kitty.
3. Open the cycle or **Lucky Draw** workflow.
4. Choose:
   - **Random draw**
   - **Choose manually**
5. For random selection, wait for the animated result and review the winner.
6. For manual selection, choose an eligible member and confirm.

Eligible people exclude existing winners. In a shared slot, the same person is not eligible again even if the person holds more than one share.

![Lucky Draw cycle screen](screenshots/09-lucky-draw.png)

**Screen: Lucky Draw cycles.** Review eligible cycles, winner status, and payout status before choosing an action.

### Lock and override results

A recorded result can be locked. An override requires confirmation and creates audit details for the previous and replacement winner.

Canceling an override leaves the existing winner unchanged.

## Run Auction kitty cycles

1. Open an Auction kitty.
2. Open the auction cycle.
3. Enter or record the winning bid and auction settlement terms.
4. Review:
   - Pot
   - Commission
   - Payout
   - Dividend credits
5. Confirm the settlement.

The app reconciles the configured amounts and creates dividend or due adjustments according to the kitty terms.

Settlement corrections or replacements require the relevant confirmation and audit workflow.

![Auction cycle screen](screenshots/12-auction.png)

**Screen: Auction cycles.** Review the scheduled auction cycles and the action available for each cycle.

## Record payouts

1. Open **View payouts** for the kitty or open the cycle payout screen.
2. Tap **Record payout**.
3. Enter the payment date and payout mode.
4. For a shared slot, enter an allocation for each holder.
5. Verify allocations reconcile to the payout amount.
6. Add receipt or signature information if needed.
7. Save and confirm.

The payout page can also accept an attached receipt or signature image.

![Payout cycle screen](screenshots/10-payout.png)

**Screen: Payouts.** Review cycle, winner, payout status, and holder allocations.

Editing a historical payout requires confirmation. Canceled corrections preserve the original payout and audit history.

## Use Retail/Gold kitty features

Retail/Gold kitties track:

- Retail or gold bonus terms
- Cash or redemption valuation
- Retail bonus kind and value
- Redemption mode
- Historical cycle valuation

To record redemption:

1. Open the Retail/Gold kitty.
2. Complete the configured cycle or valuation workflow.
3. Choose **Mark redeemed**.
4. Confirm the redemption date.

The app preserves redemption status and date and avoids rewriting historical valuation values.

## Review kitty and member details

### Kitty detail

A kitty detail page can show:

- Members and slots
- Dues and payments
- Cycles and status
- Lucky Draw results
- Auction results
- Payout activity
- Redemption status
- The recommended next action

Sections start compact and can be expanded. Selecting a record opens the existing ledger or cycle workflow.

### Member detail

A member detail page can show:

- Kitty enrollments
- Shared-slot percentages
- Payments by kitty
- Lucky Draw wins
- Payout activity
- Reliability history

Use the refresh icon after changing related records.

## Generate reports, statements, and exports

### Member and kitty profiles

Open the member or kitty menu and choose export. Supported formats include PDF and Excel-compatible files.

Exports:

- Use human-readable labels.
- Format currency and dates.
- Do not expose internal database IDs.
- Leave optional empty fields clearly blank or marked unavailable.

### Member passbooks

Open the reminders/statements workflow and select a member.

A passbook can include:

- Kitty context
- Cycle and due details
- Individual payments
- Payout allocations
- Reconciled totals

The passbook is generated as PDF and can be shared through the device.

![Member passbook screen](screenshots/14-passbook.png)

**Screen: Member passbooks.** Select a member and use the share icon to generate a passbook.

### Accounting export

Select a kitty and choose the accounting export. CSV and workbook exports can contain:

- Summary totals
- Transaction rows
- Dues
- Payments
- Penalties
- Dividend credits
- Payouts

Review the selected destination before saving. Cancellation or generation failure is distinct from success.

### Reminders

Use the reminder workflow to prepare English, Hinglish, or Punjabi text.

The app fills available member and financial placeholders for review before invoking the device sharing target.

It does not guarantee that a message app or contact recipient is available.

![Payment reminder preview](screenshots/13-reminder.png)

**Screen: Payment reminder.** Review template text and recipient placeholders before opening a device share target.

### Filename behavior

Generated files use sanitized names and retain `.pdf`, `.csv`, or `.xlsx` extensions.

## Protect the app and use audit history

### App lock

Open **Settings** from the app-bar gear icon.

The security section can configure:

- App PIN
- Biometric unlock
- PIN fallback

When a lock is enabled, protected use requires successful unlock.

If biometric authentication is unavailable or canceled, use the configured PIN path.

Do not share or reuse your PIN outside the app.

![Example app settings and security/backup section](screenshots/11-settings.png)

**Screen: Settings.** Access app lock, encrypted backup, restore, accounting export, and audit-related actions.

### Audit history

Open audit history from Settings or the app's audit action.

The audit can show sensitive actions such as:

- Kitty deletion
- Draw override
- Payout correction
- Backup or restore outcome

Open an entry to review its recorded JSON details.

Canceling a destructive action leaves the affected records unchanged.

## Back up and restore

### Create an encrypted backup

1. Open **Settings**.
2. Tap **Encrypted backup** or the available backup action.
3. Enter a strong backup secret.
4. Confirm export.
5. Choose a device destination.

The backup is not an unencrypted copy. Keep the secret in a safe place; it is required for restore.

If destination selection or encryption fails, the app reports failure and does not report success.

### Restore a backup

1. Open **Settings**.
2. Choose restore.
3. Select a backup file.
4. Enter the backup secret.
5. Review validation results.
6. Confirm the explicit restore.

The app validates the backup before applying it. Corrupt or incompatible backups leave current records unchanged.

After restore, review the Dashboard and Ledger before continuing financial work.

## Troubleshooting

### A list is empty

- Confirm the required kitty or member has been created.
- Check active search and status filters.
- Return to the Dashboard and use the setup action.

### No dues appear

- Confirm a slot holder is enrolled.
- Confirm the kitty schedule has generated cycles.
- Check current kitty/member/status filters.
- Clear the filters in the Ledger.

### A payment is rejected

- Enter a positive amount.
- Ensure the amount is not more than outstanding principal.
- Confirm the payment belongs to the intended kitty, member, and cycle.

### A draw has no eligible winner

- Every eligible person may already have won.
- Confirm the kitty has active slot enrollments.
- Cancel and review member enrollment or cycle status.

### An audit or payout action is blocked

- Read the displayed confirmation or validation message.
- Confirm the cycle and historical record are correct.
- Cancel if the action was not intended.

### Restore fails

- Verify the backup file is compatible.
- Re-enter the exact backup secret.
- Confirm the file was not corrupted during transfer.
- Do not retry with a blank or changed secret.

### Export or share is unavailable

- Confirm the device destination or share app is available.
- Check storage/file permissions.
- Try a new destination.
- Recreate the export after access is restored.

### The app appears slow

- Reopen only the needed tab.
- Clear large search text or status filters.
- Avoid repeatedly refreshing during an unfinished operation.
- Export or back up large data before reinstalling or updating the app.

## Feature quick reference

| Task | Start here | Main action |
|---|---|---|
| Create a kitty | Kitties | New kitty |
| Add a member | Members | Add member |
| Enroll a slot | Members or kitty detail | Enroll a slot |
| Record a payment | Ledger or kitty detail | Record payment |
| Run Lucky Draw | Kitty detail or draw page | Random draw / Choose manually |
| Record auction | Auction cycle | Record settlement |
| Record payout | Payout page | Record payout |
| Review member activity | Members | View activity |
| Export profile | Member or kitty menu | Export profile |
| Generate passbook | Reminders/statements | Select member and share |
| Export accounting data | Settings/accounting action | Select kitty and format |
| Protect app | Settings | App lock |
| Create backup | Settings | Encrypted backup |
| Restore backup | Settings | Restore backup |
| Review audit | Settings/Audit | Open audit entry |

## Terminology

- **Kitty:** a recurring installment or redemption group.
- **Slot:** one ticket or participation unit.
- **Holder:** member associated with a slot and share.
- **Share:** proportion of a slot held by a member.
- **Due:** scheduled installment obligation for a slot holder and cycle.
- **Payment:** amount applied toward a due.
- **Dividend credit:** cycle credit applied to a due or member account.
- **Payout:** amount disbursed to a draw or auction winner.
- **Allocation:** payout portion assigned to a member or shared slot.
- **Paise:** integer unit of Indian currency used for exact calculations.
