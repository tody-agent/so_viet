# Normalized Requirement Sources

## Source: mobile-regression-requirements.md

# So Viet Mobile Regression Requirements

## Product and platforms

So Viet is a Flutter mobile application. Deterministic regression must target
Android Emulator and iOS Simulator. Physical-iPhone observations are excluded
from defect authority.

## Required behavior

- REQ-8FA5EA0C: The application launches without an uncaught exception and
  reaches onboarding or the main navigation. Invalid detail-route data must
  show a recoverable error page.
- REQ-A83486C2: Users can change theme and UI language. The selected values
  persist after an application restart. Spiritual content remains Vietnamese
  or Sino-Vietnamese when it has no approved English translation.
- REQ-72E4C799: Users can create a customer and household members, view the
  saved data, and receive validation for missing required values.
- REQ-DDE6BCBA: A saved customer can be selected while creating a So document.
  The selection survives a provider/database reload and a preview/PDF can be
  produced.
- REQ-5E321EE2: Lunar calendar screens display stable solar/lunar boundaries,
  including leap-month data, and open the selected day's details.
- REQ-F3511B9E: Users can browse, search, and open prayer details.
- REQ-A804E282: Mixed Vietnamese and Han characters render without replacement
  boxes in preview/PDF while the device is offline; bundled fonts are used.
- REQ-26921A6A: A backup/restore round trip preserves application data. Invalid
  or corrupt backups are rejected without damaging current data.
- REQ-FBD07236: Contact import handles granted and denied permissions without
  crashing or silently creating invalid customer data.
- REQ-2CE63DA5: Offline and device-permission failures produce actionable,
  accessibility-visible feedback and leave the application usable.

## Automation controls

- One deterministic Maestro YAML flow maps to one CASE ID.
- Use accessibility ID, visible text, or relational selectors; coordinates
  require recorded evidence.
- Do not use fixed sleeps or suite-wide retry wrappers.
- A product defect requires the same normalized signature in the initial run
  and two isolated confirmation runs.
- Pull requests run Flutter unit/widget tests and mobile smoke checks. Main and
  nightly workflows run the full Android and iOS regression and retain
  evidence on failure.

## Sources

- `openspec/changes/testing_strategy/proposal.md`
- `openspec/changes/backup_restore/proposal.md`
- `openspec/changes/contact_selector/proposal.md`
- `openspec/changes/dark_mode/proposal.md`
- `openspec/changes/localization_refactoring/proposal.md`
- `openspec/changes/lunar-calendar-enhancements/proposal.md`
- `openspec/changes/fix-font-rendering/proposal.md`
- Existing Flutter integration tests under `integration_test/`
