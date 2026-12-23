# APK analysis report

## Examined artifact

| Property | Observation |
|---|---|
| File | Supplied fixed Reboot APK (removed from the tracked `output/` directory per maintainer request) |
| SHA-256 | `fe7f6ac1e9e42342ad235b43372674ee772d1b8c4636c86650b25cf5af60846d` |
| Compressed size | 38,622,140 bytes |
| Package/application ID | `com.dchoc` (decoded manifest `package`) |
| Version | `1.0.01`, version code `10010` |
| App orientation | Landscape |
| Compile SDK metadata | API 23 / Android 6.0 (manifest build metadata) |
| Min SDK / target SDK | API 16 / API 35 (Apktool metadata for this already-patched APK) |
| DEX | One `classes.dex`, 5,924,600 bytes |
| Native libraries | No `lib/**/*.so` entries in this APK |

`apktool.yml` also records `renameManifestPackage: com.zombielane.dchoconline`. This is Apktool resource-table metadata; the APK manifest's package/application ID is `com.dchoc`. Do not mistake the resource package field for the installed application ID.

This is not the original APK: it is already a patched Reboot 1.0.01 build. The checked-in `build.py` expects an unmodified supported input and should not be run against this artifact as if it were that input. At inspection time, fixed and modded artifacts existed in `output/` and had different hashes; they were not altered during inspection and have since been removed from the tracked repository at the maintainer's request.

## Architecture and implementation

- The app is a single Dalvik/Java application. `com.dchoc.DCiDead` is its Android launcher activity.
- The application uses a `javax.microedition.midlet.MIDlet`/LCDUI compatibility layer, a custom `DCRenderer`, OpenGL-related classes, and a DChoc game package (`com.dchoc.idead`). The evidence does not indicate Unity, Unreal, or LibGDX.
- `Mascot Capsule` / Micro3D classes are also present. Their runtime role in the examined build was not established.
- Apktool decoded 3,488 Smali files, including 579 under `com/dchoc`. Gameplay names include `GameEngine`, `IsometricScene`, `SceneLoader`, `PlayerCharacter`, `ZombieCharacter`, `Pathfinder`, `SpawningManager`, `MissionManager`, `Inventory`, `WeaponItem`, `FarmingItem`, and `ObjectWithHealth`.
- JADX 1.5.7 generated 2,134 Java files. It exited with 11 reported decompilation errors; explicit failed/placeholder output appears in 10 generated files. Treat the Java as a navigation aid and inspect Smali for authoritative bytecode behavior.
- `javax.microedition.rms.RecordStore` is bundled, and game tracking uses SQLite. The exact save lifecycle and migration behavior still need runtime verification.

## Android components and permissions

The decoded manifest registers the landscape launcher activity, Facebook/PayPal/Fortumo activities, billing components, a local-notification receiver, and Flurry's fullscreen activity. Permissions in this patched APK include Internet, billing, notifications, vibration, wake lock, network/Wi-Fi state, multicast changes, and external storage. The manifest declares Apache HTTP legacy and `android.test.base` as optional libraries.

The patched APK has no native `.so` files. AllJoyn Java classes remain in DEX, but the compatibility kit documents local Wi-Fi multiplayer as unavailable after removal of its native libraries.

## Toolchain and verification

- Apktool 2.12.1 decoded the APK into resources/Smali and successfully rebuilt it to an unsigned APK.
- The rebuilt APK passed ZIP integrity checking. Uber APK Signer 1.3.0 aligned and signed a temporary copy; signature verification succeeded for v1, v2, and v3.
- This confirms package assembly and signing only. No `adb` or emulator/device gameplay test was available, so launch, compatibility, persistence, and game behavior are not runtime-verified here.
- `aapt`, `aapt2`, `apksigner`, and `jadx` were not initially installed; JADX 1.5.7 was run from a temporary official release download. Apktool and the signer are included in the repository.

## Integrity and licensing notes

The provided fixed APK was not modified or overwritten. Its current SHA-256 is listed above. The APK embeds third-party SDK code and proprietary Zombie Lane resources; the repository's MIT license applies to repository-authored kit code, not those components. Review rights and SDK licenses before any redistribution. No credential values are reproduced in this report.
