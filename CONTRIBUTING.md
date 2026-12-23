# Contributing

This repository currently maintains an APK-level compatibility patch kit, not the original Zombie Lane source project.

- Keep changes narrowly scoped to `build.py`, the Smali overlays in `files/`, documentation, or tests.
- Preserve the exact-match/fail-closed behavior of APK patches. Do not silently adapt a patch to an unknown game version.
- Do not represent JADX output as original Java source. Confirm bytecode behavior in Smali and test on a device/emulator before changing gameplay.
- Do not commit extracted APK contents from the Git-ignored `recovered/` directory, game assets, signing keys, or user-provided APKs.
- Document any new patch, required input version, build command, and runtime validation.
- Audit third-party licenses and proprietary assets before redistribution. The root MIT license applies only to repository-authored kit code.

Run the focused Python tests with:

```sh
python3 -m unittest discover -s tests -v
```
