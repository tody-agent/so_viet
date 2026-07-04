---
id: SYSTEM-CONFIGURATION
kind: configuration
status: observed
updated_at: 2026-07-03T19:30:00+00:00
---

# System Configuration

Record parameter names, defaults, validation rules, feature flags, and
environment-variable names. Never record secret values.

## Runtime Parameters

- Android application ID: `com.example.so_viet`.
- iOS bundle ID: `com.example.soViet`.
- QA device selectors are supplied through `QA_ANDROID_DEVICE` and
  `QA_IOS_DEVICE`.

## Environment Variables

- `GH_TOKEN` is used only for optional GitHub issue synchronization.
- `APP_ID` is passed to each Maestro flow at runtime.

## Feature Flags

Mobile QA is enabled for Android and iOS. OpenPhone is disabled.

## Validation and Defaults

The deterministic runner is Maestro. Confirmation count is two isolated reruns.
The default smoke tag is `@smoke`.

## Evidence

| Source | Locator | SHA-256 | Evidence kind |
| --- | --- | --- | --- |
| qa/config.json | mobile, provider, test | bd419cbc09abb8a4346e812c65cbe12ac167a3eb679c980f00936b816175299b | observed-configuration |
