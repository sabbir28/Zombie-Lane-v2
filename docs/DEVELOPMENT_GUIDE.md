# Development guide

## Requirements and input

The existing supported build route uses Python 3.8+ and Java 11+. It requires a compatible, unmodified Zombie Lane APK; `build.py` recognizes known 1.0.33 input and supports a Reboot 1.0.01 variant where its exact patch expectations match.

The fixed APK analyzed for this project was already patched and has been removed from the tracked repository. Do not pass that fixed build to `build.py` as the original input. The clean input used to make it is not available here. Keep any licensed APK separate from the public source tree and verify its SHA-256 before building.

## Build fixed and modded outputs

```sh
python3 build.py /path/to/unmodified-compatible.apk
```

For optional immersive fullscreen/cutout handling:

```sh
python3 build.py --fullscreen /path/to/unmodified-compatible.apk
```

The script decodes the APK with Apktool, applies exact-match Smali edits, builds fixed and modded variants, then aligns and signs them. It stops when patch context does not match rather than applying a speculative edit. Outputs go to Git-ignored `output/`; they are not added to the public source repository. The generated signing key must be backed up securely to retain update continuity. Do not publish that key.

The patch-kit build was not run in this inspection because its required unmodified input is absent. Do not substitute the already-fixed APK.

## Decode the supplied artifact

To reproduce the inspection without changing the APK:

```sh
mkdir -p recovered
java -jar tools/apktool_2.12.1.jar d -f \
  -o recovered/fixed-apktool /path/to/zombielane-fixed.apk
```

For a readable Java approximation, install/run JADX separately:

```sh
jadx -d recovered/fixed-jadx /path/to/zombielane-fixed.apk
```

JADX source is decompiled output; unresolved methods and control-flow mistakes are expected. Compare it with Smali before changing behavior. `recovered/` is Git-ignored because it contains game code and proprietary resources.

## Rebuild and sign a decoded APK

Use `rebuild.py` (or `rebuild.bat` on Windows) to rebuild `recovered/fixed-apktool` with any enabled overlays in `features/`:

```sh
python3 rebuild.py
```

Options:
- `--clean`: remove `build/` and `output/` before building
- `--no-features`: build `recovered/fixed-apktool` without `features/` overlays
- `--no-sign`: produce only the unsigned APK
- `--out NAME`: custom base filename in `output/`

See [`features/README.md`](../features/README.md) for how to add new features using `features/_template/`.

The provided Apktool project can also be reassembled manually:

```sh
java -jar tools/apktool_2.12.1.jar b -p tools/framework \
  recovered/fixed-apktool -o /tmp/zombielane-unsigned.apk
java -jar tools/uber-apk-signer-1.3.0.jar \
  -a /tmp/zombielane-unsigned.apk -o /tmp/zombielane-signed
```

This produces an APK with a debug/test signing identity. It is not a release key and cannot update an install signed with a different certificate. For repeatable releases, use a privately controlled keystore and a managed signing process.

## Verification

The inspection verified that Apktool 2.12.1 can rebuild the supplied artifact, that the resulting archive passes ZIP integrity, and that Uber APK Signer can align/sign/verify it. These checks do not prove that the app launches or preserves gameplay. No emulator/device was available here. Test the final package on target Android versions and retain crash logs and save backups.

## Contribution boundaries

- Keep changes in the existing patch pipeline unless a separately reviewed migration is approved.
- Maintain exact source-version checks and fail closed on unknown Smali context.
- Do not commit `recovered/`, extracted assets, generated signing keys, or the user's source APK.
- Label new, reconstructed, and decompiled material accurately.
- Review third-party terms before redistributing any APK or extracted material.
