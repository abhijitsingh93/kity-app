## Why

The current kitty workbook is transaction-focused, while the member passbook PDF is a financial statement; neither provides a complete, easy-to-read profile export for members and kitties. Organizers need printable and spreadsheet versions for individual records or for a complete directory.

## What Changes

- Add PDF and Excel profile exports for members and kitties, supporting both individual and bulk export.
- Include all stored member fields, including phone, UPI ID, notes, nominee, and reference.
- Include kitty configuration, associated member/slot roster, and scheduled cycles; keep dues, payments, and payouts in the existing accounting/passbook exports.
- Format exports for people to read, using descriptive labels and formatted dates and currency rather than raw database IDs.
- Save generated files through an explicit user-selected destination and report cancellation or failure clearly.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `backup-accounting-export`: Add human-readable, individual and bulk PDF/XLSX exports of member and kitty profile information.

## Impact

- UI: Privacy and data settings plus member/kitty list or detail actions for individual exports.
- Existing export infrastructure: PDF generation, Excel workbook generation, and user-selected file saving.
- No database migration or new dependency is expected; financial transaction exports remain separate.
