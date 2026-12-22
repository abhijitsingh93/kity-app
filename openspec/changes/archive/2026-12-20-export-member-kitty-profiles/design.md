## Context

See `proposal.md` for motivation and `specs/backup-accounting-export/spec.md` for the export contract. Existing code already has a CSV/XLSX accounting exporter, a PDF member passbook generator, a shared PDF/workbook factory, and a file picker. Member records contain contact and private profile fields; kitty records contain schedule and mode-specific settings. Existing financial exports remain separate.

## Goals / Non-Goals

**Goals:**
- Produce readable PDF and XLSX documents for a selected profile or a bulk directory.
- Keep profile data distinct from transaction accounting and passbook history.
- Make sensitive member data export an explicit, user-initiated file operation.

**Non-Goals:**
- Change existing accounting or passbook calculations and contents.
- Add automatic sharing, cloud storage, or a backend.
- Encrypt the generated profile documents; encryption remains the responsibility of the separate backup workflow.

## Decisions

1. **Keep profile generation separate from transaction exporters.** Add a profile export service rather than extending the accounting snapshot or passbook calculations. The source fields differ and a separate service avoids changing financial report behavior or mixing private profile data into accounting output.

2. **Support single-record and bulk exports from matching UI entry points.** Add per-record export actions to member and kitty lists/details, and bulk export actions in Privacy and data settings. Single exports contain one profile; bulk PDFs are multi-page and bulk workbooks organize member and kitty data into clearly named sheets/sections. Use the same format choices for both record types.

3. **Use labels and display formatting, not storage representations.** Render profile fields with readable labels, Indian currency formatting, localized dates, and clear record boundaries. Include all stored member fields in member exports. For kitty exports include configuration, associated member names with slot/share details, and cycle number/due date; include only names and enrollment details for roster members, not their private contact/notes fields. Omit internal IDs and transaction history.

4. **Save through the explicit device file picker.** Use PDF/XLSX MIME types and meaningful sanitized filenames. Report save, cancellation, and generation errors through the existing settings/list UI; do not silently substitute another format or destination.

5. **Reuse existing PDF/XLSX dependencies and local queries.** Build PDFs with the current document factory and Excel workbooks with the existing package. Read members, kitties, associations, and cycles from local repositories/database; no migration or network access is needed.

## Risks / Trade-offs

- **Bulk exports contain sensitive member fields** → Require an explicit user export action and destination selection; disclose the included fields in the UI.
- **Names or notes may be long or contain punctuation** → Wrap and paginate PDF content, preserve text as cell values in XLSX, and sanitize only filenames.
- **Bulk data may be empty** → Report that there is no data to export rather than saving a success-shaped empty file.
- **Large profile sets may produce long reports** → Use multi-page PDF layout and workbook sheets; avoid loading transaction histories into profile exports.

## Migration Plan

No schema migration is required. Existing CSV, accounting workbook, and passbook exports remain available and unchanged. If profile export generation is removed or fails, existing records remain untouched.
