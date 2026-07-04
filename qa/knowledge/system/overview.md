---
id: SYSTEM-OVERVIEW
kind: system
status: observed
updated_at: 2026-07-03T19:30:00+00:00
---

# System Overview

## Architecture

Flutter application using Provider for state, GoRouter for typed navigation
payloads, SQLite for local records, and SharedPreferences for settings.

## Entry Points

The root route starts at Splash. Public application routes include onboarding,
main navigation, settings, prayer/ritual details, So preview, and customer
detail/edit screens.

## Business Domains and Flows

Customer and household management, So creation/preview/PDF, lunar calendar,
prayer/ritual browsing, settings/localization, backup/restore, and contacts.

## Roles and Permissions

The inspected code exposes one local application-user role. Contacts and local
file operations depend on device permissions rather than product roles.

## Dependencies and Integrations

Device contacts, text-to-speech, local files/share sheet, SQLite, preferences,
bundled fonts, and connectivity state.

## Evidence

| Source | Locator | SHA-256 | Evidence kind |
| --- | --- | --- | --- |
| lib/core/navigation/app_router.dart | appRouter | 89ace26d3cc267670c8bf9fc3739824b8fede27e62cc2d894a31d18e4695459d | observed-source |
| integration_test/app_smoke_test.dart | App Smoke Test | 081c5089c38cb32f8b9b4abb8d8cc74c91585ee14f8b2a64e26afb2174c09f6c | observed-test |
| integration_test/so_create_flow_test.dart | SoCreateScreen Dropdown Integration Test | c38e81d63fd3c15c648421d3784f2d0f28a5e2b0eeba72b00578f61f47607f08 | observed-test |
