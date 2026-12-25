## Why

The app already provides the core kitty, member, payment, draw, auction, payout, and ledger workflows, but the organizer must infer the next useful action from separate screens. A guided dashboard and contextual actions would reduce navigation, expose overdue work sooner, and help first-time users understand what remains to be configured.

## What Changes

- Add an at-a-glance setup checklist for a new organizer.
- Make dashboard metrics actionable by navigating to the relevant filtered workflow.
- Add a recommended next action to each relevant kitty workflow.
- Make overdue dues and upcoming cycles more directly accessible from their source cards.
- Keep existing data, navigation, and offline behavior unchanged.

## Capabilities

### New Capabilities

- `end-user-guidance`: Guides organizers through setup progress and provides contextual next actions across dashboard and kitty workflows.

### Modified Capabilities

- None.

## Impact

- Affected UI: dashboard, kitty detail, member enrollment entry points, ledger filters, and action buttons.
- Affected data reads: dashboard snapshot aggregation and existing kitty, cycle, enrollment, and due repositories.
- Affected tests: Dashboard navigation, setup progress, contextual kitty actions, overdue navigation, and empty-state behavior.
