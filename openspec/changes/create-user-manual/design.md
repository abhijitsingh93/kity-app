## Context

The repository has feature specifications and implemented workflows, but no repository user manual. Existing screenshots are limited to launcher and platform icons, so a future implementation must capture real device/app screens and place them beside Markdown instructions.

## Goals / Non-Goals

**Goals:**

- Create one primary offline-readable Markdown guide.
- Capture representative real screenshots for major workflows.
- Match every documented step to existing app labels and behavior.
- Use consistent file names and relative links.
- Make troubleshooting and backup/security boundaries understandable.

**Non-Goals:**

- No application UI or business-rule changes.
- No PDF generation or website generation.
- No inventing setup data or exposing real organizer records in screenshots.
- No replacement of API or developer documentation.

## Decisions

### Use one Markdown document

The manual SHALL live at `docs/user-manual.md`. It SHALL contain the table of contents, installation/setup, core navigation, feature workflows, reports/exports, security/backup, troubleshooting, and a glossary.

Alternative considered: split pages by feature. Rejected for this change because the request explicitly requires one document and a split structure would duplicate navigation and maintenance.

### Store screenshots as dedicated image files

Screenshots SHALL live under `docs/screenshots/`, using descriptive kebab-case names such as `01-dashboard.png`, `02-create-kitty.png`, and `07-record-payment.png`.

Alternative considered: embedding screenshots in Markdown or adding binary data to source. Rejected because separate files are easier to replace and review.

### Capture from isolated test data

Screenshot capture SHALL use a clean test database or controlled fixture data containing synthetic names and no real organizer or member information.

Alternative considered: screenshots from the user's live data. Rejected for privacy and reproducibility.

### Use stable, accessible captions

Every screenshot SHALL have an adjacent descriptive sentence and concise alt text. Captions SHALL identify the active screen and the next action rather than only naming the image.

Alternative considered: uncaptioned images. Rejected because the manual must remain understandable when images are unavailable or opened by accessibility tools.

## Risks / Trade-offs

- **Screenshots can become outdated** → Retain descriptive filenames and include a screenshot review in release validation.
- **Test fixtures may not match every mode** → Capture setup for Lucky Draw, Auction, Retail/Gold, members, ledger, exports, and security where applicable.
- **Capturing every screen is time-consuming** → Prioritize one overview and one or two screenshots per major workflow, not every validation state.
- **Phone text and image size vary** → Use a readable capture size and avoid embedding screenshots at fixed pixel widths.
- **Privacy data may appear** → Use synthetic names and explicitly review captures before committing.

## Migration Plan

1. Start from the existing app behavior and feature specifications.
2. Prepare isolated screenshot fixtures.
3. Launch the app and capture each major workflow.
4. Add `docs/user-manual.md` with relative screenshot links.
5. Review the manual against labels and workflows.
6. Verify all relative links and remove or recapture misleading images.

## Open Questions

None. Screenshot capture will use synthetic fixtures and a running app instance.
