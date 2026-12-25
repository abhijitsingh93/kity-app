## 1. Repository Number Lookup

- [x] 1.1 Add `EnrollmentRepository.getNextSlotNumber` to return the smallest positive slot number unused by the selected kitty; verify it with repository tests for empty, sequential, and gapped slot sets.
- [x] 1.2 Add repository validation coverage that generated numbers remain positive and do not bypass the existing kitty-and-slot uniqueness rule; verify with focused repository tests.

## 2. Enrollment Form Behavior

- [x] 2.1 Update the enrollment form to populate the slot/ticket field with the repository-generated number; verify the field is populated when the form opens.
- [x] 2.2 Disable the slot/ticket number field and remove manual input/validation behavior; verify widget tests cannot edit the field and the generated value is submitted.
- [x] 2.3 Recalculate the slot/ticket number when the selected kitty changes, including stale async-result protection; verify widget tests for switching between two kitties.
- [x] 2.4 Keep save disabled or the save path blocked while no valid generated number is available, and preserve existing save error handling; verify widget tests for unavailable or failed number lookup.

## 3. Verification

- [x] 3.1 Run the enrollment repository and form test files; verify all existing enrollment behavior and the new number-generation scenarios pass.
- [x] 3.2 Run the project test suite or the smallest applicable build/test command covering the changed Flutter code; verify no regressions are introduced.
- [x] 3.3 Run `openspec validate auto-populate-slot-ticket-number --strict`; verify the change is valid and all required artifacts are complete.
