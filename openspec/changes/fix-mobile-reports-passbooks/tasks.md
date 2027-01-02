## 1. Accounting Export Selection

- [x] 1.1 Add a mobile kitty selection flow before accounting CSV/workbook generation and verify a single selected kitty is passed to the export service.
- [x] 1.2 Handle the no-kitties and cancelled-selection cases with distinct messages and verify neither export nor save is attempted.
- [x] 1.3 Add busy/loading and duplicate-submission protection to both accounting export buttons and verify the button state while generation or saving is pending.

## 2. Accounting Export Outcomes

- [x] 2.1 Update accounting export methods to cover success, destination cancellation, and generation/save failure in separate outcomes and verify each message.
- [x] 2.2 Add lifecycle guards around database, report, and file-picker awaits and verify no post-disposal state update occurs.
- [x] 2.3 Preserve the selected kitty name in generated CSV/workbook filenames and verify sanitized names and MIME types.

## 3. Passbook Sharing

- [x] 3.1 Add generation/sharing busy state and duplicate-submission protection to the member passbook share action and verify visible progress.
- [x] 3.2 Add passbook share error handling and lifecycle guards and verify success-flow-opened, unavailable-target, and failure outcomes remain distinct.
- [x] 3.3 Extend the shared file gateway to supply a sanitized PDF filename override and verify native share parameters include the filename and PDF MIME type.

## 4. Regression Coverage

- [x] 4.1 Add widget tests for accounting kitty selection, cancellation, success, failure, and duplicate presses and verify they pass.
- [x] 4.2 Add passbook widget/service tests for generation, unavailable sharing, failure, and lifecycle disposal and verify they pass.
- [x] 4.3 Run targeted report/export tests and static analysis, and verify `flutter test test/financial_report_test.dart test/profile_export_action_test.dart` and `dart analyze lib test integration_test` pass.

## 5. Mobile Validation

- [x] 5.1 Build an Android APK and verify it installs on an emulator or device.
- [ ] 5.2 On mobile, verify both accounting buttons generate and save CSV/XLSX files for a selected kitty.
- [ ] 5.3 On mobile, verify member passbook sharing opens a share target and uses a `.pdf` filename.
- [ ] 5.4 Verify cancellation and failure states are visible and app lock behavior is unchanged.

## 6. Passbook Generation and Interaction Fix

- [x] 6.1 Update member passbook report normalization to sort a mutable copy of payment lists and verify members with dues and no payments generate a passbook through `flutter test test/financial_report_test.dart`.
- [x] 6.2 Add a regression test with a due and zero payments and verify passbook generation succeeds and reports no-payment information.
- [x] 6.3 Make each member row in the member passbooks page invoke the same share action as the trailing icon and verify row and icon taps trigger sharing once.
- [x] 6.4 Run targeted passbook widget/service tests and static analysis and verify the mobile passbook flow passes without the unmodifiable-list error.
