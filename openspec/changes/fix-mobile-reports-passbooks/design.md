## Context

The report data services and PDF/workbook generators already pass unit tests. The visible mobile failure is concentrated in the settings and passbook UI, where async outcomes are not consistently guarded or surfaced. Accounting currently exports the first kitty instead of offering a selection, and passbook sharing sends `XFile.fromData` without a native filename override.

## Goals / Non-Goals

**Goals:**
- Let the organizer choose an existing kitty before CSV or workbook export.
- Prevent duplicate submissions and present loading, success, cancellation, and failure outcomes on mobile.
- Make passbook PDF sharing report generation/share progress and native share availability.
- Preserve lifecycle safety and existing report contents.

**Non-Goals:**
- App lock setup, PIN verification, biometric behavior, or unlock UI.
- Database schema changes or changes to the reconciliation formulas.
- Adding report formats beyond CSV, Excel, and PDF.
- Automatic saving or background report generation.

## Decisions

### Accounting export uses an explicit kitty selection

The settings page will load kitties, present a selection dialog when multiple kitties exist, and cancel cleanly when none or no selection exists. The selected kitty ID will be passed to the existing accounting export service instead of silently using the first kitty.

Alternatives considered:
- Keep the first-kitty shortcut: rejected because it contradicts the existing requirement to export a selected kitty.
- Add a persistent settings dropdown: rejected as a larger UX change because the export action itself is infrequent and should expose selection at action time.

### Export actions use a single busy state and mounted guards

Each CSV/workbook action will track an explicit busy state, ignore repeated presses while busy, wrap database/report/save operations in one error boundary, and check the widget lifecycle after every await. The existing success/cancel/failure distinction will remain explicit.

Alternatives considered:
- Generate first and then save in separate async boundaries: rejected because it makes loading and error ownership harder to trace.
- Open a generic progress dialog: rejected because a button-level busy state is sufficient and less disruptive.

### Passbook sharing uses a native filename override

The passbook page will add a loading state and catch generation/share exceptions. `DeviceShareGateway` will pass `fileNameOverrides` alongside `SharePlus` file sharing so native Android sharing uses the sanitized passbook PDF name. The snackbar will distinguish unavailable targets, successful share-flow opening, and failure.

Alternatives considered:
- Replace `XFile.fromData` with a temporary file path: possible but introduces cache and cleanup complexity that is not required by the current plugin behavior.
- Return an inferred result as success: rejected because native sharing APIs may not prove recipient receipt.

### Member passbook row and no-payment report normalization

The member passbook page will make the entire `ListTile` invoke the existing share action, with the trailing share icon as the explicit affordance. A single `_sharing` state and the existing lifecycle guards remain in force so repeated row/icon taps do not start duplicate generation or share operations.

The report normalizer will sort a mutable copy of a member's payment list instead of sorting the fallback or query-backed list in place. The no-payment fallback remains an empty list, but passbook generation must treat it as valid immutable input and produce a passbook with "No payments recorded" for the affected dues.

Alternatives considered:
- Sort during database query assembly: rejected because report normalization is also used by kitty and member report paths and should own stable ordering.
- Ignore payment sorting: rejected because passbook users need chronological payment details.
- Make every report list mutable in the data layer: rejected as unnecessary broader data-model mutation.

### Platform behavior remains behind existing gateways

The Flutter UI will continue to call `DeviceFileGateway` and `DeviceShareGateway`, keeping file-picker and share plugin details outside feature widgets. Test seams for save/share outcomes may remain injectable for widget tests.

## Risks / Trade-offs

- **Some Android devices expose no share target** -> Report `No share target available` from the share result and retain the passbook page usable.
- **A save destination dialog can outlive navigation** -> Check `mounted` before every state update and do not mutate database state.
- **Platform save APIs differ across Android versions** -> Keep MIME types and sanitized filenames explicit and verify on a physical device/emulator.
- **Member passbooks can be large** -> Preserve in-memory PDF generation and show progress; investigate streaming only if real-device measurements show a bottleneck.

## Migration Plan

No data migration is required. The change can be deployed as a normal app update. Rollback is a prior app build; no persisted format or database state is introduced.
