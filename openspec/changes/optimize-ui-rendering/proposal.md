## Why

Some Flutter screens reissue database or derived-state work during ordinary widget rebuilds, and navigation recreates list/detail pages instead of retaining state across tab switches. These patterns make the interface less responsive as the local dataset grows, even though the existing dashboard baseline is already fast.

## What Changes

- Cache build-sensitive futures so they are replaced only after an explicit reload or relevant state change.
- Preserve primary navigation tab state and loaded page state across tab switches.
- Reduce repeated in-memory search and sort work with a short input debounce and stable filter results.
- Isolate the random-draw animation from unrelated dialog content.
- Keep existing repository contracts, database schema, financial calculations, routing, and user-facing workflows unchanged.
- Add regression coverage for duplicate future execution, tab restoration, search behavior, and draw-animation rebuild isolation.

## Capabilities

### New Capabilities
- `ui-rendering-efficiency`: Requirements for avoiding redundant UI-triggered work while preserving responsive and accurate screens.

### Modified Capabilities
- None.

## Impact

- Affected presentation code: main navigation shell, kitty/member/ledger list screens, kitty detail sections, audit and enrollment previews, and the random-draw dialog.
- Affected state ownership: page and section `State` objects will retain futures and cached derived lists.
- No dependency, database, repository, API, route, or financial-calculation changes are planned.
- Validation: existing widget tests plus focused rebuild/load and large-list regression tests.
