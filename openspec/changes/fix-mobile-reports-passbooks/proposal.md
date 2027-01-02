## Why

The accounting and passbook report actions appear to do nothing on mobile because their platform-facing flows either lack visible progress and recoverable error feedback or do not expose a reliable destination-selection and share outcome. Member passbook generation also fails for members who have outstanding dues but no recorded payments because report normalization attempts to sort an unmodifiable empty-payment list. Unit coverage confirms report generation works in other data shapes, so these remaining defects are in the mobile interaction path and no-payment edge case.

## What Changes

- Make mobile accounting report export explicitly select a kitty and preserve the existing CSV and Excel formats.
- Add loading and result feedback for accounting exports, including cancellation and failure distinctions.
- Make member passbook sharing provide visible generation/loading feedback and distinguish success, cancellation, and failure.
- Make member passbook sharing available from both the member row and share icon.
- Prevent passbook report generation from sorting unmodifiable payment fallback lists.
- Add regression coverage for members who have dues and no payments.
- Ensure generated files use mobile-compatible names and passbooks use an Android share filename override.
- Keep app lock configuration and unlock behavior out of scope.

## Capabilities

### New Capabilities

- None.

### Modified Capabilities

- `backup-accounting-export`: Change accounting export behavior so mobile organizers can select the kitty to export and receive a clear save/cancel/failure outcome.
- `reminders-statements`: Change member passbook sharing behavior so mobile generation/share failures are visible and native sharing receives a usable PDF filename.

## Impact

- Affected UI: `lib/features/security/settings_page.dart` and `lib/features/reminders/statement_pages.dart`.
- Affected platform integration: `lib/core/platform/device_integrations.dart`.
- Affected tests: widget/export integration coverage for kitty selection, save cancellation/failure, passbook generation, and mobile sharing.
- No database schema or app lock behavior changes are planned.
