## Purpose

Defines a local dashboard that helps organizers quickly assess kitty activity, collections, overdue dues, and upcoming draws.

## ADDED Requirements

### Requirement: Dashboard summarizes local kitty activity
The system SHALL show the number of active kitties, total monthly collection target and collected amount, overdue alerts, and upcoming draw dates using locally recorded data.

#### Scenario: View dashboard with active kitties
- **WHEN** the organizer opens the dashboard
- **THEN** the system displays current counts, target and collected totals, overdue information, and upcoming draw dates based on local records

#### Scenario: No overdue dues exist
- **WHEN** all recorded dues are current or paid
- **THEN** the dashboard shows that there are no overdue dues rather than presenting a stale alert

#### Scenario: App is offline
- **WHEN** the organizer opens the dashboard without network access
- **THEN** the dashboard remains available from local records and does not require a server response
