# Project overview

Zombie Lane is a 2012 Digital Chocolate Android game. This repository is a compatibility patch kit; it is not the original Android Studio project and does not contain a clean source APK.

## What is available

- `build.py` applies small, version-checked Smali patches to a compatible unmodified APK and uses Apktool to rebuild it.
- `files/fixed/` and `files/modded/` contain newly authored compatibility/mod code. They are patch overlays, not recovered original source.
- `output/` is Git-ignored and is created when a local build generates fixed/modded APKs.
- The fixed Reboot 1.0.01 APK examined for this reconstruction has been removed from tracked files. This working copy retains its Apktool and JADX extractions under ignored `recovered/`; those proprietary decompilations are not distributed to other contributors.
- `docs/` records the architecture inferred from that APK, asset inventory, dependencies, limitations, and commands.

## What is not available

- The original Java project, build scripts, design assets, source maps, or unmodified APK used to create the supplied fixed artifact.
- A standard Gradle Android application module. Creating one from JADX output would imply source fidelity and buildability that have not been established.
- A verified asset decoder for the numbered `assets/bundle_*` format.
- A device/emulator test result for the examined APK.

The recovered Smali is the closest representation of the executable bytecode. JADX Java is a convenience decompilation and may be incomplete or incorrect. Neither is equivalent to the original source. Maintain this distinction when changing gameplay.

## Baseline and roadmap

1. Keep any licensed reference APK outside the public source tree; its hash and observed properties are recorded in the analysis report.
2. Use the existing exact-version patch pipeline for reproducible APK-level changes. Do not layer the `modded` gameplay changes into the fixed baseline.
3. Characterize save/load, rendering, input, and offline behavior on a supported emulator/device before refactoring.
4. Recover and document asset-bundle semantics and validate every behavior change against the baseline.
5. Only after a stable baseline, consider a maintainable Java/Gradle migration or feature work. Such a migration would be new/reconstructed code, not recovered source.

See [Development guide](DEVELOPMENT_GUIDE.md) for what currently builds and how to repeat the APK-level reconstruction.
