# Test Plan

Status: draft

## Scope and Risk

Deterministic mobile regression for Android Emulator and iOS Simulator. Risk
scores use impact × likelihood × change exposure. Critical and high risks cover
happy, negative, persistence, and recovery paths. Existing Flutter tests remain
the lower-layer gate; this plan adds user-visible Maestro evidence.

## Scenarios

| Requirement ID | Scenario ID | Case ID | Surface | Risk | Type | Preconditions | Parameters / Data | Steps | Expected Result | Tags |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| REQ-8FA5EA0C | SCN-75407B11 | CASE-A4DA63BF | Android+iOS | Critical (18) | Smoke | Clean app data | First launch | Launch and wait for a usable screen | Onboarding or main navigation is visible with no crash | @smoke @launch |
| REQ-8FA5EA0C | SCN-2132CB12 | CASE-CEB1BA33 | Android+iOS | High (12) | Negative | App launched | Invalid detail payload | Open an invalid detail route and use recovery action | Accessible error page appears and Home recovery works | @navigation @negative |
| REQ-A83486C2 | SCN-F86B3A1B | CASE-FEE3A8D1 | Android+iOS | High (12) | Persistence | App launched | Dark + English + restart | Change settings, terminate, relaunch | Theme/locale persist; UI labels update | @settings @restart |
| REQ-A83486C2 | SCN-F86B3A1B | CASE-3A361F57 | Android+iOS | Medium (9) | Equivalence | App launched | Light + Vietnamese | Select values and navigate main screens | Selected presentation is consistent | @settings |
| REQ-72E4C799 | SCN-35F75584 | CASE-1CDB6FB4 | Android+iOS | Critical (18) | Primary | Empty local DB | Valid customer and member | Create, save, reopen customer | Saved values appear in list/detail | @smoke @customer |
| REQ-72E4C799 | SCN-35F75584 | CASE-BF78415D | Android+iOS | High (12) | Negative | Empty local DB | Required values empty | Submit customer/member form | Validation is visible and no record is created | @customer @negative |
| REQ-FBD07236 | SCN-76AB23B6 | CASE-0B3D88AE | Android+iOS | High (12) | Permission | Contacts fixture available | Permission granted | Grant, select contact, import | Selected contact populates a valid editable record | @contacts @permission |
| REQ-FBD07236 | SCN-76AB23B6 | CASE-FE6BBBE5 | Android+iOS | High (12) | Negative | Permission reset | Permission denied | Deny contact permission | Guidance is visible; app remains usable; no record is created | @contacts @negative |
| REQ-DDE6BCBA | SCN-7F7EDF1B | CASE-FDC7B01C | Android+iOS | Critical (18) | Regression | One customer exists | Select then reload | Select customer in So form and trigger reload/revisit | Selection remains valid and screen does not crash | @smoke @so |
| REQ-A804E282 | SCN-5E5F803B | CASE-9F0471D2 | Android+iOS | Critical (27) | Offline/export | Customer selected; network disabled | Mixed Vietnamese/Han | Preview and export PDF | Preview/export succeeds with no replacement glyphs | @so @pdf @offline |
| REQ-5E321EE2 | SCN-25019901 | CASE-7B1FA0E6 | Android+iOS | High (12) | Boundary | App launched | Month/year/leap boundaries | Navigate boundary dates and open one detail | Solar/lunar labels remain consistent and detail matches selection | @calendar @boundary |
| REQ-F3511B9E | SCN-7533CC91 | CASE-0070EF7B | Android+iOS | High (12) | Primary | Prayer data available | Browse + search | Open list, search, select result | Selected prayer detail and content are visible | @smoke @prayer |
| REQ-26921A6A | SCN-DAF7BA2B | CASE-D280BCDF | Android+iOS | Critical (27) | State transition | Populated local DB | Backup/delete/restore | Back up, remove records, restore | Restored records equal the backup set | @backup @destructive |
| REQ-26921A6A | SCN-DAF7BA2B | CASE-E7C5A16A | Android+iOS | Critical (18) | Negative | Populated local DB | Corrupt backup | Attempt restore | Restore is rejected and current data remains intact | @backup @negative |
| REQ-2CE63DA5 | SCN-EE56C782 | CASE-DAEB57FC | Android+iOS | High (12) | Recovery | App launched | Network unavailable | Trigger a connectivity-dependent action | Actionable status appears and navigation remains usable | @offline @recovery |

## Coverage Notes

- Smoke: launch, customer creation, So selection stability, prayer detail.
- Destructive data: reset fixtures before each case; backup cases use isolated
  fixture data and verify post-state.
- Platform differences: one portable flow per CASE; branch only for native
  permission/file-picker behavior and keep the same expected result.
- Each planned flow path is `tests/qa/mobile/<case-id-lowercase>.yaml`.
- Confirmation: rerun a failed case twice in isolation before product-defect
  classification.

## Exclusions and Open Questions

- Physical iPhone/OpenPhone, device farms, web/API automation, performance,
  accessibility audits beyond stable visible selectors, and visual pixel
  comparison are excluded from this release.
- Native file picker controls must not use unrecorded coordinates.
- Exact customer-field maximum lengths are delegated to existing unit/widget
  coverage until Product documents those limits.
