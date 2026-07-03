# Design: Create GitHub Repository and Tag Release 1.1.1

## Context & Technical Approach
We need to initialize a Git repository for the current project (`so_viet`), check in the codebase, create a new public GitHub repository under the account `tody-agent`, push the codebase, and create the release tag `v1.1.1`.

We will also:
1. Create a `CHANGELOG.md` document documenting the release version `1.1.1`.
2. Keep the existing `README.md`.
3. Configure local Git identity correctly using `tody-agent` username and the noreply email linked to the account.

## Proposed Changes

### Configuration
#### [NEW] [.project-identity.json](file:///Volumes/Data/Builder/So_Viet/.project-identity.json)
- Store project info and git config for multi-account safety.

### Documentation
#### [NEW] [CHANGELOG.md](file:///Volumes/Data/Builder/So_Viet/CHANGELOG.md)
- Standard markdown changelog describing version 1.1.1.

## Verification
- Verify that `git log` points to the correct email and username.
- Verify `gh auth status` points to `tody-agent`.
- Verify remote repository is created and contains the pushed commits.
- Verify release `v1.1.1` is created successfully.
