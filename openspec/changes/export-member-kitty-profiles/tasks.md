## 1. Generate profile documents

- [x] 1.1 Add member PDF and Excel profile generation for individual and bulk exports, including all stored member fields with readable labels and optional-value handling; verify generated outputs contain the expected member fields and omit database IDs.
- [x] 1.2 Add kitty PDF and Excel profile generation for individual and bulk exports, including configuration, associated names/slots/shares, and cycle dates without transaction history; verify populated and unassociated kitty exports.

## 2. Add export workflows

- [x] 2.1 Add per-record PDF/Excel export actions for members and kitties with explicit file destination selection and clear save/cancel/error feedback; verify each action creates the expected format and does not change local records.
- [x] 2.2 Add bulk member and kitty export actions in Privacy and data settings, creating one multi-profile PDF or workbook per requested export; verify empty-data and destination-cancel paths do not report success.

## 3. Validate compatibility

- [x] 3.1 Run focused profile-export service and widget tests, verify existing accounting/passbook export tests remain green, then run `flutter analyze` and the full Flutter test suite.
