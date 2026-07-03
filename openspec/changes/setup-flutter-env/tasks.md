# Implementation Checklist: Setup Flutter Env, Build, Deploy, Test

## Phase 1: Environment Diagnostics & Setup
- [ ] 1.1 Locate and verify Flutter SDK on system or install it.
- [ ] 1.2 Configure path references in `.zshrc` or project-local `.envrc`.
- [ ] 1.3 Verify installation via `flutter doctor`.

## Phase 2: Build & Test Automation Scripts
- [ ] 2.1 Create helper script `scripts/build.sh` for multi-platform compilation.
- [ ] 2.2 Create helper script `scripts/test.sh` for running unit/widget/integration tests.
- [ ] 2.3 Set up VS Code/editor settings (`.vscode/settings.json`) if using VS Code.

## Phase 3: Flutter Skills Handoff & Training
- [ ] 3.1 Review Flutter skills structure under `.agents/skills`.
- [ ] 3.2 Add a developer guide on utilizing widget testing and interactive previews.

## Phase 4: Verification
- [ ] 4.1 Run full check `flutter test`.
- [ ] 4.2 Run test build for targeted platforms.
