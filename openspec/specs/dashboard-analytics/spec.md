# dashboard-analytics Specification

## Purpose

Defines a local dashboard that helps organizers assess kitty activity and collections.

## Requirements

### Requirement: Dashboard summarizes local kitty activity
The system SHALL show active kitties, monthly collection totals, overdue dues, and upcoming draw dates using local records.

#### Scenario: View the dashboard offline
- **WHEN** the organizer opens the dashboard without network access
- **THEN** the dashboard remains available and uses local records
