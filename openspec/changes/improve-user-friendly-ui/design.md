## Context

The app uses a feature-oriented Flutter structure with a bottom-navigation shell, repository-backed local data, `StatefulWidget` state, and direct `MaterialPageRoute` navigation. Existing kitty/member lists rely heavily on popup actions, the kitty form is a long flat scroll, ledger cards mix several kinds of information, and settings expose many actions in one list.

The change is cross-cutting but does not require a new state-management or database architecture.

## Goals / Non-Goals

**Goals:**

- Make next actions discoverable from the dashboard, detail views, lists, and ledger.
- Reduce form and settings cognitive load through grouping and clear hierarchy.
- Improve search and filtering for large local lists.
- Preserve behavior across narrow phones and wide windows.
- Preserve accessibility and existing local/offline workflows.

**Non-Goals:**

- Data-model, repository, or database changes.
- Financial calculation or export behavior changes.
- A declarative router or global state-management migration.
- A full visual redesign.
- Remote synchronization or account features.

## Decisions

### 1. Use explicit presentation widgets, not a new state framework

Keep repositories and `setState` ownership unchanged. Extract reusable stateless widgets for record cards, section headers, empty states, next-action panels, filter bars, and action buttons.

Alternatives considered:

- Add ViewModels to every feature: rejected because it would be broad and unrelated to the confirmed UX issue.
- Use inherited/repository providers: deferred until dependency management becomes a blocker.

### 2. Make card tap represent the primary workflow

Kitty cards should open the main kitty workflow or details; member cards should open member activity or details. Keep edit/export/history/delete as secondary or clearly separated actions rather than equivalent popup entries.

Alternatives considered:

- Replace popup menus entirely in every list: rejected because some advanced actions have no stable dedicated screen.
- Leave primary actions unchanged: rejected because discovery is the confirmed problem.

### 3. Group forms instead of rewriting them

Organize the kitty form into fixed sections, such as Basics, Schedule, Fees, and Mode Settings. Use expansion sections for advanced settings or a stepper only if tests show it improves completion without hiding validation.

Alternatives considered:

- Wizard-style mandatory steps: deferred because it may add navigation and validation complexity.
- Separate pages per setting group: rejected unless a screen becomes too dense to maintain.

### 4. Improve ledger hierarchy before adding new data

The ledger should emphasize outstanding amount, status, member/kitty context, and payment action. Filters should show status counts and include a clear reset action.

Alternatives considered:

- Replace cards with a dense table: rejected for small phones.
- Add dashboard-only ledger shortcuts: useful but secondary to scanability.

### 5. Use constraints and breakpoints for responsive layout

Use `LayoutBuilder` or `MediaQuery.sizeOf` to switch navigation and content structure based on available width. Preserve bottom navigation on phone widths and use navigation rail/sidebar on wider widths. Constrain forms and text blocks to readable maximum widths.

Alternatives considered:

- Orientation-based layout switching: rejected because available window width is more accurate.
- Separate tablet-only route architecture: rejected as a large navigation rewrite.

### 6. Implement search locally and synchronously

Filter already loaded kitty/member lists in memory for simple name/phone search. Add sorting controls without modifying repository records. Only move filtering to SQLite queries if list size evidence shows that in-memory filtering is inadequate.

Alternatives considered:

- Add database-backed search immediately: rejected as unnecessary for the current local list size.
- Add a package/state dependency for search: rejected until a concrete need appears.

## Risks / Trade-offs

- **Visible actions may expose too many choices** → Keep only one primary action plus a secondary menu.
- **Grouping could hide validation errors** → Use section summaries and scroll/focus behavior that reveals invalid fields.
- **Responsive navigation could change navigation state** → Preserve the selected destination and test both narrow and wide widths.
- **Search can feel slow on very large lists** → Start with in-memory filtering and add measurements if list size grows.
- **Widget extraction can alter constraints** → Extract small stateless sections and verify existing layout/widget tests after each patch.
- **Text scaling can reveal overflow** → Test at enlarged text and constrained widths and replace fixed-height layouts.

## Migration Plan

1. Add widget/layout tests for primary actions and small/wide viewports.
2. Add reusable empty, recovery, next-action, and record-card widgets.
3. Improve kitty/member list action hierarchy and add local search/sorting.
4. Group kitty form sections and improve narrow enrollment layout.
5. Improve ledger and settings hierarchy.
6. Add wide-window navigation and constrained content.
7. Run formatting, static analysis, full tests, integration smoke tests where available, and release build.

Rollback is incremental: each UI area should remain independently reviewable so a failing layout patch can be reverted without rolling back unrelated behavior.

## Open Questions

No open questions are required. The exact breakpoint values and whether sections use expansion or step layout are implementation choices that preserve the stated behavior and can be resolved during application.
