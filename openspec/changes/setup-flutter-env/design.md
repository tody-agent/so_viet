# Design: Setup Flutter Environment, Build, Deploy, and Test

This initiative defines the environment setup, local development configurations, building, deployment pipeline, and testing strategy for the **Sớ Việt** Flutter application. It also integrates Flutter-specific helper skills to improve code productivity and quality.

## Context & Technical Approach

We want to build a stable developer workflow for a multi-platform Flutter application (`so_viet`).
Since `flutter` is currently not detected in the environment's `PATH`, we need to decide on the best approach for managing the SDK and setting up scripts/tools for the lifecycle stages (Code, Build, Deploy, Test).

### Options Considered

#### Option 1: Standard System Flutter SDK Installation (Recommended)
- **Description**: Download and install a system-wide or user-wide Flutter SDK (e.g., at `~/development/flutter`) and update path variables in `.zshrc` and project-local `.envrc`.
- **Pros**: Simple, standard Flutter workflow, matches typical developer configurations.
- **Cons**: Version mismatch if other projects use a different version.

#### Option 2: FVM (Flutter Version Manager)
- **Description**: Install `fvm` to manage project-local SDK versions. The project will specify Flutter version `3.16.0+` inside `.fvm/fvm_config.json`.
- **Pros**: Explicit version locking, clean isolation between multiple projects.
- **Cons**: Adds extra overhead/commands (`fvm flutter run` instead of `flutter run`), requires installing `fvm` first.

## User Review Required

> [!IMPORTANT]
> The shell environment does not currently have `flutter` or `dart` in its `PATH`.
> We need to locate your existing Flutter SDK or install one.

## Open Questions

> [!IMPORTANT]
> 1. **Flutter SDK Location**: Do you already have Flutter SDK downloaded on your machine? If yes, please provide its absolute path (e.g. `/Users/hailm/development/flutter`). If not, would you like me to install the latest stable version of Flutter using Homebrew or official download?
> 2. **Target Platforms**: Which platforms are you prioritizing for testing and local builds? (Android, iOS, macOS, Web)?
> 3. **Deployment Strategy**: Do you have existing distribution channels set up (e.g., Firebase App Distribution, Codemagic, GitHub Actions, TestFlight, Google Play Console), or should we focus on local build scripts (IPA/APK generation) for now?

## Proposed Changes

### Configuration Files

#### [NEW] [env.sh](file:///Volumes/Data/Builder/So_Viet/scripts/env.sh)
A script to load environment variables, locate Flutter SDK, and export paths for CLI commands.

#### [NEW] [build.sh](file:///Volumes/Data/Builder/So_Viet/scripts/build.sh)
Utility script for building APKs, IPAs, or Web bundles with appropriate flavor/mode configurations.

#### [NEW] [test.sh](file:///Volumes/Data/Builder/So_Viet/scripts/test.sh)
Automates unit and widget tests, generating coverage reports if requested.

#### [NEW] [README.md](file:///Volumes/Data/Builder/So_Viet/.agents/skills/README.md)
Document on how to combine the newly added Flutter skills (Widget previews, integration tests, responsiveness layout guides) for more productive pair-programming.

---

## Verification Plan

### Automated Tests
- Run `flutter test` via the setup script once paths are configured.
- Run `flutter doctor` to verify setup correctness.

### Manual Verification
- Execute `scripts/build.sh web` to check if a release build succeeds.
