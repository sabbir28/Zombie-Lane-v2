# Agent Development Rules — Zombie Lane

## CRITICAL RULE: NO LOCAL BUILDS
- **Never build, compile, or test this Android project on the local machine.**
- Do not run `gradle build`, `gradle_build`, `assembleDebug`, `assembleRelease`, or any local gradle tasks.
- All project building, compilation, and testing **must** be executed exclusively via **GitHub Actions** CI/CD (`.github/workflows/android.yml`).
- When implementing changes or cleaning up code/resources, make the edits directly in the codebase and let GitHub Actions handle the build verification.
