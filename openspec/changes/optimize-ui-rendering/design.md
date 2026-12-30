## Context

The app uses StatefulWidget with direct repositories and FutureBuilder. The main navigation shell recreates `_selectedPage()` during layout rebuilds, several `FutureBuilder`s invoke their loader from `build`, and kitty/member search filters and sorts synchronously on every text change. The random-draw dialog currently calls `setState` every 90 ms on the entire dialog state.

The existing dashboard has a measured 30-kitty baseline near 20 ms, so this design does not change or add speculative database caching. It targets presentation-triggered work and retains repository contracts.

## Goals / Non-Goals

**Goals:**

- Prevent rebuild-driven future recreation in detail, audit, enrollment-preview, and overview-section widgets.
- Preserve primary navigation page state across tab switches and width-layout changes.
- Debounce only local search presentation work.
- Reduce repeated rebuild scope for the random-draw candidate animation.
- Keep async lifecycle guards and existing errors/cancellation behavior intact.

**Non-Goals:**

- No database schema, query, index, migration, or repository API changes.
- No changes to penalty, payment, payout, draw, export, or currency behavior.
- No global state-management package or declarative routing migration.
- No speculative dashboard repository rewrite.
- No removal of existing loading or empty states.

## Decisions

### Cache futures in State

Presentation widgets that load a future SHALL store that future in `State` and replace it only in `initState`, `didUpdateWidget` for a changed input or reload token, or an explicit refresh/reload method.

This is preferable to rebuilding after every parent frame because Flutter can pass the same future object to `FutureBuilder` consistently. Repeated repository calls will be eliminated without introducing stale state beyond the widget's explicit invalidation events.

Alternatives considered:

- Add a global cache or provider: rejected because it would broaden state ownership and require invalidation across unrelated workflows.
- Leave futures in `build`: rejected because it recreates work for ordinary rebuilds.

### Retain primary page state

The navigation shell SHALL keep one widget instance per primary destination while changing tabs. An `IndexedStack`-style presentation or equivalent retained-page mechanism may be used, but only presentation state will be retained.

Data invalidation remains explicit after saves, deletes, refreshes, or workflow return values. Returning to a tab SHALL therefore be immediate and SHALL not force an implicit database reload.

Alternatives considered:

- Preload all repositories up front: rejected because it increases startup and tab-switch work.
- Keep a map of snapshot data only: rejected because it can lose filters, scroll position, and current form state.

### Batch local search input

Kitty and member `onChanged` handlers SHALL update search text in a short timer and apply the final filter/sort once. Status, sort, and clear actions SHALL continue to update immediately because they represent explicit filter choices.

The debounce SHALL be 200 ms for text input and SHALL be canceled on disposal. It SHALL preserve current filtering semantics and case-insensitive matching.

Alternatives considered:

- Database-backed search: rejected as unnecessary for the existing in-memory list model and potentially inconsistent with current sorting.
- Filter synchronously on every keystroke: rejected as repeated presentation work for rapid text input.

### Isolate high-frequency draw presentation

The random-draw candidate timer SHALL rebuild a small candidate text/widget rather than the full dialog `State`. The animation controller and result/error logic SHALL remain owned by the dialog, and candidate index changes SHALL not call repository or database APIs.

Alternatives considered:

- Remove the animated candidate display: rejected because it is an existing user experience.
- Keep the full-dialog `setState`: rejected because it rebuilds controls and text unrelated to the candidate highlight.

## Risks / Trade-offs

- **Cached futures can become stale after external database changes** → Reuse existing reload tokens and invalidation paths; all known save/delete/return workflows already trigger reload or navigation.
- **Retained tab pages can retain stale data after a navigation callback** → Keep explicit invalidation after mutations and refresh actions; do not add implicit polling.
- **A debounce may briefly delay the search result** → Use a 200 ms delay and cancel correctly on disposal; final text is applied once.
- **Removing repeated rebuild scope may introduce state synchronization bugs** → Add widget tests that count loader calls and verify existing search, refresh, and navigation behavior.
- **Width-layout rebuilding may reconstruct navigation wrappers** → Retain the selected destination and page state independently of navigation decoration.

## Migration Plan

1. Add focused widget/repository test doubles that detect duplicate or build-time loads.
2. Introduce cached future fields and explicit invalidation in affected screens.
3. Retain primary tab state in the shell.
4. Add debounced local search and cancel timers on disposal.
5. Extract the draw candidate as a small widget with periodic state.
6. Run targeted widget tests, static analysis, and the complete Flutter test suite.
7. Roll back presentation changes screen-by-screen if regression tests fail; no database rollback is needed.

## Open Questions

None. The 200 ms search debounce and explicit invalidation approach preserve existing behavior and can be measured during implementation.
