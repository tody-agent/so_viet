# Test Intent

## Product and Environment

So Viet is a local-first Flutter application tested on Android Emulator and
iOS Simulator. The first automation release uses Maestro for deterministic
mobile UI evidence and keeps existing Flutter unit, widget, and integration
tests as lower-layer coverage. OpenPhone and physical devices are excluded.

## User Roles

- Application user managing devotees/customers and household members.
- Application user preparing So documents and reading prayers.
- No authenticated, administrative, tenant, billing, or API roles exist in
  the supplied requirements.

## User Flows

1. Launch, complete or bypass onboarding, and navigate between main surfaces.
2. Change theme/language and verify persistence.
3. Create a customer and household member; validate incomplete forms.
4. Import a contact through granted/denied permission paths.
5. Select a customer, create a So document, preview it, and generate PDF.
6. Browse lunar dates and inspect a selected day.
7. Browse/search prayers and open a detail.
8. Back up populated local data and restore it safely.

## Acceptance Criteria

- REQ-8FA5EA0C: Launch has no uncaught exception and reaches onboarding or main
  navigation; invalid route state renders a recoverable error page.
- REQ-A83486C2: Theme and locale selection remain after restart; approved UI
  labels change locale while traditional content remains untranslated.
- REQ-72E4C799: Valid customer/member data is persisted and displayed; missing
  required values do not create a record.
- REQ-DDE6BCBA: Customer selection remains valid after data reload and produces
  a preview/PDF.
- REQ-5E321EE2: Selected solar/lunar dates and leap-month boundaries render
  consistently and open the corresponding details.
- REQ-F3511B9E: Prayer browse/search opens the chosen detail.
- REQ-A804E282: Offline mixed Vietnamese/Han output uses bundled fonts and has
  no replacement glyphs.
- REQ-26921A6A: Restore reproduces backed-up data; corrupt input is rejected
  without mutating current data.
- REQ-FBD07236: Granted contact access imports selected data; denied access
  shows guidance and creates no invalid record.
- REQ-2CE63DA5: Offline/permission errors are visible, actionable, and do not
  leave the application unusable.

## API Contracts

No remote API contract is in scope. Data persistence is local SQLite and
preferences; exported PDF and backup files are user-visible boundaries.

## Edge and Failure Cases

- Clean install versus persisted onboarding/settings state.
- Invalid typed route payload.
- Empty and populated local database.
- Provider reload with newly materialized object instances.
- Missing required customer/member values.
- Granted and denied contact permission.
- Offline PDF generation with mixed Vietnamese/Han text.
- Lunar month/year and leap-month boundaries.
- Corrupt backup input and restore failure.
- Lost connectivity during a user action.

## Open Questions for Product

- Exact field-length limits are not specified; deterministic mobile automation
  will cover empty and representative valid values, while widget/unit tests
  remain responsible for any documented numeric boundaries.
- The exact backup file picker UX differs by platform; flows must assert the
  user-visible outcome rather than native picker coordinates.
- No critical expected behavior is blocked: the above questions affect test
  detail, not the expected business outcomes.
