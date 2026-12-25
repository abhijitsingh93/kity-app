## Context

The dashboard and kitty detail pages already load most of the local data needed for setup and next-action guidance. The app is offline-first and uses Flutter navigation with bottom destinations, repository queries, and existing detail pages.

See `proposal.md` for motivation and `specs/end-user-guidance/spec.md` for observable behavior.

## Goals / Non-Goals

**Goals:**
- Explain setup progress from existing local records.
- Make summary cards lead to relevant workflows.
- Recommend a single, contextual next action for each active kitty.
- Preserve existing offline and repository behavior.

**Non-Goals:**
- Replacing the bottom navigation or redesigning all screens.
- Adding remote sync or accounts.
- Introducing a separate onboarding persistence model.
- Automatically performing kitty, payment, draw, auction, or payout transactions.

## Decisions

- **Derive guidance from current records rather than storing onboarding state.**
  Setup progress will be calculated by existing kitty, member, slot, payment, and cycle repositories. This prevents stale onboarding flags and keeps guidance synchronized with local data.
  Alternative: store checklist completion fields; rejected because record deletion or editing could leave flags inaccurate.

- **Use existing repositories as data sources.**
  Dashboard guidance will reuse the dashboard snapshot and targeted repository lookups. Kitty detail will combine its existing member, due, and cycle queries with a small presentation-level next-action selector.
  Alternative: add a new aggregate repository for every card; rejected because the change does not need a parallel data model.

- **Use navigation parameters for relevant context.**
  Dashboard active-kitty, overdue, and upcoming-cycle actions will open existing views and pass a fixed kitty, status, or cycle context where supported.
  Alternative: add new standalone guidance pages; rejected because it duplicates existing workflows.

- **Recommend only one next action.**
  A prioritization rule will prefer setup gaps, then overdue work, then upcoming cycle activity. At most one primary action will be emphasized, while existing secondary actions remain available.
  Alternative: show every available action; rejected because the dashboard should reduce ambiguity rather than add more choices.

- **Make guidance tolerant of partial or loading data.**
  While setup or detail data loads, the UI will show normal loading or empty states. Guidance will disappear rather than assume setup is complete when repository data is unavailable.

## Risks / Trade-offs

- **Incomplete data may produce an incorrect recommendation** → Require the necessary records to load successfully before deriving the primary action.
- **Guidance may become stale after a save** → Reload affected repositories after successful returns from existing form or action pages.
- **Too much priority logic may confuse users** → Keep setup, overdue, and cycle rules simple and testable.
- **Adding navigation to dashboard cards may change discoverability** → Preserve visible metric content and add tap affordances only.

## Migration Plan

No data migration is required. The change adds derived UI state only. Rollback removes guidance cards and navigation actions while preserving existing screens and data.
