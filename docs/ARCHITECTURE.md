# Architecture

## Inferred original application

The APK is a monolithic Java/Dalvik application rather than a multi-module Android project. Its Android host activity enters a legacy MIDlet/LCDUI-style runtime. The game code is grouped under `com.dchoc`, including:

| Area | Evidence in recovered package |
|---|---|
| Android host and lifecycle | `DCiDead`, Android callbacks, and compatibility methods in the MIDlet wrapper |
| Rendering and input | `DCRenderer`, `opengl`, `spriteobject`, `controls`, and `touch` packages |
| World and scenes | `IsometricScene`, `SceneLoader`, `places`, `objects`, and `pathfinding` |
| Characters and enemies | `PlayerCharacter`, `ZombieCharacter`, animation and spawning packages |
| Gameplay and economy | `actions`, `items`, `Inventory`, `WeaponItem`, `FarmingItem`, and health-related objects |
| Missions and progression | `Mission`, `MissionManager`, `MissionObjective`, tutorial, and level definitions |
| Services and platform | network, social, tracking, payment, and notification packages |

These are package/class-name observations from the APK, not proof that all associated online features still function. No reliable source-level module boundaries or original build configuration were recovered.

## Repository layout and build flow

```text
build.py                       version-checked APK patch and build orchestration
files/fixed/                   compatibility Smali overlays
files/modded/                  optional mod behavior overlays
tools/                         pinned Apktool, framework, and signer
tools/apk_extraction/          APK archive inventory utility
tests/                         focused utility tests
output/                        locally generated APKs; ignored by Git
docs/                           analysis and maintainer notes
recovered/                      local Apktool/JADX output; ignored by Git
```

The actual APK build is:

```text
compatible unmodified APK
  -> Apktool decode (resources plus Smali)
  -> exact, fail-closed edits in build.py and files/
  -> Apktool assemble
  -> zipalign and APK signing
  -> fixed and modded APK outputs
```

There is deliberately no `app/build.gradle`, invented game core, or generated Java project here. Smali overlays are currently the only source-controlled game-related changes. A real Java/Gradle project requires either the original source or a separately scoped and tested port.

## Recovered, reconstructed, and new material

- **Recovered:** APK manifest/resources, original bytecode in Smali form, packaged binary assets, and SDK classes. These are stored in the local ignored `recovered/` directory, not committed as a public source dump.
- **Decompiled:** JADX Java and Apktool's decoded XML are approximate views of executable/package data. JADX reports failures; these are not canonical source.
- **Reconstructed/new:** `build.py` patch operations and the code under `files/` are changes made for this kit. They must not be presented as original Digital Chocolate source.
