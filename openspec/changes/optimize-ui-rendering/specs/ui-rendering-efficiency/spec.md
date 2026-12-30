## Purpose

Keeps local Flutter screens responsive by preventing redundant reloads, rebuild work, and temporary input processing without changing the displayed data or workflows.

## ADDED Requirements

### Requirement: Build cycles must not restart screen loads
The system SHALL reuse a pending or completed load result while a screen remains in the same state and SHALL issue a replacement load only for an explicit reload or relevant data change.

#### Scenario: A detail screen rebuilds while data is unchanged
- **WHEN** the organizer causes an unrelated widget rebuild on a detail screen
- **THEN** the detail SHALL reuse the existing load result instead of starting the same repository work again

#### Scenario: An organizer explicitly refreshes the screen
- **WHEN** the organizer selects the existing refresh action or a workflow saves relevant data
- **THEN** the screen SHALL start one replacement load and SHALL show the refreshed result

### Requirement: Primary navigation must retain page state
The system SHALL preserve primary navigation selection and retain the state of visited primary pages while switching between them.

#### Scenario: Organizer switches primary tabs
- **WHEN** the organizer leaves and later returns to a primary page
- **THEN** the page SHALL retain existing scroll position, filters, search text, and loaded data until that page is invalidated

#### Scenario: Navigation layout changes between narrow and wide windows
- **WHEN** the app changes navigation structure because the available width changes
- **THEN** the selected primary page SHALL remain selected and SHALL not reload merely because the navigation presentation changed

### Requirement: Local search results must update without per-keystroke churn
The system SHALL process local kitty and member search input in bounded batches and SHALL keep the final filtered and sorted result accurate.

#### Scenario: Organizer types a search value quickly
- **WHEN** search text changes multiple times within a short editing interval
- **THEN** the screen SHALL apply only the final stable search value for a render pass and SHALL preserve the existing sort and filter choices

#### Scenario: Organizer pauses or clears search
- **WHEN** the search input is stable or cleared
- **THEN** the screen SHALL update the visible list to the matching records or full list without changing data or repository contents

### Requirement: High-frequency visual effects must not rebuild unrelated UI
The system SHALL isolate repetitive visual-only updates used by the random-draw dialog from dialog controls and repository operations.

#### Scenario: Draw candidate animation advances
- **WHEN** the candidate highlight advances on a timed interval
- **THEN** only the animated candidate presentation SHALL rebuild and unrelated dialog controls SHALL remain unchanged

#### Scenario: Draw result completes or fails
- **WHEN** winner selection succeeds or reports an existing state or argument error
- **THEN** the dialog SHALL retain the current success, cancellation, and error behavior
